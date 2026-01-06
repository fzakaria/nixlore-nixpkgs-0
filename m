From: "mcnesium" <mcnesium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antares: fails to build on x64
Date: Tue, 06 Jan 2026 10:16:53 +0000
Message-ID: <477404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477404
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The build fails, when trying to install the package in a nix shell.

### Steps to reproduce

    nix shell nixpkgs#antares

### Expected behaviour

the package should build

### Screenshots

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/z6jzsylm167iipzgs9whfavhnk56g5cc-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/ks1jrkm6xxa4j8vngnwqfb00w97c95k5-npm-lock.patch
patching file package-lock.json
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/x5w07g5dy7lxnhfv3s91x2cgvh26iqn2-antares-0.7.29-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/x5w07g5dy7lxnhfv3s91x2cgvh26iqn2-antares-0.7.29-npm-deps
Installing dependencies
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm.[39m
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m inflight@1.0.6: This module is not supported, and leaks memory. Do not use it. Check out lru-cache if you want a good and tested way to coalesce async requests by a key value, which is much more comprehensive and powerful.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m stringify-package@1.0.1: This module is not used anymore, and has been replaced by @npmcli/package-json
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-unicode-property-regex@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-unicode-property-regex instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-optional-catch-binding@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-optional-catch-binding instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-private-methods@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-private-methods instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-numeric-separator@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-numeric-separator instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-nullish-coalescing-operator@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-nullish-coalescing-operator instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-json-strings@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-json-strings instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-export-namespace-from@7.18.9: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-export-namespace-from instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-dynamic-import@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-dynamic-import instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-class-properties@7.18.6: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-class-properties instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @humanwhocodes/config-array@0.5.0: Use @eslint/config-array instead
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-logical-assignment-operators@7.20.7: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-logical-assignment-operators instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-class-static-block@7.21.0: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-class-static-block instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-private-property-in-object@7.21.11: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-private-property-in-object instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-optional-chaining@7.21.0: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-optional-chaining instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m glob@7.2.3: Glob versions prior to v9 are no longer supported
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m q@1.5.1: You or someone you depend on is using Q, the JavaScript Promise library that gave JavaScript developers strong feelings about promises. They can almost certainly migrate to the native JavaScript promise now. Thank you literally everyone for joining me in this bet against the odds. Be excellent to each other.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m (For a CapTP with native promises, see @endo/eventual-send and @endo/captp)
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-async-generator-functions@7.20.7: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-async-generator-functions instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @babel/plugin-proposal-object-rest-spread@7.20.7: This proposal has been merged to the ECMAScript standard and thus this plugin is no longer maintained. Please use @babel/plugin-transform-object-rest-spread instead.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m sourcemap-codec@1.4.8: Please use @jridgewell/sourcemap-codec instead
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @humanwhocodes/object-schema@1.2.1: Use @eslint/object-schema instead
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m boolean@3.2.0: Package no longer supported. Contact Support at https://www.npmjs.com/support for more info.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m standard-version@9.3.2: standard-version is deprecated. If you're a GitHub user, I recommend https://github.com/googleapis/release-please as an alternative.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @playwright/test@1.28.1: Please update to the latest version of Playwright to test up-to-date browsers.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m eslint@7.32.0: This version is no longer supported. Please see https://eslint.org/version-support for other options.
[1mnpm[22m [33mwarn[39m [94mdeprecated[39m @faker-js/faker@6.1.2: Please update to a newer version.

added 1594 packages, and audited 1595 packages in 5s

260 packages are looking for funding
  run `npm fund` for details

found [32m[1m0[22m[39m vulnerabilities
patching script interpreter paths in node_modules
node_modules/eslint/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/eslint/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/playwright/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ansi-html-community/bin/ansi-html: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/import-local/fixtures/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/global-agent/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/husky/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/flat/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/tree-kill/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@commitlint/load/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@commitlint/load/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@commitlint/is-ignored/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@commitlint/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/stylelint-config-recommended-vue/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/crc-32/bin/crc32.njs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@eslint/eslintrc/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/uglify-js/bin/uglifyjs: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/config-file-ts/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/config-file-ts/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/config-file-ts/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-recommended-bump/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-recommended-bump/node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-recommended-bump/node_modules/conventional-commits-parser/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-recommended-bump/node_modules/git-raw-commits/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-recommended-bump/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/stylelint/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/stylelint/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/stylelint/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/stylelint/bin/stylelint.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/hpack.js/bin/benchmark: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/sass/sass.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/get-pkg-repo/src/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/all-contributors-cli/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conf/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/multicast-dns/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/terser/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-commits-parser/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/playwright-core/lib/cli/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/playwright-core/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/playwright-core/bin/reinstall_chrome_beta_linux.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_beta_mac.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_stable_linux.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_beta_linux.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_linux.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_dev_mac.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_beta_mac.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_mac.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_dev_linux.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/container_run_server.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_stable_mac.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/marked/bin/marked.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/git-raw-commits/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/tar/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/standard-version/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/standard-version/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ts-loader/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/eslint-plugin-vue/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/simple-update-notifier/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/html-minifier-terser/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@typescript-eslint/eslint-plugin/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@typescript-eslint/typescript-estree/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/git-semver-tags/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/git-semver-tags/node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/git-semver-tags/node_modules/normalize-package-data/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/vue-eslint-parser/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/vue-eslint-parser/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/global-prefix/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/regjsparser/bin/parser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/uuid/dist/bin/uuid: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/app-builder-lib/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@vueuse/core/node_modules/vue-demi/bin/vue-demi-fix.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@vueuse/core/node_modules/vue-demi/bin/vue-demi-switch.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@vueuse/shared/node_modules/vue-demi/bin/vue-demi-fix.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@vueuse/shared/node_modules/vue-demi/bin/vue-demi-switch.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/cross-env/src/bin/cross-env.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/cross-env/src/bin/cross-env-shell.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/nearley/bin/nearleyc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/nearley/bin/nearley-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/nearley/bin/nearley-unparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/nearley/bin/nearley-railroad.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/handlebars/bin/handlebars: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/electron-updater/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/webpack-cli/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/envinfo/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/webpack/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/webpack/bin/webpack.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/webpack-dev-server/bin/webpack-dev-server.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/acorn-walk/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/tsconfig-paths/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/pegjs/bin/pegjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@playwright/test/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-changelog-writer/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-changelog-writer/node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-changelog-writer/node_modules/normalize-package-data/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/sql-formatter/bin/sql-formatter-cli.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-changelog-core/node_modules/conventional-commits-parser/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-changelog-core/node_modules/git-raw-commits/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-changelog-core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/conventional-changelog-core/node_modules/meow/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/jiti/bin/jiti.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/JSONStream/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/node-abi/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/better-sqlite3/deps/download.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/cpu-features/deps/cpu_features/cmake/ci/doc/generate_image.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/cpu-features/deps/cpu_features/scripts/make_release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/cpu-features/deps/cpu_features/scripts/run_integration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/cpu-features/deps/cpu_features/scripts/test_integration.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/prebuild-install/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/send/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/send/node_modules/mime/src/build.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/xvfb-maybe/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/xvfb-maybe/src/xvfb-maybe.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/css-loader/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/pinia/node_modules/vue-demi/bin/vue-demi-fix.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/pinia/node_modules/vue-demi/bin/vue-demi-switch.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ts-node/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ts-node/dist/bin-cwd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ts-node/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ts-node/dist/bin-script-deprecated.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ts-node/dist/bin-script.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ts-node/dist/bin-esm.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ts-node/dist/bin-transpile.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
[1mnpm[22m [33mwarn[39m [94mUnknown env config "nodedir". This will stop working in the next major version of npm.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "platform". This will stop working in the next major version of npm.[39m
[1mnpm[22m [33mwarn[39m [94mUnknown env config "arch". This will stop working in the next major version of npm.[39m
[1mnpm[22m [31merror[39m [94mcode[39m [33m1[39m
[1mnpm[22m [31merror[39m [94mpath[39m /build/source/node_modules/cpu-features
[1mnpm[22m [31merror[39m command failed
[1mnpm[22m [31merror[39m [94mcommand[39m sh -c node buildcheck.js > buildcheck.gypi && node-gyp rebuild
[1mnpm[22m [31merror[39m make: Entering directory '/build/source/node_modules/cpu-features/build'
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_aarch64_linux_or_android.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_aarch64_macos_or_iphone.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_aarch64_windows.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_arm_linux_or_android.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_mips_linux_or_android.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_ppc_linux.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_freebsd.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_linux_or_android.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_macos.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/impl_x86_windows.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/filesystem.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/stack_line_reader.o
[1mnpm[22m [31merror[39m   CC(target) Release/obj.target/cpu_features/deps/cpu_features/src/string_view.o
[1mnpm[22m [31merror[39m rm -f Release/obj.target/deps/cpu_features/cpu_features.a Release/obj.target/deps/cpu_features/cpu_features.a.ar-file-list; mkdir -p `dirname Release/obj.target/deps/cpu_features/cpu_features.a`
[1mnpm[22m [31merror[39m ar crs Release/obj.target/deps/cpu_features/cpu_features.a @Release/obj.target/deps/cpu_features/cpu_features.a.ar-file-list
[1mnpm[22m [31merror[39m   COPY Release/cpu_features.a
[1mnpm[22m [31merror[39m   CXX(target) Release/obj.target/cpufeatures/src/binding.o
[1mnpm[22m [31merror[39m make: Leaving directory '/build/source/node_modules/cpu-features/build'
[1mnpm[22m [31merror[39m gyp info it worked if it ends with ok
[1mnpm[22m [31merror[39m gyp info using node-gyp@11.4.2
[1mnpm[22m [31merror[39m gyp info using node@24.12.0 | linux | x64
[1mnpm[22m [31merror[39m gyp info find Python using Python version 3.13.11 found at "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3"
[1mnpm[22m [31merror[39m gyp WARN read config.gypi ENOENT: no such file or directory, open '/nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/include/node/config.gypi'
[1mnpm[22m [31merror[39m gyp info spawn /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3
[1mnpm[22m [31merror[39m gyp info spawn args [
[1mnpm[22m [31merror[39m gyp info spawn args '/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py',
[1mnpm[22m [31merror[39m gyp info spawn args 'binding.gyp',
[1mnpm[22m [31merror[39m gyp info spawn args '-f',
[1mnpm[22m [31merror[39m gyp info spawn args 'make',
[1mnpm[22m [31merror[39m gyp info spawn args '-I',
[1mnpm[22m [31merror[39m gyp info spawn args '/build/source/node_modules/cpu-features/build/config.gypi',
[1mnpm[22m [31merror[39m gyp info spawn args '-I',
[1mnpm[22m [31merror[39m gyp info spawn args '/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/lib/node_modules/npm/node_modules/node-gyp/addon.gypi',
[1mnpm[22m [31merror[39m gyp info spawn args '-I',
[1mnpm[22m [31merror[39m gyp info spawn args '/nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/common.gypi',
[1mnpm[22m [31merror[39m gyp info spawn args '-Dlibrary=shared_library',
[1mnpm[22m [31merror[39m gyp info spawn args '-Dvisibility=default',
[1mnpm[22m [31merror[39m gyp info spawn args '-Dnode_root_dir=/nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source',
[1mnpm[22m [31merror[39m gyp info spawn args '-Dnode_gyp_dir=/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/lib/node_modules/npm/node_modules/node-gyp',
[1mnpm[22m [31merror[39m gyp info spawn args '-Dnode_lib_file=/nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/$(Configuration)/node.lib',
[1mnpm[22m [31merror[39m gyp info spawn args '-Dmodule_root_dir=/build/source/node_modules/cpu-features',
[1mnpm[22m [31merror[39m gyp info spawn args '-Dnode_engine=v8',
[1mnpm[22m [31merror[39m gyp info spawn args '--depth=.',
[1mnpm[22m [31merror[39m gyp info spawn args '--no-parallel',
[1mnpm[22m [31merror[39m gyp info spawn args '--generator-output',
[1mnpm[22m [31merror[39m gyp info spawn args 'build',
[1mnpm[22m [31merror[39m gyp info spawn args '-Goutput_dir=.'
[1mnpm[22m [31merror[39m gyp info spawn args ]
[1mnpm[22m [31merror[39m gyp info spawn make
[1mnpm[22m [31merror[39m gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
[1mnpm[22m [31merror[39m In file included from ../src/binding.cc:3:
[1mnpm[22m [31merror[39m ../../nan/nan.h: In constructor 'Nan::Utf8String::Utf8String(v8::Local<v8::Value>)':
[1mnpm[22m [31merror[39m ../../nan/nan.h:1173:36: warning: 'int v8::String::WriteUtf8(v8::Isolate*, char*, int, int*, int) const' is deprecated: Use WriteUtf8V2 instead. [-Wdeprecated-declarations]
[1mnpm[22m [31merror[39m  1173 |         length_ = string->WriteUtf8(v8::Isolate::GetCurrent(), str_,
[1mnpm[22m [31merror[39m       |                   ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[1mnpm[22m [31merror[39m  1174 |                                     static_cast<int>(len), 0, flags);
[1mnpm[22m [31merror[39m       |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[1mnpm[22m [31merror[39m In file included from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-object.h:12,
[1mnpm[22m [31merror[39m                  from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-array-buffer.h:14,
[1mnpm[22m [31merror[39m                  from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8.h:24,
[1mnpm[22m [31merror[39m                  from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/src/node.h:74,
[1mnpm[22m [31merror[39m                  from ../src/binding.cc:1:
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-primitive.h:212:7: note: declared here
[1mnpm[22m [31merror[39m   212 |   int WriteUtf8(Isolate* isolate, char* buffer, int length = -1,
[1mnpm[22m [31merror[39m       |       ^~~~~~~~~
[1mnpm[22m [31merror[39m ../../nan/nan.h: In function 'v8::Local<v8::Value> Nan::Encode(const void*, size_t, Encoding)':
[1mnpm[22m [31merror[39m ../../nan/nan.h:2418:24: warning: 'v8::Local<v8::Value> node::Encode(v8::Isolate*, const uint16_t*, size_t)' is deprecated: Use TryEncode(...) instead [-Wdeprecated-declarations]
[1mnpm[22m [31merror[39m  2418 |     return node::Encode(
[1mnpm[22m [31merror[39m       |            ~~~~~~~~~~~~^
[1mnpm[22m [31merror[39m  2419 |         isolate
[1mnpm[22m [31merror[39m       |         ~~~~~~~         
[1mnpm[22m [31merror[39m  2420 |       , reinterpret_cast<const uint16_t *>(buf)
[1mnpm[22m [31merror[39m       |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[1mnpm[22m [31merror[39m  2421 |       , len / 2);
[1mnpm[22m [31merror[39m       |       ~~~~~~~~~~        
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/src/node.h:1188:50: note: declared here
[1mnpm[22m [31merror[39m  1188 |                 NODE_EXTERN v8::Local<v8::Value> Encode(v8::Isolate* isolate,
[1mnpm[22m [31merror[39m       |                                                  ^~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/src/node.h:116:42: note: in definition of macro 'NODE_DEPRECATED'
[1mnpm[22m [31merror[39m   116 |     __attribute__((deprecated(message))) declarator
[1mnpm[22m [31merror[39m       |                                          ^~~~~~~~~~
[1mnpm[22m [31merror[39m ../../nan/nan.h:2423:24: warning: 'v8::Local<v8::Value> node::Encode(v8::Isolate*, const char*, size_t, encoding)' is deprecated: Use TryEncode(...) instead [-Wdeprecated-declarations]
[1mnpm[22m [31merror[39m  2423 |     return node::Encode(
[1mnpm[22m [31merror[39m       |            ~~~~~~~~~~~~^
[1mnpm[22m [31merror[39m  2424 |         isolate
[1mnpm[22m [31merror[39m       |         ~~~~~~~         
[1mnpm[22m [31merror[39m  2425 |       , reinterpret_cast<const char *>(buf)
[1mnpm[22m [31merror[39m       |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[1mnpm[22m [31merror[39m  2426 |       , len
[1mnpm[22m [31merror[39m       |       ~~~~~             
[1mnpm[22m [31merror[39m  2427 |       , node_enc);
[1mnpm[22m [31merror[39m       |       ~~~~~~~~~~~       
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/src/node.h:1180:38: note: declared here
[1mnpm[22m [31merror[39m  1180 |     NODE_EXTERN v8::Local<v8::Value> Encode(v8::Isolate* isolate,
[1mnpm[22m [31merror[39m       |                                      ^~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/src/node.h:116:42: note: in definition of macro 'NODE_DEPRECATED'
[1mnpm[22m [31merror[39m   116 |     __attribute__((deprecated(message))) declarator
[1mnpm[22m [31merror[39m       |                                          ^~~~~~~~~~
[1mnpm[22m [31merror[39m In file included from ../../nan/nan.h:3045:
[1mnpm[22m [31merror[39m ../../nan/nan_scriptorigin.h: In constructor 'Nan::ScriptOrigin::ScriptOrigin(v8::Local<v8::Value>)':
[1mnpm[22m [31merror[39m ../../nan/nan_scriptorigin.h:36:55: error: no matching function for call to 'v8::ScriptOrigin::ScriptOrigin(v8::Isolate*, v8::Local<v8::Value>&)'
[1mnpm[22m [31merror[39m    36 |       v8::ScriptOrigin(v8::Isolate::GetCurrent(), name) {}
[1mnpm[22m [31merror[39m       |                                                       ^
[1mnpm[22m [31merror[39m ../../nan/nan_scriptorigin.h:36:55: note: there are 3 candidates
[1mnpm[22m [31merror[39m In file included from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-script.h:20,
[1mnpm[22m [31merror[39m                  from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-debug.h:10,
[1mnpm[22m [31merror[39m                  from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-isolate.h:19,
[1mnpm[22m [31merror[39m                  from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-snapshot.h:9,
[1mnpm[22m [31merror[39m                  from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-context.h:15,
[1mnpm[22m [31merror[39m                  from /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8.h:26:
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:65:13: note: candidate 1: 'v8::ScriptOrigin::ScriptOrigin(v8::Local<v8::Value>, int, int, bool, int, v8::Local<v8::Value>, bool, bool, bool, v8::Local<v8::Data>)'
[1mnpm[22m [31merror[39m    65 |   V8_INLINE ScriptOrigin(Local<Value> resource_name,
[1mnpm[22m [31merror[39m       |             ^~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:65:39: note: no known conversion for argument 1 from 'v8::Isolate*' to 'v8::Local<v8::Value>'
[1mnpm[22m [31merror[39m    65 |   V8_INLINE ScriptOrigin(Local<Value> resource_name,
[1mnpm[22m [31merror[39m       |                          ~~~~~~~~~~~~~^~~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate 2: 'constexpr v8::ScriptOrigin::ScriptOrigin(const v8::ScriptOrigin&)'
[1mnpm[22m [31merror[39m    63 | class V8_EXPORT ScriptOrigin {
[1mnpm[22m [31merror[39m       |                 ^~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate expects 1 argument, 2 provided
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate 3: 'constexpr v8::ScriptOrigin::ScriptOrigin(v8::ScriptOrigin&&)'
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate expects 1 argument, 2 provided
[1mnpm[22m [31merror[39m ../../nan/nan_scriptorigin.h: In constructor 'Nan::ScriptOrigin::ScriptOrigin(v8::Local<v8::Value>, v8::Local<v8::Integer>)':
[1mnpm[22m [31merror[39m ../../nan/nan_scriptorigin.h:42:52: error: no matching function for call to 'v8::ScriptOrigin::ScriptOrigin(v8::Isolate*, v8::Local<v8::Value>&, int)'
[1mnpm[22m [31merror[39m    42 |                    , To<int32_t>(line).FromMaybe(0)) {}
[1mnpm[22m [31merror[39m       |                                                    ^
[1mnpm[22m [31merror[39m ../../nan/nan_scriptorigin.h:42:52: note: there are 3 candidates
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:65:13: note: candidate 1: 'v8::ScriptOrigin::ScriptOrigin(v8::Local<v8::Value>, int, int, bool, int, v8::Local<v8::Value>, bool, bool, bool, v8::Local<v8::Data>)'
[1mnpm[22m [31merror[39m    65 |   V8_INLINE ScriptOrigin(Local<Value> resource_name,
[1mnpm[22m [31merror[39m       |             ^~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:65:39: note: no known conversion for argument 1 from 'v8::Isolate*' to 'v8::Local<v8::Value>'
[1mnpm[22m [31merror[39m    65 |   V8_INLINE ScriptOrigin(Local<Value> resource_name,
[1mnpm[22m [31merror[39m       |                          ~~~~~~~~~~~~~^~~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate 2: 'constexpr v8::ScriptOrigin::ScriptOrigin(const v8::ScriptOrigin&)'
[1mnpm[22m [31merror[39m    63 | class V8_EXPORT ScriptOrigin {
[1mnpm[22m [31merror[39m       |                 ^~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate expects 1 argument, 3 provided
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate 3: 'constexpr v8::ScriptOrigin::ScriptOrigin(v8::ScriptOrigin&&)'
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate expects 1 argument, 3 provided
[1mnpm[22m [31merror[39m ../../nan/nan_scriptorigin.h: In constructor 'Nan::ScriptOrigin::ScriptOrigin(v8::Local<v8::Value>, v8::Local<v8::Integer>, v8::Local<v8::Integer>)':
[1mnpm[22m [31merror[39m ../../nan/nan_scriptorigin.h:50:54: error: no matching function for call to 'v8::ScriptOrigin::ScriptOrigin(v8::Isolate*, v8::Local<v8::Value>&, int, int)'
[1mnpm[22m [31merror[39m    50 |                    , To<int32_t>(column).FromMaybe(0)) {}
[1mnpm[22m [31merror[39m       |                                                      ^
[1mnpm[22m [31merror[39m ../../nan/nan_scriptorigin.h:50:54: note: there are 3 candidates
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:65:13: note: candidate 1: 'v8::ScriptOrigin::ScriptOrigin(v8::Local<v8::Value>, int, int, bool, int, v8::Local<v8::Value>, bool, bool, bool, v8::Local<v8::Data>)'
[1mnpm[22m [31merror[39m    65 |   V8_INLINE ScriptOrigin(Local<Value> resource_name,
[1mnpm[22m [31merror[39m       |             ^~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:65:39: note: no known conversion for argument 1 from 'v8::Isolate*' to 'v8::Local<v8::Value>'
[1mnpm[22m [31merror[39m    65 |   V8_INLINE ScriptOrigin(Local<Value> resource_name,
[1mnpm[22m [31merror[39m       |                          ~~~~~~~~~~~~~^~~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate 2: 'constexpr v8::ScriptOrigin::ScriptOrigin(const v8::ScriptOrigin&)'
[1mnpm[22m [31merror[39m    63 | class V8_EXPORT ScriptOrigin {
[1mnpm[22m [31merror[39m       |                 ^~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate expects 1 argument, 4 provided
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate 3: 'constexpr v8::ScriptOrigin::ScriptOrigin(v8::ScriptOrigin&&)'
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/deps/v8/include/v8-message.h:63:17: note: candidate expects 1 argument, 4 provided
[1mnpm[22m [31merror[39m ../src/binding.cc: At global scope:
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/src/node.h:1278:7: warning: cast between incompatible function types from 'void (*)(Nan::ADDON_REGISTER_FUNCTION_ARGS_TYPE)' {aka 'void (*)(v8::Local<v8::Object>)'} to 'node::addon_register_func' {aka 'void (*)(v8::Local<v8::Object>, v8::Local<v8::Value>, void*)'} [-Wcast-function-type]
[1mnpm[22m [31merror[39m  1278 |       (node::addon_register_func) (regfunc),                          \
[1mnpm[22m [31merror[39m       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[1mnpm[22m [31merror[39m /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source/src/node.h:1312:3: note: in expansion of macro 'NODE_MODULE_X'
[1mnpm[22m [31merror[39m  1312 |   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
[1mnpm[22m [31merror[39m       |   ^~~~~~~~~~~~~
[1mnpm[22m [31merror[39m ../src/binding.cc:151:1: note: in expansion of macro 'NODE_MODULE'
[1mnpm[22m [31merror[39m   151 | NODE_MODULE(cpufeatures, init)
[1mnpm[22m [31merror[39m       | ^~~~~~~~~~~
[1mnpm[22m [31merror[39m make: *** [cpufeatures.target.mk:117: Release/obj.target/cpufeatures/src/binding.o] Error 1
[1mnpm[22m [31merror[39m gyp ERR! build error 
[1mnpm[22m [31merror[39m gyp ERR! stack Error: `make` failed with exit code: 2
[1mnpm[22m [31merror[39m gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
[1mnpm[22m [31merror[39m gyp ERR! System Linux 6.12.63
[1mnpm[22m [31merror[39m gyp ERR! command "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node" "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
[1mnpm[22m [31merror[39m gyp ERR! cwd /build/source/node_modules/cpu-features
[1mnpm[22m [31merror[39m gyp ERR! node -v v24.12.0
[1mnpm[22m [31merror[39m gyp ERR! node-gyp -v v11.4.2
[1mnpm[22m [31merror[39m gyp ERR! not ok
[1mnpm[22m [31merror[39m Log files were not written due to an error writing to the directory: /nix/store/x5w07g5dy7lxnhfv3s91x2cgvh26iqn2-antares-0.7.29-npm-deps/_logs
[1mnpm[22m [31merror[39m You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260102.fb7944c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/as8ksm9hafq3x3cvml95i5s092903kvk-source`

### Notify maintainers

@hatch01

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477404
