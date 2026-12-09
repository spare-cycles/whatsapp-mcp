#!/usr/bin/env bash
# Installs pnpm at package.json's `packageManager` pin into the workspace's .ci/, which every later
# step of the workflow shares: node 26 images ship no corepack, and each step is a fresh container so
# neither a global install nor $HOME survives into the next one.
set -euo pipefail
pin="$(node -p 'require("./package.json").packageManager')"
case "$pin" in
  pnpm@*) pnpm_version="${pin#pnpm@}" ;;
  *) echo "package.json has no pnpm packageManager pin (got '$pin')" >&2; exit 1 ;;
esac
npm install --global --prefix "$CI_WORKSPACE/.ci" "pnpm@$pnpm_version"
node --version
"$CI_WORKSPACE/.ci/bin/pnpm" --version
