From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stirling-pdf
Date: Fri, 28 Aug 2026 09:12:32 +0000
Message-ID: <557273.c5450669005@nixpkgs.nixlore.dev>
In-Reply-To: <557273@nixpkgs.nixlore.dev>
References: <557273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557273#issuecomment-5450669005
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fill in missing info:
- Hydra link: https://hydra.nixos.org/build/344069708
-  Full logs of running `$ nix-build https://github.com/NixOS/nixpkgs/tarball/9fbb54b33e91ee4ca368e35a78e0613c720600b3 --attr stirling-pdf --no-out-link`:
```log
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sjmwhk983ai834ixyzf91xbbv30qpc06-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/9351240jw3v702ziz4d0c129yxsc9ip6-remove-props-file-timestamp.patch
patching file build.gradle
Hunk #1 succeeded at 158 (offset 82 lines).
applying patch /nix/store/cva93kipixqzk0yx6c29ys0ksbfy8vd8-skip-sandbox-incompatible-tests.patch
patching file app/core/src/test/java/stirling/software/SPDF/controller/api/misc/ConfigControllerTest.java
patching file app/proprietary/src/test/java/stirling/software/proprietary/cluster/s3/S3ClientsTest.java
Executing npmConfigHook
/build/source/frontend /build/source
Configuring npm
Validating consistency between /build/source/frontend/package-lock.json and /nix/store/jiaqd3v9cnicxdplh6z9jrlwjwdjhnpr-stirling-pdf-2.14.3-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/jiaqd3v9cnicxdplh6z9jrlwjwdjhnpr-stirling-pdf-2.14.3-npm-deps
Installing dependencies
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn deprecated readdir-scoped-modules@1.1.0: This functionality has been moved to @npmcli/fs
npm warn deprecated osenv@0.1.5: This package is no longer supported.
npm warn deprecated inflight@1.0.6: This module is not supported, and leaks memory. Do not use it. Check out lru-cache if you want a good and tested way to coalesce async requests by a key value, which is much more comprehensive and powerful.
npm warn deprecated debuglog@1.0.1: Package no longer supported. Contact Support at https://www.npmjs.com/support for more info.
npm warn deprecated read-package-json@2.1.2: This package is no longer supported. Please use @npmcli/package-json instead.
npm warn deprecated glob@7.2.3: Old versions of glob are not supported, and contain widely publicized security vulnerabilities, which have been fixed in the current version. Please update. Support for old versions may be purchased (at exorbitant rates) by contacting i@izs.me
npm warn deprecated tsconfck@3.1.6: unmaintained
npm warn deprecated read-installed@4.0.3: This package is no longer supported.
npm warn deprecated glob@10.5.0: Old versions of glob are not supported, and contain widely publicized security vulnerabilities, which have been fixed in the current version. Please update. Support for old versions may be purchased (at exorbitant rates) by contacting i@izs.me

added 1151 packages, and audited 1152 packages in 12s

291 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
patching script interpreter paths in node_modules
node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/@puppeteer/browsers/lib/cjs/main-cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/@puppeteer/browsers/lib/esm/main-cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/@playwright/test/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/puppeteer/lib/esm/puppeteer/node/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/puppeteer/lib/cjs/puppeteer/node/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/puppeteer/install.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/@babel/core/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/@babel/helper-compilation-targets/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
node_modules/read-installed/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/normalize-package-data/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/msw/cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/playwright/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/license-checker/scripts/contrib.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/license-checker/bin/license-checker: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/license-checker/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/vite-tsconfig-paths/node_modules/tsconfck/bin/tsconfck.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/pixelmatch/bin/pixelmatch: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/postcss-cli/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/react-dropzone/.husky/commit-msg: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
node_modules/react-dropzone/.husky/pre-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
node_modules/ajv/scripts/publish-built-version: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/ajv/scripts/info: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rollup-plugin-visualizer/dist/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/tsx/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/is-inside-container/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/license-report/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/postcss-preset-mantine/.yarn/releases/yarn-4.9.2.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/@tauri-apps/cli/tauri.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/wc-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/write-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/encode-string-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/encode-object-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/wc-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/cat-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/write-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/run-tests: interpreter directive changed from "#!/bin/bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/rw/test/encoding-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/encoding-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/encode-object-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/cat-sync: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rw/test/encode-string-async: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/esprima/bin/esparse.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/recast/example/identity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/recast/example/to-while: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/recast/example/generic-identity: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/recast/example/add-braces: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/why-is-node-running/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/tldts/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/lz-string/bin/bin.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/escodegen/bin/escodegen.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/escodegen/bin/esgenerate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/jsesc/bin/jsesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/playwright-core/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/playwright-core/bin/reinstall_msedge_dev_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_stable_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_beta_linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/bin/reinstall_chrome_beta_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/bin/reinstall_msedge_dev_mac.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash"
node_modules/playwright-core/lib/utilsBundleImpl/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
node_modules/treeify/examples/fs_tree.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/d3-dsv/bin/dsv2json.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/d3-dsv/bin/dsv2dsv.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/d3-dsv/bin/json2dsv.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/vitest/vitest.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/storybook/node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/storybook/bin/index.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/dpdm/lib/bin/dpdm.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/dpdm/node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/dpdm/node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/vite-node/vite-node.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/@typescript/native-preview/bin/tsgo.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/better-opn/node_modules/open/xdg-open: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
node_modules/better-opn/node_modules/is-docker/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
node_modules/baseline-browser-mapping/dist/cli.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/lfaydgacdyngci7p60s8wwvgdm74fjkx-nodejs-24.19.0/bin/node"
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn rebuild 7 packages have install scripts not yet covered by allowScripts. Run `npm approve-scripts --allow-scripts-pending` to review.
rebuilt dependencies successfully
patching script interpreter paths in node_modules
~/source
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
~/tmp.5EHNMsUZax ~/source
~/source
Certificate was added to keystore
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

Welcome to Gradle 8.14.4!

Here are the highlights of this release:
 - Java 24 support
 - GraalVM Native Image toolchain selection
 - Enhancements to test reporting
 - Build Authoring improvements

For more details see https://docs.gradle.org/8.14.4/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 

> Configure project :
No custom MAVEN_PUBLIC_URL set, defaulting to Maven Central
Writing version.properties to /build/source/app/common/src/main/resources/version.properties

> Configure project :common
JPDFium native platforms: linux-x64, linux-arm64, darwin-x64, darwin-arm64, windows-x64

> Configure project :stirling-pdf
Editor frontend build enabled - JAR will include React frontend (mode=proprietary)

> Task :stirling-pdf:cleanFrontendAssets UP-TO-DATE
> Task :writeVersion
> Task :processResources NO-SOURCE
> Task :proprietary:processResources

> Task :stirling-pdf:npmBuild
Building editor frontend application for production (mode=proprietary, VITE_API_BASE_URL=/)
task: [frontend:install] npm install
task: [frontend:prepare:og] node editor/scripts/generate-og-metadata.mjs
[frontend:prepare:og] Wrote src/core/data/ogImageMap.json (58 tools with art)
[frontend:prepare:og] Wrote public/og-metadata.json (152 paths)
[frontend:prepare:og] 
[frontend:prepare:og] Tools with OG image: 58/59
[frontend:prepare:og] Tools using the DEFAULT image (home.png) - no bespoke art: 1
[frontend:prepare:og]   regular  sharedSign           /shared-sign
[frontend:prepare:og] 
[frontend:prepare:og] Unused images in public/og_images (7): auto-split-by-size-count, auto-split-pages, manage-certificates, split-by-chapters, split-by-sections, splitPdf, view-pdf
[frontend:install] npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:install] npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:install] npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:install] 
[frontend:install] up to date, audited 1152 packages in 1s
[frontend:install] 
[frontend:install] 291 packages are looking for funding
[frontend:install]   run `npm fund` for details
[frontend:install] 
[frontend:install] found 0 vulnerabilities
[frontend:install] npm warn allow-scripts 7 packages have install scripts not yet covered by allowScripts:
[frontend:install] npm warn allow-scripts   @swc/core@1.15.21 (postinstall: node postinstall.js)
[frontend:install] npm warn allow-scripts   core-js@3.49.0 (postinstall: node -e "try{require('./postinstall')}catch(e){}")
[frontend:install] npm warn allow-scripts   esbuild@0.27.4 (postinstall: node install.js)
[frontend:install] npm warn allow-scripts   msw@2.14.6 (postinstall: node -e "import('./config/scripts/postinstall.js').catch(() => void 0)")
[frontend:install] npm warn allow-scripts   protobufjs@7.6.0 (postinstall: node scripts/postinstall)
[frontend:install] npm warn allow-scripts   puppeteer@24.40.0 (postinstall: node install.mjs)
[frontend:install] npm warn allow-scripts   esbuild@0.25.12 (postinstall: node install.js)
[frontend:install] npm warn allow-scripts
[frontend:install] npm warn allow-scripts Run `npm approve-scripts --allow-scripts-pending` to review, or `npm approve-scripts <pkg>` to allow.
task: [frontend:prepare:icons] node editor/scripts/generate-icons.js
task: [frontend:prepare:env] npx tsx editor/scripts/setup-env.mts
[frontend:prepare:icons] 🔍 Scanning codebase for LocalIcon usage...
[frontend:prepare:env] npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:prepare:env] npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:prepare:env] npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:prepare:icons] 📋 Found 196 unique icons across codebase
[frontend:prepare:icons] 🔍 Extracting 196 icons from Material Symbols...
[frontend:prepare:icons] ✅ Successfully extracted 196 icons
[frontend:prepare:icons] 📦 Bundle size: 82KB
[frontend:prepare:icons] 💾 Saved to: /build/source/frontend/editor/src/assets/material-symbols-icons.json
[frontend:prepare:icons] 📝 Generated types: /build/source/frontend/editor/src/assets/material-symbols-icons.d.ts
[frontend:prepare:icons] 🎉 Icon extraction complete!
[frontend:prepare:env] setup-env: created empty .env.local for local overrides
task: [frontend:build:proprietary] npx vite build editor --mode proprietary
[frontend:build:proprietary] npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:build:proprietary] npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:build:proprietary] npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:build:proprietary] vite v7.3.2 building client environment for proprietary...
[frontend:build:proprietary] transforming...

> Task :common:compileJava
> Task :common:processResources
> Task :common:classes
> Task :common:jar
> Task :common:resolveMainClassName
> Task :common:bootJar SKIPPED
> Task :common:assemble

> Task :proprietary:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.

> Task :proprietary:classes

> Task :stirling-pdf:npmBuild
[frontend:build:proprietary] ✓ 3981 modules transformed.
[frontend:build:proprietary] rendering chunks...
[frontend:build:proprietary] [plugin vite:reporter] 
[frontend:build:proprietary] (!) /build/source/frontend/editor/src/core/utils/thumbnailUtils.ts is dynamically imported by /build/source/frontend/editor/src/core/contexts/file/fileActions.ts but also statically imported by /build/source/frontend/editor/src/core/components/shared/FileSelectorPicker.tsx, /build/source/frontend/editor/src/core/contexts/IndexedDBContext.tsx, /build/source/frontend/editor/src/core/contexts/file/fileActions.ts, /build/source/frontend/editor/src/core/hooks/tools/shared/useToolResources.ts, /build/source/frontend/editor/src/core/hooks/useIndexedDBThumbnail.ts, /build/source/frontend/editor/src/core/hooks/useLazyThumbnail.ts, /build/source/frontend/editor/src/core/services/zipFileService.ts, /build/source/frontend/editor/src/core/utils/signatureFlattening.ts, dynamic import will not move module into another chunk.
[frontend:build:proprietary] 
[frontend:build:proprietary] [plugin vite:reporter] 
[frontend:build:proprietary] (!) /build/source/frontend/node_modules/jszip/dist/jszip.min.js?commonjs-es-import is dynamically imported by /build/source/frontend/editor/src/core/components/pageEditor/hooks/usePageEditorExport.ts, /build/source/frontend/editor/src/core/hooks/tools/ocr/useOCROperation.ts but also statically imported by /build/source/frontend/editor/src/core/services/serverStorageBundle.ts, /build/source/frontend/editor/src/core/services/shareBundleUtils.ts, /build/source/frontend/editor/src/core/services/zipFileService.ts, /build/source/frontend/editor/src/proprietary/components/watchedFolders/WatchedFolderWorkbenchView.tsx, dynamic import will not move module into another chunk.
[frontend:build:proprietary] 
[frontend:build:proprietary] [plugin vite:reporter] 
[frontend:build:proprietary] (!) /build/source/frontend/editor/src/core/services/pendingFilePathMappings.ts is dynamically imported by /build/source/frontend/editor/src/core/contexts/file/fileActions.ts but also statically imported by /build/source/frontend/editor/src/core/contexts/FileManagerContext.tsx, /build/source/frontend/editor/src/core/services/openFilesFromDisk.ts, dynamic import will not move module into another chunk.
[frontend:build:proprietary] 

> Task :proprietary:jar
> Task :proprietary:resolveMainClassName
> Task :proprietary:bootJar SKIPPED
> Task :proprietary:assemble

> Task :stirling-pdf:npmBuild
[frontend:build:proprietary] computing gzip size...
[frontend:build:proprietary] [vite-plugin-static-copy] Copied 210 items.
[frontend:build:proprietary] dist/assets/AddPasswordSettings-BAHyvnTp.js.br                    0.46 kB
[frontend:build:proprietary] dist/assets/ChangeMetadataSingleStep-y6vBqYAs.js.br               0.46 kB
[frontend:build:proprietary] dist/assets/FlattenSettings-DWJsZVxh.js.br                        0.49 kB
[frontend:build:proprietary] dist/assets/ButtonSelector-C-oVwO0F.js.br                         0.50 kB
[frontend:build:proprietary] dist/assets/ExtractImages-izgJURDD.js.br                          0.52 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplitSettings-BB9Pvcvh.js.br              0.53 kB
[frontend:build:proprietary] dist/assets/signaturePreview-B95QiOc8.js.br                       0.53 kB
[frontend:build:proprietary] dist/assets/ChangeMetadataSingleStep-y6vBqYAs.js.gz               0.53 kB
[frontend:build:proprietary] dist/assets/AddPasswordSettings-BAHyvnTp.js.gz                    0.54 kB
[frontend:build:proprietary] dist/assets/Sanitize-BvRY6Wjx.js.br                               0.54 kB
[frontend:build:proprietary] dist/assets/usePageSelectionTips-BWconWbz.js.br                   0.55 kB
[frontend:build:proprietary] dist/assets/RemoveBlanksSettings-DXS1kW8y.js.br                   0.56 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-Bc95VS3p.css.br      0.57 kB
[frontend:build:proprietary] dist/assets/ButtonSelector-C-oVwO0F.js.gz                         0.58 kB
[frontend:build:proprietary] dist/assets/AdjustPageScaleSettings-Sfss_fMC.js.br                0.58 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BkZlj5B4.js.br                0.59 kB
[frontend:build:proprietary] dist/assets/signaturePreview-B95QiOc8.js.gz                       0.60 kB
[frontend:build:proprietary] dist/assets/FlattenSettings-DWJsZVxh.js.gz                        0.61 kB
[frontend:build:proprietary] dist/assets/CropCoordinateInputs-DorMFtsv.js.br                   0.61 kB
[frontend:build:proprietary] dist/assets/use-move-CmntEdrY.js.br                               0.61 kB
[frontend:build:proprietary] dist/assets/RemoveAnnotations-D9_YCXIR.js.br                      0.62 kB
[frontend:build:proprietary] dist/assets/ExtractImages-izgJURDD.js.gz                          0.62 kB
[frontend:build:proprietary] dist/assets/Sanitize-BvRY6Wjx.js.gz                               0.63 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplitSettings-BB9Pvcvh.js.gz              0.64 kB
[frontend:build:proprietary] dist/assets/RemovePassword-DDRu-leo.js.br                         0.65 kB
[frontend:build:proprietary] dist/assets/styles-BaSic968.css.br                                0.65 kB
[frontend:build:proprietary] dist/assets/usePageSelectionTips-BWconWbz.js.gz                   0.65 kB
[frontend:build:proprietary] dist/assets/RemoveBlanksSettings-DXS1kW8y.js.gz                   0.65 kB
[frontend:build:proprietary] dist/assets/ShowJS-DZ9Eyz-s.css.br                                0.66 kB
[frontend:build:proprietary] dist/assets/AutoRename-OGE7jVx1.js.br                             0.66 kB
[frontend:build:proprietary] dist/assets/ExtractPages-CILQjW3B.js.br                           0.67 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BkZlj5B4.js.gz                0.68 kB
[frontend:build:proprietary] dist/assets/useBaseTool-BykdGST-.js.br                            0.68 kB
[frontend:build:proprietary] dist/assets/ChangePermissions-DQOCEEI8.js.br                      0.68 kB
[frontend:build:proprietary] dist/assets/AdjustPageScaleSettings-Sfss_fMC.js.gz                0.69 kB
[frontend:build:proprietary] dist/assets/use-move-CmntEdrY.js.gz                               0.70 kB
[frontend:build:proprietary] dist/assets/List-BeJ2XdrD.js.br                                   0.70 kB
[frontend:build:proprietary] dist/assets/ReplaceColorSettings-l2SYI_Pm.js.br                   0.72 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-Bc95VS3p.css.gz      0.73 kB
[frontend:build:proprietary] dist/assets/RemoveAnnotations-D9_YCXIR.js.gz                      0.73 kB
[frontend:build:proprietary] dist/assets/CropCoordinateInputs-DorMFtsv.js.gz                   0.73 kB
[frontend:build:proprietary] dist/assets/List-BeJ2XdrD.js.gz                                   0.75 kB
[frontend:build:proprietary] dist/assets/PageEditor-LTP_4RLU.css.br                            0.76 kB
[frontend:build:proprietary] dist/assets/PageLayoutSettings-IzmKAE0a.js.br                     0.77 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-CkjrW_s2.css.br       0.77 kB
[frontend:build:proprietary] dist/assets/ExtractPages-CILQjW3B.js.gz                           0.78 kB
[frontend:build:proprietary] dist/assets/RemovePassword-DDRu-leo.js.gz                         0.78 kB
[frontend:build:proprietary] dist/assets/useBaseTool-BykdGST-.js.gz                            0.78 kB
[frontend:build:proprietary] dist/assets/styles-BaSic968.css.gz                                0.80 kB
[frontend:build:proprietary] dist/assets/AutoRename-OGE7jVx1.js.gz                             0.81 kB
[frontend:build:proprietary] dist/assets/ChangePermissions-DQOCEEI8.js.gz                      0.83 kB
[frontend:build:proprietary] dist/assets/ShowJS-DZ9Eyz-s.css.gz                                0.83 kB
[frontend:build:proprietary] dist/assets/ReplaceColorSettings-l2SYI_Pm.js.gz                   0.83 kB
[frontend:build:proprietary] dist/assets/AdjustPageScale-BSokWOJe.js.br                        0.84 kB
[frontend:build:proprietary] dist/assets/RemovePages-ja7s9YJT.js.br                            0.86 kB
[frontend:build:proprietary] dist/assets/PageLayoutSettings-IzmKAE0a.js.gz                     0.90 kB
[frontend:build:proprietary] dist/assets/PageEditor-LTP_4RLU.css.gz                            0.93 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-CMCHwpY1.css.br                        0.95 kB
[frontend:build:proprietary] dist/assets/TimestampPdf-D3Q1XQ7f.js.br                           0.95 kB
[frontend:build:proprietary] dist/assets/AddPageNumbers-CLAWZSrY.js.br                         0.97 kB
[frontend:build:proprietary] dist/assets/Flatten-BSP9vsMx.js.br                                0.98 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-CkjrW_s2.css.gz       0.99 kB
[frontend:build:proprietary] dist/index.html                                                   1.00 kB │ gzip:     0.50 kB
[frontend:build:proprietary] dist/assets/WatermarkFormatting-OlurwIbl.js.br                    1.00 kB
[frontend:build:proprietary] dist/assets/AdjustPageScale-BSokWOJe.js.gz                        1.02 kB
[frontend:build:proprietary] dist/assets/RemovePages-ja7s9YJT.js.gz                            1.02 kB
[frontend:build:proprietary] dist/assets/Compress-CVbY11Zj.js.br                               1.03 kB
[frontend:build:proprietary] dist/assets/RemoveBlanks-ro07PGYZ.js.br                           1.04 kB
[frontend:build:proprietary] dist/assets/Convert-eFGrW0sx.js.br                                1.04 kB
[frontend:build:proprietary] dist/assets/AddAttachments-Cy7gEPcl.js.br                         1.05 kB
[frontend:build:proprietary] dist/assets/TimestampPdf-D3Q1XQ7f.js.gz                           1.10 kB
[frontend:build:proprietary] dist/assets/FormFill-ChcRngcu.css.br                              1.11 kB
[frontend:build:proprietary] dist/assets/AddPageNumbers-CLAWZSrY.js.gz                         1.11 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BzL6Gb5Z.css.br               1.13 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-CMCHwpY1.css.gz                        1.13 kB
[frontend:build:proprietary] dist/assets/WordsToRedactInput-Gw8z6rOG.js.br                     1.13 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplit-z1kpr8DD.js.br                      1.13 kB
[frontend:build:proprietary] dist/assets/ReplaceColor-B5-2NB9e.js.br                           1.15 kB
[frontend:build:proprietary] dist/assets/AddAttachmentsSettings-DJY3Z0Y3.js.br                 1.16 kB
[frontend:build:proprietary] dist/assets/BookletImpositionSettings-CdorFA6-.js.br              1.17 kB
[frontend:build:proprietary] dist/assets/PageEditorControls-Dzuvwjsa.js.br                     1.17 kB
[frontend:build:proprietary] dist/assets/OverlayPdfs-Dln0SaQn.js.br                            1.17 kB
[frontend:build:proprietary] dist/assets/AddPassword-Biu-I2c7.js.br                            1.18 kB
[frontend:build:proprietary] dist/assets/Convert-eFGrW0sx.js.gz                                1.19 kB
[frontend:build:proprietary] dist/assets/Flatten-BSP9vsMx.js.gz                                1.20 kB
[frontend:build:proprietary] dist/assets/AddAttachments-Cy7gEPcl.js.gz                         1.21 kB
[frontend:build:proprietary] dist/assets/WatermarkFormatting-OlurwIbl.js.gz                    1.22 kB
[frontend:build:proprietary] dist/assets/Rotate-DKGIXZ54.js.br                                 1.23 kB
[frontend:build:proprietary] dist/assets/Viewer-DZevCBcV.css.br                                1.23 kB
[frontend:build:proprietary] dist/assets/Compress-CVbY11Zj.js.gz                               1.23 kB
[frontend:build:proprietary] dist/assets/OverlayPdfsSettings-Dxvm6gRu.js.br                    1.25 kB
[frontend:build:proprietary] dist/assets/BookletImposition-D4WLmOCq.js.br                      1.26 kB
[frontend:build:proprietary] dist/assets/RemoveBlanks-ro07PGYZ.js.gz                           1.27 kB
[frontend:build:proprietary] dist/assets/PriceDisplay-BBvVjBNh.js.br                           1.30 kB
[frontend:build:proprietary] dist/assets/PageEditorControls-Dzuvwjsa.js.gz                     1.31 kB
[frontend:build:proprietary] dist/assets/WordsToRedactInput-Gw8z6rOG.js.gz                     1.31 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BzL6Gb5Z.css.gz               1.34 kB
[frontend:build:proprietary] dist/assets/ChangeMetadata-PBQnxyeA.js.br                         1.34 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplit-z1kpr8DD.js.gz                      1.34 kB
[frontend:build:proprietary] dist/assets/FormFill-ChcRngcu.css.gz                              1.35 kB
[frontend:build:proprietary] dist/assets/BookletImpositionSettings-CdorFA6-.js.gz              1.38 kB
[frontend:build:proprietary] dist/assets/AddAttachmentsSettings-DJY3Z0Y3.js.gz                 1.38 kB
[frontend:build:proprietary] dist/assets/ReplaceColor-B5-2NB9e.js.gz                           1.38 kB
[frontend:build:proprietary] dist/assets/OverlayPdfs-Dln0SaQn.js.gz                            1.39 kB
[frontend:build:proprietary] dist/assets/OverlayPdfsSettings-Dxvm6gRu.js.gz                    1.40 kB
[frontend:build:proprietary] dist/assets/AddPassword-Biu-I2c7.js.gz                            1.43 kB
[frontend:build:proprietary] dist/assets/Rotate-DKGIXZ54.js.gz                                 1.44 kB
[frontend:build:proprietary] dist/assets/PriceDisplay-BBvVjBNh.js.gz                           1.48 kB
[frontend:build:proprietary] dist/assets/Viewer-DZevCBcV.css.gz                                1.48 kB
[frontend:build:proprietary] dist/assets/BookletImposition-D4WLmOCq.js.gz                      1.49 kB
[frontend:build:proprietary] dist/assets/Table-D7wqMFdx.js.br                                  1.49 kB
[frontend:build:proprietary] dist/assets/CompressSettings-CK2R1jsF.js.br                       1.52 kB
[frontend:build:proprietary] dist/assets/SplitSettings-taX5Or4Z.js.br                          1.53 kB
[frontend:build:proprietary] dist/assets/AdjustContrast-CaNaUSa_.js.br                         1.59 kB
[frontend:build:proprietary] dist/assets/ChangeMetadata-PBQnxyeA.js.gz                         1.62 kB
[frontend:build:proprietary] dist/assets/Accordion-BATVUpqm.js.br                              1.64 kB
[frontend:build:proprietary] dist/assets/ColorInput-Bo2ORoBJ.js.br                             1.67 kB
[frontend:build:proprietary] dist/assets/Table-D7wqMFdx.js.gz                                  1.67 kB
[frontend:build:proprietary] dist/assets/useThumbnailGeneration-CFR8YptL.js.br                 1.77 kB
[frontend:build:proprietary] dist/assets/CompressSettings-CK2R1jsF.js.gz                       1.78 kB
[frontend:build:proprietary] dist/assets/SplitSettings-taX5Or4Z.js.gz                          1.79 kB
[frontend:build:proprietary] dist/assets/Accordion-BATVUpqm.js.gz                              1.82 kB
[frontend:build:proprietary] dist/assets/AdjustContrast-CaNaUSa_.js.gz                         1.82 kB
[frontend:build:proprietary] dist/assets/ColorInput-Bo2ORoBJ.js.gz                             1.84 kB
[frontend:build:proprietary] dist/assets/ReorganizePages-D6-uCVgK.js.br                        1.84 kB
[frontend:build:proprietary] dist/assets/Merge-CGQQpQJl.js.br                                  1.90 kB
[frontend:build:proprietary] dist/assets/compareWorker-9BT5gm9c.js.br                          1.91 kB
[frontend:build:proprietary] dist/assets/useSavedSignatures-bwNkyDPu.js.br                     1.96 kB
[frontend:build:proprietary] dist/assets/useThumbnailGeneration-CFR8YptL.js.gz                 1.97 kB
[frontend:build:proprietary] dist/assets/OCR-BRojNlgN.js.br                                    1.98 kB
[frontend:build:proprietary] dist/assets/createToolFlow-C-Iz9YaX.js.br                         2.00 kB
[frontend:build:proprietary] dist/assets/CertSign-DPwySfcn.js.br                               2.01 kB
[frontend:build:proprietary] dist/assets/compareWorker-9BT5gm9c.js.gz                          2.04 kB
[frontend:build:proprietary] dist/assets/ReorganizePages-D6-uCVgK.js.gz                        2.14 kB
[frontend:build:proprietary] dist/assets/Merge-CGQQpQJl.js.gz                                  2.16 kB
[frontend:build:proprietary] dist/assets/useSavedSignatures-bwNkyDPu.js.gz                     2.18 kB
[frontend:build:proprietary] dist/assets/createToolFlow-C-Iz9YaX.js.gz                         2.25 kB
[frontend:build:proprietary] dist/assets/FileEditor-BXZhHh82.css.br                            2.27 kB
[frontend:build:proprietary] dist/assets/AddWatermark-DOWcGoN7.js.br                           2.34 kB
[frontend:build:proprietary] dist/assets/OCR-BRojNlgN.js.gz                                    2.34 kB
[frontend:build:proprietary] dist/assets/Pagination-De2L2xsZ.js.br                             2.40 kB
[frontend:build:proprietary] dist/assets/CertSign-DPwySfcn.js.gz                               2.41 kB
[frontend:build:proprietary] dist/assets/Slider-ooREHxvO.js.br                                 2.49 kB
[frontend:build:proprietary] dist/assets/authentik-Dwk9ywUh.svg.br                             2.56 kB
[frontend:build:proprietary] dist/assets/Split-B6XX1xA_.js.br                                  2.58 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-BNua21v8.js.br       2.63 kB
[frontend:build:proprietary] dist/assets/FileEditor-BXZhHh82.css.gz                            2.65 kB
[frontend:build:proprietary] dist/assets/Pagination-De2L2xsZ.js.gz                             2.68 kB
[frontend:build:proprietary] dist/assets/ImageUploader-BcsVLp-9.js.br                          2.69 kB
[frontend:build:proprietary] dist/assets/Redact-DeKaDM4o.js.br                                 2.72 kB
[frontend:build:proprietary] dist/assets/Crop-Db1iSoo0.js.br                                   2.72 kB
[frontend:build:proprietary] dist/assets/Slider-ooREHxvO.js.gz                                 2.77 kB
[frontend:build:proprietary] dist/assets/AddWatermark-DOWcGoN7.js.gz                           2.81 kB
[frontend:build:proprietary] dist/assets/LoginLightModeHeader-BHWFo69e.svg.br                  2.83 kB
[frontend:build:proprietary] dist/assets/keycloak-DM6ZSSwi.svg.br                              2.87 kB
[frontend:build:proprietary] dist/assets/Compare-CgSSIvn3.css.br                               2.94 kB
[frontend:build:proprietary] dist/assets/PageLayout-DuArRgDW.js.br                             2.94 kB
[frontend:build:proprietary] dist/assets/ImageUploader-BcsVLp-9.js.gz                          3.03 kB
[frontend:build:proprietary] dist/assets/MultiSelect-DoI6zRWA.js.br                            3.03 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-BNua21v8.js.gz       3.06 kB
[frontend:build:proprietary] dist/assets/Split-B6XX1xA_.js.gz                                  3.09 kB
[frontend:build:proprietary] dist/assets/authentik-Dwk9ywUh.svg.gz                             3.09 kB
[frontend:build:proprietary] dist/assets/Crop-Db1iSoo0.js.gz                                   3.10 kB
[frontend:build:proprietary] dist/assets/Redact-DeKaDM4o.js.gz                                 3.20 kB
[frontend:build:proprietary] dist/assets/SignatureAppearanceSettings-BRZzyQFk.js.br            3.21 kB
[frontend:build:proprietary] dist/assets/keycloak-DM6ZSSwi.svg.gz                              3.22 kB
[frontend:build:proprietary] dist/assets/createStampTool-Cum3gR28.js.br                        3.27 kB
[frontend:build:proprietary] dist/assets/LoginLightModeHeader-BHWFo69e.svg.gz                  3.33 kB
[frontend:build:proprietary] dist/assets/AddStamp-DRfLkmez.js.br                               3.35 kB
[frontend:build:proprietary] dist/assets/MultiSelect-DoI6zRWA.js.gz                            3.35 kB
[frontend:build:proprietary] dist/assets/Compare-CgSSIvn3.css.gz                               3.37 kB
[frontend:build:proprietary] dist/assets/PageLayout-DuArRgDW.js.gz                             3.41 kB
[frontend:build:proprietary] dist/assets/SignatureAppearanceSettings-BRZzyQFk.js.gz            3.60 kB
[frontend:build:proprietary] dist/assets/createStampTool-Cum3gR28.js.gz                        3.67 kB
[frontend:build:proprietary] dist/assets/AddStamp-DRfLkmez.js.gz                               3.74 kB
[frontend:build:proprietary] dist/assets/vendor-react-CW0cBZaz.js.br                           3.82 kB
[frontend:build:proprietary] dist/assets/FileManagerView-Cr6XM_Pe.css.br                       3.82 kB
[frontend:build:proprietary] dist/assets/FormFill-BKvgQsSI.js.br                               4.02 kB
[frontend:build:proprietary] dist/assets/cloudron-CE2lB6-G.svg.br                              4.03 kB
[frontend:build:proprietary] dist/assets/ColorPicker-BA3uOqz2.js.br                            4.07 kB
[frontend:build:proprietary] dist/assets/ShowJS-CZ1kseyU.js.br                                 4.19 kB
[frontend:build:proprietary] dist/assets/oidc-CQnNXu0z.svg.br                                  4.24 kB
[frontend:build:proprietary] dist/assets/ToolStep-D464Ryif.js.br                               4.25 kB
[frontend:build:proprietary] dist/assets/vendor-react-CW0cBZaz.js.gz                           4.28 kB
[frontend:build:proprietary] dist/assets/FileManagerView-Cr6XM_Pe.css.gz                       4.41 kB
[frontend:build:proprietary] dist/assets/OCRSettings-BysYQxn-.js.br                            4.41 kB
[frontend:build:proprietary] dist/assets/ColorPicker-BA3uOqz2.js.gz                            4.47 kB
[frontend:build:proprietary] dist/assets/FormFill-BKvgQsSI.js.gz                               4.51 kB
[frontend:build:proprietary] dist/assets/ShowJS-CZ1kseyU.js.gz                                 4.66 kB
[frontend:build:proprietary] dist/assets/ToolStep-D464Ryif.js.gz                               4.76 kB
[frontend:build:proprietary] dist/assets/cloudron-CE2lB6-G.svg.gz                              4.78 kB
[frontend:build:proprietary] dist/assets/ConvertSettings-Dh4AzTKt.js.br                        4.99 kB
[frontend:build:proprietary] dist/assets/compareWorker-9BT5gm9c.js                             5.14 kB
[frontend:build:proprietary] dist/assets/OCRSettings-BysYQxn-.js.gz                            5.16 kB
[frontend:build:proprietary] dist/assets/oidc-CQnNXu0z.svg.gz                                  5.21 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-B5Elvq5f.js.br        5.23 kB
[frontend:build:proprietary] dist/assets/EditTableOfContents-DM4kmemA.js.br                    5.24 kB
[frontend:build:proprietary] dist/assets/LoginBackgroundPanel-DkWRvf5z.png                     5.43 kB
[frontend:build:proprietary] dist/assets/ConvertSettings-Dh4AzTKt.js.gz                        5.66 kB
[frontend:build:proprietary] dist/assets/EditTableOfContents-DM4kmemA.js.gz                    5.92 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-B5Elvq5f.js.gz        5.99 kB
[frontend:build:proprietary] dist/assets/authentik-Dwk9ywUh.svg                                7.02 kB │ gzip:     3.09 kB
[frontend:build:proprietary] dist/assets/GetPdfInfo-d25rvjuR.js.br                             7.12 kB
[frontend:build:proprietary] dist/assets/keycloak-DM6ZSSwi.svg                                 7.58 kB │ gzip:     3.22 kB
[frontend:build:proprietary] dist/assets/GetPdfInfo-d25rvjuR.js.gz                             7.98 kB
[frontend:build:proprietary] dist/assets/LoginLightModeHeader-BHWFo69e.svg                     7.99 kB │ gzip:     3.33 kB
[frontend:build:proprietary] dist/assets/index-ChI6S0o2.js.br                                  8.17 kB
[frontend:build:proprietary] dist/assets/Annotate-DJEYEJUE.js.br                               8.43 kB
[frontend:build:proprietary] dist/assets/index-ChI6S0o2.js.gz                                  9.19 kB
[frontend:build:proprietary] dist/assets/useMetadataExtraction-CmPoMeLe.js.br                  9.22 kB
[frontend:build:proprietary] dist/assets/Annotate-DJEYEJUE.js.gz                               9.50 kB
[frontend:build:proprietary] dist/assets/cloudron-CE2lB6-G.svg                                 9.74 kB │ gzip:     4.78 kB
[frontend:build:proprietary] dist/assets/useMetadataExtraction-CmPoMeLe.js.gz                 10.21 kB
[frontend:build:proprietary] dist/assets/ValidateSignature-BfGFYB8A.js.br                     10.28 kB
[frontend:build:proprietary] dist/assets/pick-calendar-levels-props-EryiUE2a.js.br            10.36 kB
[frontend:build:proprietary] dist/assets/SignSettings-Bc73IaV6.js.br                          11.46 kB
[frontend:build:proprietary] dist/assets/ValidateSignature-BfGFYB8A.js.gz                     11.46 kB
[frontend:build:proprietary] dist/assets/oidc-CQnNXu0z.svg                                    11.59 kB │ gzip:     5.21 kB
[frontend:build:proprietary] dist/assets/pick-calendar-levels-props-EryiUE2a.js.gz            11.72 kB
[frontend:build:proprietary] dist/assets/SignSettings-Bc73IaV6.js.gz                          12.75 kB
[frontend:build:proprietary] dist/assets/FileEditor-aaTvJHkY.js.br                            12.77 kB
[frontend:build:proprietary] dist/assets/Automate-BmNAC_Cd.js.br                              13.60 kB
[frontend:build:proprietary] dist/assets/FileEditor-aaTvJHkY.js.gz                            14.14 kB
[frontend:build:proprietary] dist/assets/Automate-BmNAC_Cd.js.gz                              15.39 kB
[frontend:build:proprietary] dist/assets/SharedSign-DjePoK_M.js.br                            15.92 kB
[frontend:build:proprietary] dist/assets/FileManagerView-DDZIcm0w.js.br                       16.21 kB
[frontend:build:proprietary] dist/assets/SharedSign-DjePoK_M.js.gz                            18.17 kB
[frontend:build:proprietary] dist/assets/FileManagerView-DDZIcm0w.js.gz                       18.40 kB
[frontend:build:proprietary] dist/assets/Compare-ZxpZaYaQ.js.br                               23.54 kB
[frontend:build:proprietary] dist/assets/Compare-ZxpZaYaQ.js.gz                               26.67 kB
[frontend:build:proprietary] dist/assets/PdfTextEditor-Bee0XL9J.js.br                         27.13 kB
[frontend:build:proprietary] dist/assets/PdfTextEditor-Bee0XL9J.js.gz                         31.08 kB
[frontend:build:proprietary] dist/assets/PageEditor-gPj3As_J.js.br                            35.99 kB
[frontend:build:proprietary] dist/assets/Viewer-udzHuUwp.js.br                                38.67 kB
[frontend:build:proprietary] dist/assets/PageEditor-gPj3As_J.js.gz                            40.72 kB
[frontend:build:proprietary] dist/assets/Viewer-udzHuUwp.js.gz                                45.37 kB
[frontend:build:proprietary] dist/assets/index-BIRenwS1.css.br                                51.53 kB
[frontend:build:proprietary] dist/assets/index-BIRenwS1.css.gz                                62.13 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-58zTfFwR.js.br                        68.81 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-58zTfFwR.js.gz                        84.90 kB
[frontend:build:proprietary] dist/assets/AuditChartsSection-BrH5Cxu3.js.br                    93.34 kB
[frontend:build:proprietary] dist/assets/AuditChartsSection-BrH5Cxu3.js.gz                   110.50 kB
[frontend:build:proprietary] dist/assets/pixelCompareWorker-CLSuGMj2.js.br                   119.93 kB
[frontend:build:proprietary] dist/assets/pixelCompareWorker-CLSuGMj2.js.gz                   142.39 kB
[frontend:build:proprietary] dist/assets/pdf-engine-BPdFjzQc.js.br                           151.70 kB
[frontend:build:proprietary] dist/assets/pdf-engine-BPdFjzQc.js.gz                           199.94 kB
[frontend:build:proprietary] dist/assets/index-DKExZBDM.js.br                                222.03 kB
[frontend:build:proprietary] dist/assets/SecurePDF-2883oxel.png                              234.49 kB
[frontend:build:proprietary] dist/assets/index-DKExZBDM.js.gz                                250.47 kB
[frontend:build:proprietary] dist/assets/pdf.worker.min-DiYokoyG.mjs.br                      315.82 kB
[frontend:build:proprietary] dist/assets/pdf.worker.min-DiYokoyG.mjs.gz                      382.58 kB
[frontend:build:proprietary] dist/assets/pixelCompareWorker-CLSuGMj2.js                      469.75 kB
[frontend:build:proprietary] dist/assets/AddToPDF-BPHLX1DK.png                               734.20 kB
[frontend:build:proprietary] dist/assets/index-2TB6MpHU.js.br                                821.46 kB
[frontend:build:proprietary] dist/assets/index-2TB6MpHU.js.gz                              1,009.88 kB
[frontend:build:proprietary] dist/assets/pdf.worker.min-DiYokoyG.mjs                       1,292.87 kB
[frontend:build:proprietary] dist/assets/pdfium-RAgkpwfK.wasm                              4,633.79 kB │ gzip: 2,138.03 kB
[frontend:build:proprietary] dist/assets/HoverActionMenu-C_b7tJea.css                          0.38 kB │ gzip:     0.27 kB
[frontend:build:proprietary] dist/assets/ObscuredOverlay-qW5WBsHl.css                          0.61 kB │ gzip:     0.33 kB
[frontend:build:proprietary] dist/assets/OverlayPdfsSettings-CHa0npci.css                      0.67 kB │ gzip:     0.36 kB
[frontend:build:proprietary] dist/assets/ShowJS-DZ9Eyz-s.css                                   1.85 kB │ gzip:     0.83 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-Bc95VS3p.css         2.11 kB │ gzip:     0.73 kB
[frontend:build:proprietary] dist/assets/PageEditor-LTP_4RLU.css                               2.32 kB │ gzip:     0.93 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-CkjrW_s2.css          2.50 kB │ gzip:     0.99 kB
[frontend:build:proprietary] dist/assets/styles-BaSic968.css                                   2.52 kB │ gzip:     0.80 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-CMCHwpY1.css                           4.75 kB │ gzip:     1.13 kB
[frontend:build:proprietary] dist/assets/FormFill-ChcRngcu.css                                 5.05 kB │ gzip:     1.35 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BzL6Gb5Z.css                  5.15 kB │ gzip:     1.34 kB
[frontend:build:proprietary] dist/assets/Viewer-DZevCBcV.css                                   6.87 kB │ gzip:     1.49 kB
[frontend:build:proprietary] dist/assets/FileEditor-BXZhHh82.css                              10.33 kB │ gzip:     2.66 kB
[frontend:build:proprietary] dist/assets/Compare-CgSSIvn3.css                                 16.82 kB │ gzip:     3.37 kB
[frontend:build:proprietary] dist/assets/FileManagerView-Cr6XM_Pe.css                         23.74 kB │ gzip:     4.45 kB
[frontend:build:proprietary] dist/assets/index-BIRenwS1.css                                  390.07 kB │ gzip:    62.87 kB
[frontend:build:proprietary] dist/assets/Sort-BAyH98zn.js                                      0.13 kB │ gzip:     0.14 kB
[frontend:build:proprietary] dist/assets/Warning-37v_UMHJ.js                                   0.14 kB │ gzip:     0.14 kB
[frontend:build:proprietary] dist/assets/TextFields-krUNpcSl.js                                0.14 kB │ gzip:     0.15 kB
[frontend:build:proprietary] dist/assets/ViewList-ebgBovHE.js                                  0.17 kB │ gzip:     0.16 kB
[frontend:build:proprietary] dist/assets/Error-DR5sMY9s.js                                     0.19 kB │ gzip:     0.17 kB
[frontend:build:proprietary] dist/assets/Save-B8MziS5M.js                                      0.22 kB │ gzip:     0.19 kB
[frontend:build:proprietary] dist/assets/Undo-DeEGJyIP.js                                      0.24 kB │ gzip:     0.21 kB
[frontend:build:proprietary] dist/assets/fileStubHelpers-CnAaZ99N.js                           0.27 kB │ gzip:     0.23 kB
[frontend:build:proprietary] dist/assets/Refresh-DYEJB5fo.js                                   0.29 kB │ gzip:     0.24 kB
[frontend:build:proprietary] dist/assets/DownloadRounded-BQX4aOeo.js                           0.31 kB │ gzip:     0.23 kB
[frontend:build:proprietary] dist/assets/textUtils-B7NfPJfH.js                                 0.33 kB │ gzip:     0.22 kB
[frontend:build:proprietary] dist/assets/useWorkbenchBarButtons-DfjDJbDH.js                    0.33 kB │ gzip:     0.25 kB
[frontend:build:proprietary] dist/assets/FileUploadButton-4Wm2wgms.js                          0.40 kB │ gzip:     0.29 kB
[frontend:build:proprietary] dist/assets/useViewScopedFiles-r_mLNy5_.js                        0.42 kB │ gzip:     0.29 kB
[frontend:build:proprietary] dist/assets/ChangePermissionsSettings-lIRbRiFt.js                 0.44 kB │ gzip:     0.32 kB
[frontend:build:proprietary] dist/assets/useWheelZoom-W1oI9Gj2.js                              0.46 kB │ gzip:     0.35 kB
[frontend:build:proprietary] dist/assets/CropAutomationSettings-CJPnVH-D.js                    0.50 kB │ gzip:     0.35 kB
[frontend:build:proprietary] dist/assets/AdjustContrastSingleStepSettings-yTqIEyKd.js          0.51 kB │ gzip:     0.30 kB
[frontend:build:proprietary] dist/assets/RemovePasswordSettings-8p0RdR59.js                    0.52 kB │ gzip:     0.33 kB
[frontend:build:proprietary] dist/assets/SliderWithInput-DozGmEc0.js                           0.54 kB │ gzip:     0.34 kB
[frontend:build:proprietary] dist/assets/NumberInputWithUnit-CCLxJ79p.js                       0.55 kB │ gzip:     0.38 kB
[frontend:build:proprietary] dist/assets/useAccordionSteps-C06hmPyE.js                         0.55 kB │ gzip:     0.36 kB
[frontend:build:proprietary] dist/assets/ExtractImagesSettings-CyGkr3UN.js                     0.57 kB │ gzip:     0.40 kB
[frontend:build:proprietary] dist/assets/RotateAutomationSettings-DuLUgrOf.js                  0.59 kB │ gzip:     0.38 kB
[frontend:build:proprietary] dist/assets/Draw-BikzXnFS.js                                      0.62 kB │ gzip:     0.40 kB
[frontend:build:proprietary] dist/assets/Code-D3LGOIMl.js                                      0.63 kB │ gzip:     0.40 kB
[frontend:build:proprietary] dist/assets/ExtractPagesSettings-C73R5SSM.js                      0.63 kB │ gzip:     0.42 kB
[frontend:build:proprietary] dist/assets/AddStampAutomationSettings-BOpmeRoe.js                0.67 kB │ gzip:     0.39 kB
[frontend:build:proprietary] dist/assets/MergeSettings-BCKr9u5g.js                             0.70 kB │ gzip:     0.37 kB
[frontend:build:proprietary] dist/assets/CertSignAutomationSettings-DQOl_HVr.js                0.70 kB │ gzip:     0.33 kB
[frontend:build:proprietary] dist/assets/ObscuredOverlay-BEXpgTlf.js                           0.71 kB │ gzip:     0.36 kB
[frontend:build:proprietary] dist/assets/AddText-CJw3r69t.js                                   0.79 kB │ gzip:     0.44 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAutomationSettings-DY4JAgaD.js          0.79 kB │ gzip:     0.41 kB
[frontend:build:proprietary] dist/assets/AddImage-Tb646Kqh.js                                  0.79 kB │ gzip:     0.44 kB
[frontend:build:proprietary] dist/assets/RemovePagesSettings-Qj4FPdcQ.js                       0.80 kB │ gzip:     0.49 kB
[frontend:build:proprietary] dist/assets/Skeleton-eLDy4WPp.js                                  0.80 kB │ gzip:     0.48 kB
[frontend:build:proprietary] dist/assets/RotateRight-CbQS60gl.js                               0.81 kB │ gzip:     0.48 kB
[frontend:build:proprietary] dist/assets/Sign-BRvodSH8.js                                      0.83 kB │ gzip:     0.47 kB
[frontend:build:proprietary] dist/assets/SplitAutomationSettings-DWQNvDPV.js                   0.83 kB │ gzip:     0.49 kB
[frontend:build:proprietary] dist/assets/Repair-aoaj7OXj.js                                    0.88 kB │ gzip:     0.51 kB
[frontend:build:proprietary] dist/assets/SingleLargePage-D94QSssl.js                           0.92 kB │ gzip:     0.54 kB
[frontend:build:proprietary] dist/assets/UnlockPdfForms-CA8BmBdu.js                            0.92 kB │ gzip:     0.53 kB
[frontend:build:proprietary] dist/assets/RemoveCertificateSign-Bg1SSUKg.js                     0.92 kB │ gzip:     0.53 kB
[frontend:build:proprietary] dist/assets/SanitizeSettings-3lbHI0SD.js                          0.94 kB │ gzip:     0.51 kB
[frontend:build:proprietary] dist/assets/RedactSingleStepSettings-iiLiurgN.js                  0.96 kB │ gzip:     0.51 kB
[frontend:build:proprietary] dist/assets/RemoveImage-8K3P726t.js                               0.97 kB │ gzip:     0.55 kB
[frontend:build:proprietary] dist/assets/HoverActionMenu-CINW9fxu.js                           1.00 kB │ gzip:     0.57 kB
[frontend:build:proprietary] dist/assets/AdjustContrastColorSettings-BYt-VepI.js               1.00 kB │ gzip:     0.37 kB
[frontend:build:proprietary] dist/assets/AddWatermarkSingleStepSettings-DX5Lx78V.js            1.01 kB │ gzip:     0.48 kB
[frontend:build:proprietary] dist/assets/signaturePreview-B95QiOc8.js                          1.05 kB │ gzip:     0.60 kB
[frontend:build:proprietary] dist/assets/FlattenSettings-DWJsZVxh.js                           1.11 kB │ gzip:     0.61 kB
[frontend:build:proprietary] dist/assets/ButtonSelector-C-oVwO0F.js                            1.12 kB │ gzip:     0.58 kB
[frontend:build:proprietary] dist/assets/ExtractImages-izgJURDD.js                             1.21 kB │ gzip:     0.62 kB
[frontend:build:proprietary] dist/assets/Sanitize-BvRY6Wjx.js                                  1.21 kB │ gzip:     0.63 kB
[frontend:build:proprietary] dist/assets/AddPasswordSettings-BAHyvnTp.js                       1.26 kB │ gzip:     0.54 kB
[frontend:build:proprietary] dist/assets/RemoveBlanksSettings-DXS1kW8y.js                      1.35 kB │ gzip:     0.65 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BkZlj5B4.js                   1.37 kB │ gzip:     0.68 kB
[frontend:build:proprietary] dist/assets/ChangeMetadataSingleStep-y6vBqYAs.js                  1.41 kB │ gzip:     0.53 kB
[frontend:build:proprietary] dist/assets/AdjustPageScaleSettings-Sfss_fMC.js                   1.45 kB │ gzip:     0.69 kB
[frontend:build:proprietary] dist/assets/RemoveAnnotations-D9_YCXIR.js                         1.46 kB │ gzip:     0.73 kB
[frontend:build:proprietary] dist/assets/useBaseTool-BykdGST-.js                               1.47 kB │ gzip:     0.78 kB
[frontend:build:proprietary] dist/assets/usePageSelectionTips-BWconWbz.js                      1.50 kB │ gzip:     0.65 kB
[frontend:build:proprietary] dist/assets/ExtractPages-CILQjW3B.js                              1.53 kB │ gzip:     0.78 kB
[frontend:build:proprietary] dist/assets/List-BeJ2XdrD.js                                      1.54 kB │ gzip:     0.75 kB
[frontend:build:proprietary] dist/assets/RemovePassword-DDRu-leo.js                            1.58 kB │ gzip:     0.78 kB
[frontend:build:proprietary] dist/assets/use-move-CmntEdrY.js                                  1.64 kB │ gzip:     0.70 kB
[frontend:build:proprietary] dist/assets/AutoRename-OGE7jVx1.js                                1.67 kB │ gzip:     0.81 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplitSettings-BB9Pvcvh.js                 1.71 kB │ gzip:     0.64 kB
[frontend:build:proprietary] dist/assets/ChangePermissions-DQOCEEI8.js                         1.74 kB │ gzip:     0.83 kB
[frontend:build:proprietary] dist/assets/CropCoordinateInputs-DorMFtsv.js                      1.91 kB │ gzip:     0.73 kB
[frontend:build:proprietary] dist/assets/PageLayoutSettings-IzmKAE0a.js                        2.03 kB │ gzip:     0.90 kB
[frontend:build:proprietary] dist/assets/TimestampPdf-D3Q1XQ7f.js                              2.23 kB │ gzip:     1.10 kB
[frontend:build:proprietary] dist/assets/AddPageNumbers-CLAWZSrY.js                            2.27 kB │ gzip:     1.11 kB
[frontend:build:proprietary] dist/assets/ReplaceColorSettings-l2SYI_Pm.js                      2.33 kB │ gzip:     0.83 kB
[frontend:build:proprietary] dist/assets/AdjustPageScale-BSokWOJe.js                           2.35 kB │ gzip:     1.02 kB
[frontend:build:proprietary] dist/assets/Convert-eFGrW0sx.js                                   2.36 kB │ gzip:     1.19 kB
[frontend:build:proprietary] dist/assets/AddAttachments-Cy7gEPcl.js                            2.45 kB │ gzip:     1.21 kB
[frontend:build:proprietary] dist/assets/RemovePages-ja7s9YJT.js                               2.45 kB │ gzip:     1.02 kB
[frontend:build:proprietary] dist/assets/Flatten-BSP9vsMx.js                                   2.72 kB │ gzip:     1.20 kB
[frontend:build:proprietary] dist/assets/Compress-CVbY11Zj.js                                  2.76 kB │ gzip:     1.23 kB
[frontend:build:proprietary] dist/assets/WordsToRedactInput-Gw8z6rOG.js                        3.03 kB │ gzip:     1.31 kB
[frontend:build:proprietary] dist/assets/AddAttachmentsSettings-DJY3Z0Y3.js                    3.09 kB │ gzip:     1.38 kB
[frontend:build:proprietary] dist/assets/RemoveBlanks-ro07PGYZ.js                              3.10 kB │ gzip:     1.27 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplit-z1kpr8DD.js                         3.14 kB │ gzip:     1.34 kB
[frontend:build:proprietary] dist/assets/Rotate-DKGIXZ54.js                                    3.29 kB │ gzip:     1.44 kB
[frontend:build:proprietary] dist/assets/AddPassword-Biu-I2c7.js                               3.29 kB │ gzip:     1.43 kB
[frontend:build:proprietary] dist/assets/WatermarkFormatting-OlurwIbl.js                       3.30 kB │ gzip:     1.22 kB
[frontend:build:proprietary] dist/assets/OverlayPdfs-Dln0SaQn.js                               3.45 kB │ gzip:     1.39 kB
[frontend:build:proprietary] dist/assets/ReplaceColor-B5-2NB9e.js                              3.47 kB │ gzip:     1.38 kB
[frontend:build:proprietary] dist/assets/PriceDisplay-BBvVjBNh.js                              3.52 kB │ gzip:     1.48 kB
[frontend:build:proprietary] dist/assets/PageEditorControls-Dzuvwjsa.js                        3.55 kB │ gzip:     1.31 kB
[frontend:build:proprietary] dist/assets/OverlayPdfsSettings-Dxvm6gRu.js                       3.77 kB │ gzip:     1.40 kB
[frontend:build:proprietary] dist/assets/BookletImposition-D4WLmOCq.js                         3.93 kB │ gzip:     1.49 kB
[frontend:build:proprietary] dist/assets/ColorInput-Bo2ORoBJ.js                                3.98 kB │ gzip:     1.84 kB
[frontend:build:proprietary] dist/assets/AdjustContrast-CaNaUSa_.js                            4.06 kB │ gzip:     1.82 kB
[frontend:build:proprietary] dist/assets/BookletImpositionSettings-CdorFA6-.js                 4.09 kB │ gzip:     1.38 kB
[frontend:build:proprietary] dist/assets/Table-D7wqMFdx.js                                     4.25 kB │ gzip:     1.67 kB
[frontend:build:proprietary] dist/assets/CompressSettings-CK2R1jsF.js                          4.43 kB │ gzip:     1.78 kB
[frontend:build:proprietary] dist/assets/Merge-CGQQpQJl.js                                     4.63 kB │ gzip:     2.16 kB
[frontend:build:proprietary] dist/assets/Accordion-BATVUpqm.js                                 4.63 kB │ gzip:     1.82 kB
[frontend:build:proprietary] dist/assets/ReorganizePages-D6-uCVgK.js                           5.09 kB │ gzip:     2.14 kB
[frontend:build:proprietary] dist/assets/ChangeMetadata-PBQnxyeA.js                            5.18 kB │ gzip:     1.62 kB
[frontend:build:proprietary] dist/assets/useThumbnailGeneration-CFR8YptL.js                    5.21 kB │ gzip:     1.97 kB
[frontend:build:proprietary] dist/assets/createToolFlow-C-Iz9YaX.js                            5.37 kB │ gzip:     2.25 kB
[frontend:build:proprietary] dist/assets/SplitSettings-taX5Or4Z.js                             5.66 kB │ gzip:     1.79 kB
[frontend:build:proprietary] dist/assets/OCR-BRojNlgN.js                                       5.78 kB │ gzip:     2.34 kB
[frontend:build:proprietary] dist/assets/useSavedSignatures-bwNkyDPu.js                        6.46 kB │ gzip:     2.18 kB
[frontend:build:proprietary] dist/assets/Slider-ooREHxvO.js                                    6.92 kB │ gzip:     2.77 kB
[frontend:build:proprietary] dist/assets/ImageUploader-BcsVLp-9.js                             6.94 kB │ gzip:     3.03 kB
[frontend:build:proprietary] dist/assets/Pagination-De2L2xsZ.js                                7.03 kB │ gzip:     2.68 kB
[frontend:build:proprietary] dist/assets/CertSign-DPwySfcn.js                                  7.30 kB │ gzip:     2.41 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-BNua21v8.js          7.51 kB │ gzip:     3.06 kB
[frontend:build:proprietary] dist/assets/Crop-Db1iSoo0.js                                      7.79 kB │ gzip:     3.10 kB
[frontend:build:proprietary] dist/assets/createStampTool-Cum3gR28.js                           8.20 kB │ gzip:     3.67 kB
[frontend:build:proprietary] dist/assets/Redact-DeKaDM4o.js                                    8.60 kB │ gzip:     3.20 kB
[frontend:build:proprietary] dist/assets/MultiSelect-DoI6zRWA.js                               8.67 kB │ gzip:     3.35 kB
[frontend:build:proprietary] dist/assets/AddWatermark-DOWcGoN7.js                              8.89 kB │ gzip:     2.82 kB
[frontend:build:proprietary] dist/assets/Split-B6XX1xA_.js                                     8.97 kB │ gzip:     3.09 kB
[frontend:build:proprietary] dist/assets/AddStamp-DRfLkmez.js                                  9.55 kB │ gzip:     3.74 kB
[frontend:build:proprietary] dist/assets/PageLayout-DuArRgDW.js                               10.46 kB │ gzip:     3.42 kB
[frontend:build:proprietary] dist/assets/ShowJS-CZ1kseyU.js                                   11.33 kB │ gzip:     4.66 kB
[frontend:build:proprietary] dist/assets/ColorPicker-BA3uOqz2.js                              11.92 kB │ gzip:     4.47 kB
[frontend:build:proprietary] dist/assets/vendor-react-CW0cBZaz.js                             11.97 kB │ gzip:     4.28 kB
[frontend:build:proprietary] dist/assets/ToolStep-D464Ryif.js                                 12.16 kB │ gzip:     4.76 kB
[frontend:build:proprietary] dist/assets/FormFill-BKvgQsSI.js                                 12.77 kB │ gzip:     4.51 kB
[frontend:build:proprietary] dist/assets/SignatureAppearanceSettings-BRZzyQFk.js              13.49 kB │ gzip:     3.60 kB
[frontend:build:proprietary] dist/assets/OCRSettings-BysYQxn-.js                              15.93 kB │ gzip:     5.19 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-B5Elvq5f.js          18.69 kB │ gzip:     5.99 kB
[frontend:build:proprietary] dist/assets/EditTableOfContents-DM4kmemA.js                      19.42 kB │ gzip:     5.93 kB
[frontend:build:proprietary] dist/assets/ConvertSettings-Dh4AzTKt.js                          22.99 kB │ gzip:     5.67 kB
[frontend:build:proprietary] dist/assets/GetPdfInfo-d25rvjuR.js                               26.05 kB │ gzip:     8.00 kB
[frontend:build:proprietary] dist/assets/index-ChI6S0o2.js                                    27.33 kB │ gzip:     9.19 kB
[frontend:build:proprietary] dist/assets/useMetadataExtraction-CmPoMeLe.js                    31.58 kB │ gzip:    10.22 kB
[frontend:build:proprietary] dist/assets/Annotate-DJEYEJUE.js                                 34.95 kB │ gzip:     9.52 kB
[frontend:build:proprietary] dist/assets/ValidateSignature-BfGFYB8A.js                        35.64 kB │ gzip:    11.48 kB
[frontend:build:proprietary] dist/assets/pick-calendar-levels-props-EryiUE2a.js               41.93 kB │ gzip:    11.73 kB
[frontend:build:proprietary] dist/assets/FileEditor-aaTvJHkY.js                               42.38 kB │ gzip:    14.15 kB
[frontend:build:proprietary] dist/assets/SignSettings-Bc73IaV6.js                             43.20 kB │ gzip:    12.78 kB
[frontend:build:proprietary] dist/assets/Automate-BmNAC_Cd.js                                 48.09 kB │ gzip:    15.41 kB
[frontend:build:proprietary] dist/assets/SharedSign-DjePoK_M.js                               66.05 kB │ gzip:    18.23 kB
[frontend:build:proprietary] dist/assets/FileManagerView-DDZIcm0w.js                          66.57 kB │ gzip:    18.45 kB
[frontend:build:proprietary] dist/assets/Compare-ZxpZaYaQ.js                                  80.53 kB │ gzip:    26.68 kB
[frontend:build:proprietary] dist/assets/PdfTextEditor-Bee0XL9J.js                            90.67 kB │ gzip:    31.14 kB
[frontend:build:proprietary] dist/assets/PageEditor-gPj3As_J.js                              126.31 kB │ gzip:    40.80 kB
[frontend:build:proprietary] dist/assets/Viewer-udzHuUwp.js                                  152.00 kB │ gzip:    45.46 kB
[frontend:build:proprietary] dist/assets/AuditChartsSection-BrH5Cxu3.js                      375.16 kB │ gzip:   110.73 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-58zTfFwR.js                          381.75 kB │ gzip:    85.15 kB
[frontend:build:proprietary] dist/assets/index-DKExZBDM.js                                   602.78 kB │ gzip:   250.67 kB
[frontend:build:proprietary] dist/assets/pdf-engine-BPdFjzQc.js                            1,043.84 kB │ gzip:   201.35 kB
[frontend:build:proprietary] dist/assets/index-2TB6MpHU.js                                 3,400.28 kB │ gzip: 1,012.69 kB
[frontend:build:proprietary] 
[frontend:build:proprietary] (!) Some chunks are larger than 500 kB after minification. Consider:
[frontend:build:proprietary] - Using dynamic import() to code-split the application
[frontend:build:proprietary] - Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
[frontend:build:proprietary] - Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
[frontend:build:proprietary] [prerender-og] wrote 152 prerendered route pages (root-relative URLs)
[frontend:build:proprietary] dist/sw-folder-retry.js.gz                      1.27 kB
[frontend:build:proprietary] dist/images/google-drive.svg.br                 0.54 kB
[frontend:build:proprietary] dist/css/cookieconsentCustomisation.css.gz      1.92 kB
[frontend:build:proprietary] dist/images/google-drive.svg.gz                 0.59 kB
[frontend:build:proprietary] dist/sw-folder-retry.js.br                      1.03 kB
[frontend:build:proprietary] dist/og-metadata.json.gz                        4.16 kB
[frontend:build:proprietary] dist/css/cookieconsent.css.gz                   5.30 kB
[frontend:build:proprietary] dist/css/cookieconsentCustomisation.css.br      1.58 kB
[frontend:build:proprietary] dist/og-metadata.json.br                        3.50 kB
[frontend:build:proprietary] dist/css/cookieconsent.css.br                   4.72 kB
[frontend:build:proprietary] dist/js/thirdParty/cookieconsent.umd.js.gz      10.17 kB
[frontend:build:proprietary] dist/js/thirdParty/cookieconsent.umd.js.br      9.06 kB
[frontend:build:proprietary] dist/locales/az-AZ/translation.toml.gz          108.54 kB
[frontend:build:proprietary] dist/locales/ar-AR/translation.toml.gz          111.60 kB
[frontend:build:proprietary] dist/locales/az-AZ/translation.toml.br          88.26 kB
[frontend:build:proprietary] dist/locales/ca-CA/translation.toml.br          86.69 kB
[frontend:build:proprietary] dist/locales/ca-CA/translation.toml.gz          106.54 kB
[frontend:build:proprietary] dist/locales/cs-CZ/translation.toml.gz          109.12 kB
[frontend:build:proprietary] dist/locales/ar-AR/translation.toml.br          87.08 kB
[frontend:build:proprietary] dist/locales/bg-BG/translation.toml.gz          122.26 kB
[frontend:build:proprietary] dist/locales/bo-CN/translation.toml.gz          125.28 kB
[frontend:build:proprietary] dist/locales/bg-BG/translation.toml.br          93.18 kB
[frontend:build:proprietary] dist/locales/da-DK/translation.toml.gz          102.67 kB
[frontend:build:proprietary] dist/locales/de-DE/translation.toml.gz          108.88 kB
[frontend:build:proprietary] dist/locales/cs-CZ/translation.toml.br          88.46 kB
[frontend:build:proprietary] dist/locales/da-DK/translation.toml.br          84.73 kB
[frontend:build:proprietary] dist/locales/bo-CN/translation.toml.br          95.26 kB
[frontend:build:proprietary] dist/locales/en-GB/translation.toml.gz          97.97 kB
[frontend:build:proprietary] dist/locales/en-US/translation.toml.gz          98.07 kB
[frontend:build:proprietary] dist/locales/el-GR/translation.toml.gz          127.16 kB
[frontend:build:proprietary] dist/locales/en-GB/translation.toml.br          79.02 kB
[frontend:build:proprietary] dist/locales/es-ES/translation.toml.gz          105.85 kB
[frontend:build:proprietary] dist/locales/de-DE/translation.toml.br          89.12 kB
[frontend:build:proprietary] dist/locales/en-US/translation.toml.br          79.04 kB
[frontend:build:proprietary] dist/locales/eu-ES/translation.toml.gz          104.92 kB
[frontend:build:proprietary] dist/locales/fa-IR/translation.toml.gz          114.12 kB
[frontend:build:proprietary] dist/locales/el-GR/translation.toml.br          95.48 kB
[frontend:build:proprietary] dist/locales/es-ES/translation.toml.br          85.86 kB
[frontend:build:proprietary] dist/locales/fr-FR/translation.toml.gz          108.48 kB
[frontend:build:proprietary] dist/locales/eu-ES/translation.toml.br          86.19 kB
[frontend:build:proprietary] dist/locales/ga-IE/translation.toml.gz          111.32 kB
[frontend:build:proprietary] dist/locales/fa-IR/translation.toml.br          88.94 kB
[frontend:build:proprietary] dist/locales/hr-HR/translation.toml.gz          106.62 kB
[frontend:build:proprietary] dist/locales/hi-IN/translation.toml.gz          122.77 kB
[frontend:build:proprietary] dist/locales/fr-FR/translation.toml.br          87.76 kB
[frontend:build:proprietary] dist/locales/hr-HR/translation.toml.br          87.49 kB
[frontend:build:proprietary] dist/locales/ga-IE/translation.toml.br          90.34 kB
[frontend:build:proprietary] dist/locales/hu-HU/translation.toml.gz          110.97 kB
[frontend:build:proprietary] dist/locales/id-ID/translation.toml.gz          100.57 kB
[frontend:build:proprietary] dist/locales/it-IT/translation.toml.gz          103.42 kB
[frontend:build:proprietary] dist/locales/hi-IN/translation.toml.br          92.59 kB
[frontend:build:proprietary] dist/locales/ja-JP/translation.toml.gz          109.57 kB
[frontend:build:proprietary] dist/locales/id-ID/translation.toml.br          82.62 kB
[frontend:build:proprietary] dist/locales/it-IT/translation.toml.br          85.00 kB
[frontend:build:proprietary] dist/locales/hu-HU/translation.toml.br          89.80 kB
[frontend:build:proprietary] dist/locales/ko-KR/translation.toml.gz          105.17 kB
[frontend:build:proprietary] dist/locales/ml-ML/translation.toml.gz          130.07 kB
[frontend:build:proprietary] dist/locales/ja-JP/translation.toml.br          85.33 kB
[frontend:build:proprietary] dist/locales/nl-NL/translation.toml.gz          105.26 kB
[frontend:build:proprietary] dist/locales/no-NB/translation.toml.gz          102.04 kB
[frontend:build:proprietary] dist/locales/ko-KR/translation.toml.br          83.17 kB
[frontend:build:proprietary] dist/locales/nl-NL/translation.toml.br          86.49 kB
[frontend:build:proprietary] dist/locales/pl-PL/translation.toml.gz          108.79 kB
[frontend:build:proprietary] dist/locales/pt-BR/translation.toml.gz          103.11 kB
[frontend:build:proprietary] dist/locales/no-NB/translation.toml.br          84.08 kB
[frontend:build:proprietary] dist/locales/pl-PL/translation.toml.br          88.58 kB
[frontend:build:proprietary] dist/locales/pt-PT/translation.toml.gz          105.73 kB
[frontend:build:proprietary] dist/locales/ro-RO/translation.toml.gz          107.33 kB
[frontend:build:proprietary] dist/locales/ml-ML/translation.toml.br          97.38 kB
[frontend:build:proprietary] dist/locales/pt-BR/translation.toml.br          85.75 kB
[frontend:build:proprietary] dist/locales/ru-RU/translation.toml.gz          123.10 kB
[frontend:build:proprietary] dist/locales/sk-SK/translation.toml.gz          109.78 kB
[frontend:build:proprietary] dist/locales/pt-PT/translation.toml.br          85.77 kB
[frontend:build:proprietary] dist/locales/ro-RO/translation.toml.br          87.62 kB
[frontend:build:proprietary] dist/locales/sl-SI/translation.toml.gz          105.68 kB
[frontend:build:proprietary] dist/locales/sk-SK/translation.toml.br          89.05 kB
[frontend:build:proprietary] dist/locales/sr-LATN-RS/translation.toml.gz     106.33 kB
[frontend:build:proprietary] dist/locales/ru-RU/translation.toml.br          93.10 kB
[frontend:build:proprietary] dist/locales/sv-SE/translation.toml.gz          103.30 kB
[frontend:build:proprietary] dist/locales/sl-SI/translation.toml.br          86.67 kB
[frontend:build:proprietary] dist/locales/tr-TR/translation.toml.gz          107.32 kB
[frontend:build:proprietary] dist/locales/sr-LATN-RS/translation.toml.br     87.28 kB
[frontend:build:proprietary] dist/locales/th-TH/translation.toml.gz          116.68 kB
[frontend:build:proprietary] dist/locales/sv-SE/translation.toml.br          84.81 kB
[frontend:build:proprietary] dist/locales/uk-UA/translation.toml.gz          123.34 kB
[frontend:build:proprietary] dist/locales/vi-VN/translation.toml.gz          103.52 kB
[frontend:build:proprietary] dist/locales/tr-TR/translation.toml.br          87.57 kB
[frontend:build:proprietary] dist/locales/zh-BO/translation.toml.gz          107.03 kB
[frontend:build:proprietary] dist/vendor/jscanify/jscanify.js.gz             2.03 kB
[frontend:build:proprietary] dist/locales/vi-VN/translation.toml.br          83.43 kB
[frontend:build:proprietary] dist/locales/zh-CN/translation.toml.gz          102.33 kB
[frontend:build:proprietary] dist/locales/th-TH/translation.toml.br          88.32 kB
[frontend:build:proprietary] dist/vendor/jscanify/jscanify.js.br             1.75 kB
[frontend:build:proprietary] dist/locales/uk-UA/translation.toml.br          93.94 kB
[frontend:build:proprietary] dist/locales/zh-TW/translation.toml.gz          106.13 kB
[frontend:build:proprietary] dist/locales/zh-BO/translation.toml.br          83.66 kB
[frontend:build:proprietary] dist/locales/zh-CN/translation.toml.br          80.74 kB
[frontend:build:proprietary] dist/locales/zh-TW/translation.toml.br          83.07 kB
[frontend:build:proprietary] dist/vendor/jscanify/opencv.js.gz               2,874.76 kB
[frontend:build:proprietary] dist/vendor/jscanify/opencv.js.br               2,054.50 kB
[frontend:build:proprietary] ✓ built in 24.61s
[frontend:build:proprietary] 

> Task :stirling-pdf:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: /build/source/app/core/src/main/java/stirling/software/SPDF/controller/api/security/ValidateSignatureController.java uses unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :compileJava NO-SOURCE
> Task :classes UP-TO-DATE
> Task :resolveMainClassName
> Task :jar SKIPPED

> Task :stirling-pdf:copyFrontendAssets
Copying frontend build from /build/source/frontend/editor/dist to /build/source/app/core/src/main/resources/static...
Backend static resources will be preserved
Frontend assets copied successfully!

> Task :stirling-pdf:processResources
> Task :stirling-pdf:classes
> Task :stirling-pdf:jar SKIPPED
> Task :bootJar SKIPPED
> Task :assemble UP-TO-DATE
> Task :stirling-pdf:resolveMainClassName
> Task :stirling-pdf:bootJar
> Task :stirling-pdf:assemble

[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD SUCCESSFUL in 2m 3s
17 actionable tasks: 16 executed, 1 up-to-date
buildPhase completed in 2 minutes 4 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build 

> Configure project :
No custom MAVEN_PUBLIC_URL set, defaulting to Maven Central
Writing version.properties to /build/source/app/common/src/main/resources/version.properties

> Configure project :common
JPDFium native platforms: linux-x64, linux-arm64, darwin-x64, darwin-arm64, windows-x64

> Configure project :stirling-pdf
Editor frontend build enabled - JAR will include React frontend (mode=proprietary)

> Task :writeVersion UP-TO-DATE
> Task :processResources NO-SOURCE
> Task :processTestResources NO-SOURCE
> Task :proprietary:processTestResources
> Task :proprietary:processResources UP-TO-DATE
> Task :stirling-pdf:cleanFrontendAssets
> Task :common:compileJava UP-TO-DATE
> Task :common:processResources UP-TO-DATE
> Task :common:classes UP-TO-DATE
> Task :common:jar UP-TO-DATE
> Task :proprietary:compileJava UP-TO-DATE
> Task :proprietary:classes UP-TO-DATE
> Task :proprietary:jar UP-TO-DATE

> Task :stirling-pdf:npmBuild
Building editor frontend application for production (mode=proprietary, VITE_API_BASE_URL=/)
task: Task "frontend:install" is up to date
task: [frontend:prepare:icons] node editor/scripts/generate-icons.js
task: Task "frontend:prepare:env" is up to date
task: Task "frontend:prepare:og" is up to date
[frontend:prepare:icons] 🔍 Scanning codebase for LocalIcon usage...
[frontend:prepare:icons] 📋 Found 196 unique icons across codebase
[frontend:prepare:icons] ✅ Icon set already up-to-date (196 icons, 85KB)
[frontend:prepare:icons] 🎉 No regeneration needed!
task: [frontend:build:proprietary] npx vite build editor --mode proprietary
[frontend:build:proprietary] npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:build:proprietary] npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:build:proprietary] npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
[frontend:build:proprietary] vite v7.3.2 building client environment for proprietary...
[frontend:build:proprietary] transforming...

> Task :common:compileTestJava
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :common:processTestResources
> Task :common:testClasses

> Task :proprietary:compileTestJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :proprietary:testClasses
OpenJDK 64-Bit Server VM warning: Sharing is only supported for boot loader classes because bootstrap classpath has been appended
OpenJDK 64-Bit Server VM warning: Sharing is only supported for boot loader classes because bootstrap classpath has been appended
WARNING: A restricted method in java.lang.System has been called
WARNING: java.lang.System::load has been called by com.sun.jna.Native in an unnamed module (file:/build/tmp.3cD4zpgF5C/caches/modules-2/files-2.1/net.java.dev.jna/jna/5.13.0/1200e7ebeedbe0d10062093f32925a912020e747/jna-5.13.0.jar)
WARNING: Use --enable-native-access=ALL-UNNAMED to avoid a warning for callers in this module
WARNING: Restricted methods will be blocked in a future release unless native access is enabled

WARNING: A restricted method in java.lang.System has been called
WARNING: java.lang.System::load has been called by stirling.software.jpdfium.panama.NativeLoader in an unnamed module (file:/build/tmp.3cD4zpgF5C/caches/modules-2/files-2.1/com.stirling/jpdfium/1.0.4/b2eaa2fe4dc2edcb3d6ca1b6beca034558dab999/jpdfium-1.0.4.jar)
WARNING: Use --enable-native-access=ALL-UNNAMED to avoid a warning for callers in this module
WARNING: Restricted methods will be blocked in a future release unless native access is enabled


> Task :stirling-pdf:npmBuild
[frontend:build:proprietary] ✓ 3981 modules transformed.
[frontend:build:proprietary] rendering chunks...
[frontend:build:proprietary] [plugin vite:reporter] 
[frontend:build:proprietary] (!) /build/source/frontend/editor/src/core/utils/thumbnailUtils.ts is dynamically imported by /build/source/frontend/editor/src/core/contexts/file/fileActions.ts but also statically imported by /build/source/frontend/editor/src/core/components/shared/FileSelectorPicker.tsx, /build/source/frontend/editor/src/core/contexts/IndexedDBContext.tsx, /build/source/frontend/editor/src/core/contexts/file/fileActions.ts, /build/source/frontend/editor/src/core/hooks/tools/shared/useToolResources.ts, /build/source/frontend/editor/src/core/hooks/useIndexedDBThumbnail.ts, /build/source/frontend/editor/src/core/hooks/useLazyThumbnail.ts, /build/source/frontend/editor/src/core/services/zipFileService.ts, /build/source/frontend/editor/src/core/utils/signatureFlattening.ts, dynamic import will not move module into another chunk.
[frontend:build:proprietary] 
[frontend:build:proprietary] [plugin vite:reporter] 
[frontend:build:proprietary] (!) /build/source/frontend/node_modules/jszip/dist/jszip.min.js?commonjs-es-import is dynamically imported by /build/source/frontend/editor/src/core/components/pageEditor/hooks/usePageEditorExport.ts, /build/source/frontend/editor/src/core/hooks/tools/ocr/useOCROperation.ts but also statically imported by /build/source/frontend/editor/src/core/services/serverStorageBundle.ts, /build/source/frontend/editor/src/core/services/shareBundleUtils.ts, /build/source/frontend/editor/src/core/services/zipFileService.ts, /build/source/frontend/editor/src/proprietary/components/watchedFolders/WatchedFolderWorkbenchView.tsx, dynamic import will not move module into another chunk.
[frontend:build:proprietary] 
[frontend:build:proprietary] [plugin vite:reporter] 
[frontend:build:proprietary] (!) /build/source/frontend/editor/src/core/services/pendingFilePathMappings.ts is dynamically imported by /build/source/frontend/editor/src/core/contexts/file/fileActions.ts but also statically imported by /build/source/frontend/editor/src/core/contexts/FileManagerContext.tsx, /build/source/frontend/editor/src/core/services/openFilesFromDisk.ts, dynamic import will not move module into another chunk.
[frontend:build:proprietary] 
[frontend:build:proprietary] computing gzip size...
[frontend:build:proprietary] [vite-plugin-static-copy] Copied 210 items.
[frontend:build:proprietary] dist/assets/AddPasswordSettings-BAHyvnTp.js.br                    0.46 kB
[frontend:build:proprietary] dist/assets/ChangeMetadataSingleStep-y6vBqYAs.js.br               0.46 kB
[frontend:build:proprietary] dist/assets/FlattenSettings-DWJsZVxh.js.br                        0.49 kB
[frontend:build:proprietary] dist/assets/ButtonSelector-C-oVwO0F.js.br                         0.50 kB
[frontend:build:proprietary] dist/assets/ExtractImages-izgJURDD.js.br                          0.52 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplitSettings-BB9Pvcvh.js.br              0.53 kB
[frontend:build:proprietary] dist/assets/signaturePreview-B95QiOc8.js.br                       0.53 kB
[frontend:build:proprietary] dist/assets/ChangeMetadataSingleStep-y6vBqYAs.js.gz               0.53 kB
[frontend:build:proprietary] dist/assets/AddPasswordSettings-BAHyvnTp.js.gz                    0.54 kB
[frontend:build:proprietary] dist/assets/Sanitize-BvRY6Wjx.js.br                               0.54 kB
[frontend:build:proprietary] dist/assets/usePageSelectionTips-BWconWbz.js.br                   0.55 kB
[frontend:build:proprietary] dist/assets/RemoveBlanksSettings-DXS1kW8y.js.br                   0.56 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-Bc95VS3p.css.br      0.57 kB
[frontend:build:proprietary] dist/assets/ButtonSelector-C-oVwO0F.js.gz                         0.58 kB
[frontend:build:proprietary] dist/assets/AdjustPageScaleSettings-Sfss_fMC.js.br                0.58 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BkZlj5B4.js.br                0.59 kB
[frontend:build:proprietary] dist/assets/signaturePreview-B95QiOc8.js.gz                       0.60 kB
[frontend:build:proprietary] dist/assets/FlattenSettings-DWJsZVxh.js.gz                        0.61 kB
[frontend:build:proprietary] dist/assets/CropCoordinateInputs-DorMFtsv.js.br                   0.61 kB
[frontend:build:proprietary] dist/assets/use-move-CmntEdrY.js.br                               0.61 kB
[frontend:build:proprietary] dist/assets/RemoveAnnotations-D9_YCXIR.js.br                      0.62 kB
[frontend:build:proprietary] dist/assets/ExtractImages-izgJURDD.js.gz                          0.62 kB
[frontend:build:proprietary] dist/assets/Sanitize-BvRY6Wjx.js.gz                               0.63 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplitSettings-BB9Pvcvh.js.gz              0.64 kB
[frontend:build:proprietary] dist/assets/RemovePassword-DDRu-leo.js.br                         0.65 kB
[frontend:build:proprietary] dist/assets/styles-BaSic968.css.br                                0.65 kB
[frontend:build:proprietary] dist/assets/usePageSelectionTips-BWconWbz.js.gz                   0.65 kB
[frontend:build:proprietary] dist/assets/RemoveBlanksSettings-DXS1kW8y.js.gz                   0.65 kB
[frontend:build:proprietary] dist/assets/ShowJS-DZ9Eyz-s.css.br                                0.66 kB
[frontend:build:proprietary] dist/assets/AutoRename-OGE7jVx1.js.br                             0.66 kB
[frontend:build:proprietary] dist/assets/ExtractPages-CILQjW3B.js.br                           0.67 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BkZlj5B4.js.gz                0.68 kB
[frontend:build:proprietary] dist/assets/useBaseTool-BykdGST-.js.br                            0.68 kB
[frontend:build:proprietary] dist/assets/ChangePermissions-DQOCEEI8.js.br                      0.68 kB
[frontend:build:proprietary] dist/assets/AdjustPageScaleSettings-Sfss_fMC.js.gz                0.69 kB
[frontend:build:proprietary] dist/assets/use-move-CmntEdrY.js.gz                               0.70 kB
[frontend:build:proprietary] dist/assets/List-BeJ2XdrD.js.br                                   0.70 kB
[frontend:build:proprietary] dist/assets/ReplaceColorSettings-l2SYI_Pm.js.br                   0.72 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-Bc95VS3p.css.gz      0.73 kB
[frontend:build:proprietary] dist/assets/RemoveAnnotations-D9_YCXIR.js.gz                      0.73 kB
[frontend:build:proprietary] dist/assets/CropCoordinateInputs-DorMFtsv.js.gz                   0.73 kB
[frontend:build:proprietary] dist/assets/List-BeJ2XdrD.js.gz                                   0.75 kB
[frontend:build:proprietary] dist/assets/PageEditor-LTP_4RLU.css.br                            0.76 kB
[frontend:build:proprietary] dist/assets/PageLayoutSettings-IzmKAE0a.js.br                     0.77 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-CkjrW_s2.css.br       0.77 kB
[frontend:build:proprietary] dist/assets/ExtractPages-CILQjW3B.js.gz                           0.78 kB
[frontend:build:proprietary] dist/assets/RemovePassword-DDRu-leo.js.gz                         0.78 kB
[frontend:build:proprietary] dist/assets/useBaseTool-BykdGST-.js.gz                            0.78 kB
[frontend:build:proprietary] dist/assets/styles-BaSic968.css.gz                                0.80 kB
[frontend:build:proprietary] dist/assets/AutoRename-OGE7jVx1.js.gz                             0.81 kB
[frontend:build:proprietary] dist/assets/ChangePermissions-DQOCEEI8.js.gz                      0.83 kB
[frontend:build:proprietary] dist/assets/ShowJS-DZ9Eyz-s.css.gz                                0.83 kB
[frontend:build:proprietary] dist/assets/ReplaceColorSettings-l2SYI_Pm.js.gz                   0.83 kB
[frontend:build:proprietary] dist/assets/AdjustPageScale-BSokWOJe.js.br                        0.84 kB
[frontend:build:proprietary] dist/assets/RemovePages-ja7s9YJT.js.br                            0.86 kB
[frontend:build:proprietary] dist/assets/PageLayoutSettings-IzmKAE0a.js.gz                     0.90 kB
[frontend:build:proprietary] dist/assets/PageEditor-LTP_4RLU.css.gz                            0.93 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-CMCHwpY1.css.br                        0.95 kB
[frontend:build:proprietary] dist/assets/TimestampPdf-D3Q1XQ7f.js.br                           0.95 kB
[frontend:build:proprietary] dist/assets/AddPageNumbers-CLAWZSrY.js.br                         0.97 kB
[frontend:build:proprietary] dist/assets/Flatten-BSP9vsMx.js.br                                0.98 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-CkjrW_s2.css.gz       0.99 kB
[frontend:build:proprietary] dist/index.html                                                   1.00 kB │ gzip:     0.50 kB
[frontend:build:proprietary] dist/assets/WatermarkFormatting-OlurwIbl.js.br                    1.00 kB
[frontend:build:proprietary] dist/assets/AdjustPageScale-BSokWOJe.js.gz                        1.02 kB
[frontend:build:proprietary] dist/assets/RemovePages-ja7s9YJT.js.gz                            1.02 kB
[frontend:build:proprietary] dist/assets/Compress-CVbY11Zj.js.br                               1.03 kB
[frontend:build:proprietary] dist/assets/RemoveBlanks-ro07PGYZ.js.br                           1.04 kB
[frontend:build:proprietary] dist/assets/Convert-eFGrW0sx.js.br                                1.04 kB
[frontend:build:proprietary] dist/assets/AddAttachments-Cy7gEPcl.js.br                         1.05 kB
[frontend:build:proprietary] dist/assets/TimestampPdf-D3Q1XQ7f.js.gz                           1.10 kB
[frontend:build:proprietary] dist/assets/FormFill-ChcRngcu.css.br                              1.11 kB
[frontend:build:proprietary] dist/assets/AddPageNumbers-CLAWZSrY.js.gz                         1.11 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BzL6Gb5Z.css.br               1.13 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-CMCHwpY1.css.gz                        1.13 kB
[frontend:build:proprietary] dist/assets/WordsToRedactInput-Gw8z6rOG.js.br                     1.13 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplit-z1kpr8DD.js.br                      1.13 kB
[frontend:build:proprietary] dist/assets/ReplaceColor-B5-2NB9e.js.br                           1.15 kB
[frontend:build:proprietary] dist/assets/AddAttachmentsSettings-DJY3Z0Y3.js.br                 1.16 kB
[frontend:build:proprietary] dist/assets/BookletImpositionSettings-CdorFA6-.js.br              1.17 kB
[frontend:build:proprietary] dist/assets/PageEditorControls-Dzuvwjsa.js.br                     1.17 kB
[frontend:build:proprietary] dist/assets/OverlayPdfs-Dln0SaQn.js.br                            1.17 kB
[frontend:build:proprietary] dist/assets/AddPassword-Biu-I2c7.js.br                            1.18 kB
[frontend:build:proprietary] dist/assets/Convert-eFGrW0sx.js.gz                                1.19 kB
[frontend:build:proprietary] dist/assets/Flatten-BSP9vsMx.js.gz                                1.20 kB
[frontend:build:proprietary] dist/assets/AddAttachments-Cy7gEPcl.js.gz                         1.21 kB
[frontend:build:proprietary] dist/assets/WatermarkFormatting-OlurwIbl.js.gz                    1.22 kB
[frontend:build:proprietary] dist/assets/Rotate-DKGIXZ54.js.br                                 1.23 kB
[frontend:build:proprietary] dist/assets/Viewer-DZevCBcV.css.br                                1.23 kB
[frontend:build:proprietary] dist/assets/Compress-CVbY11Zj.js.gz                               1.23 kB
[frontend:build:proprietary] dist/assets/OverlayPdfsSettings-Dxvm6gRu.js.br                    1.25 kB
[frontend:build:proprietary] dist/assets/BookletImposition-D4WLmOCq.js.br                      1.26 kB
[frontend:build:proprietary] dist/assets/RemoveBlanks-ro07PGYZ.js.gz                           1.27 kB
[frontend:build:proprietary] dist/assets/PriceDisplay-BBvVjBNh.js.br                           1.30 kB
[frontend:build:proprietary] dist/assets/PageEditorControls-Dzuvwjsa.js.gz                     1.31 kB
[frontend:build:proprietary] dist/assets/WordsToRedactInput-Gw8z6rOG.js.gz                     1.31 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BzL6Gb5Z.css.gz               1.34 kB
[frontend:build:proprietary] dist/assets/ChangeMetadata-PBQnxyeA.js.br                         1.34 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplit-z1kpr8DD.js.gz                      1.34 kB
[frontend:build:proprietary] dist/assets/FormFill-ChcRngcu.css.gz                              1.35 kB
[frontend:build:proprietary] dist/assets/BookletImpositionSettings-CdorFA6-.js.gz              1.38 kB
[frontend:build:proprietary] dist/assets/AddAttachmentsSettings-DJY3Z0Y3.js.gz                 1.38 kB
[frontend:build:proprietary] dist/assets/ReplaceColor-B5-2NB9e.js.gz                           1.38 kB
[frontend:build:proprietary] dist/assets/OverlayPdfs-Dln0SaQn.js.gz                            1.39 kB
[frontend:build:proprietary] dist/assets/OverlayPdfsSettings-Dxvm6gRu.js.gz                    1.40 kB
[frontend:build:proprietary] dist/assets/AddPassword-Biu-I2c7.js.gz                            1.43 kB
[frontend:build:proprietary] dist/assets/Rotate-DKGIXZ54.js.gz                                 1.44 kB
[frontend:build:proprietary] dist/assets/PriceDisplay-BBvVjBNh.js.gz                           1.48 kB
[frontend:build:proprietary] dist/assets/Viewer-DZevCBcV.css.gz                                1.48 kB
[frontend:build:proprietary] dist/assets/BookletImposition-D4WLmOCq.js.gz                      1.49 kB
[frontend:build:proprietary] dist/assets/Table-D7wqMFdx.js.br                                  1.49 kB
[frontend:build:proprietary] dist/assets/CompressSettings-CK2R1jsF.js.br                       1.52 kB
[frontend:build:proprietary] dist/assets/SplitSettings-taX5Or4Z.js.br                          1.53 kB
[frontend:build:proprietary] dist/assets/AdjustContrast-CaNaUSa_.js.br                         1.59 kB
[frontend:build:proprietary] dist/assets/ChangeMetadata-PBQnxyeA.js.gz                         1.62 kB
[frontend:build:proprietary] dist/assets/Accordion-BATVUpqm.js.br                              1.64 kB
[frontend:build:proprietary] dist/assets/ColorInput-Bo2ORoBJ.js.br                             1.67 kB
[frontend:build:proprietary] dist/assets/Table-D7wqMFdx.js.gz                                  1.67 kB
[frontend:build:proprietary] dist/assets/useThumbnailGeneration-CFR8YptL.js.br                 1.77 kB
[frontend:build:proprietary] dist/assets/CompressSettings-CK2R1jsF.js.gz                       1.78 kB
[frontend:build:proprietary] dist/assets/SplitSettings-taX5Or4Z.js.gz                          1.79 kB
[frontend:build:proprietary] dist/assets/Accordion-BATVUpqm.js.gz                              1.82 kB
[frontend:build:proprietary] dist/assets/AdjustContrast-CaNaUSa_.js.gz                         1.82 kB
[frontend:build:proprietary] dist/assets/ColorInput-Bo2ORoBJ.js.gz                             1.84 kB
[frontend:build:proprietary] dist/assets/ReorganizePages-D6-uCVgK.js.br                        1.84 kB
[frontend:build:proprietary] dist/assets/Merge-CGQQpQJl.js.br                                  1.90 kB
[frontend:build:proprietary] dist/assets/compareWorker-9BT5gm9c.js.br                          1.91 kB
[frontend:build:proprietary] dist/assets/useSavedSignatures-bwNkyDPu.js.br                     1.96 kB
[frontend:build:proprietary] dist/assets/useThumbnailGeneration-CFR8YptL.js.gz                 1.97 kB
[frontend:build:proprietary] dist/assets/OCR-BRojNlgN.js.br                                    1.98 kB
[frontend:build:proprietary] dist/assets/createToolFlow-C-Iz9YaX.js.br                         2.00 kB
[frontend:build:proprietary] dist/assets/CertSign-DPwySfcn.js.br                               2.01 kB
[frontend:build:proprietary] dist/assets/compareWorker-9BT5gm9c.js.gz                          2.04 kB
[frontend:build:proprietary] dist/assets/ReorganizePages-D6-uCVgK.js.gz                        2.14 kB
[frontend:build:proprietary] dist/assets/Merge-CGQQpQJl.js.gz                                  2.16 kB
[frontend:build:proprietary] dist/assets/useSavedSignatures-bwNkyDPu.js.gz                     2.18 kB
[frontend:build:proprietary] dist/assets/createToolFlow-C-Iz9YaX.js.gz                         2.25 kB
[frontend:build:proprietary] dist/assets/FileEditor-BXZhHh82.css.br                            2.27 kB
[frontend:build:proprietary] dist/assets/AddWatermark-DOWcGoN7.js.br                           2.34 kB
[frontend:build:proprietary] dist/assets/OCR-BRojNlgN.js.gz                                    2.34 kB
[frontend:build:proprietary] dist/assets/Pagination-De2L2xsZ.js.br                             2.40 kB
[frontend:build:proprietary] dist/assets/CertSign-DPwySfcn.js.gz                               2.41 kB
[frontend:build:proprietary] dist/assets/Slider-ooREHxvO.js.br                                 2.49 kB
[frontend:build:proprietary] dist/assets/authentik-Dwk9ywUh.svg.br                             2.56 kB
[frontend:build:proprietary] dist/assets/Split-B6XX1xA_.js.br                                  2.58 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-BNua21v8.js.br       2.63 kB
[frontend:build:proprietary] dist/assets/FileEditor-BXZhHh82.css.gz                            2.65 kB
[frontend:build:proprietary] dist/assets/Pagination-De2L2xsZ.js.gz                             2.68 kB
[frontend:build:proprietary] dist/assets/ImageUploader-BcsVLp-9.js.br                          2.69 kB
[frontend:build:proprietary] dist/assets/Redact-DeKaDM4o.js.br                                 2.72 kB
[frontend:build:proprietary] dist/assets/Crop-Db1iSoo0.js.br                                   2.72 kB
[frontend:build:proprietary] dist/assets/Slider-ooREHxvO.js.gz                                 2.77 kB
[frontend:build:proprietary] dist/assets/AddWatermark-DOWcGoN7.js.gz                           2.81 kB
[frontend:build:proprietary] dist/assets/LoginLightModeHeader-BHWFo69e.svg.br                  2.83 kB
[frontend:build:proprietary] dist/assets/keycloak-DM6ZSSwi.svg.br                              2.87 kB
[frontend:build:proprietary] dist/assets/Compare-CgSSIvn3.css.br                               2.94 kB
[frontend:build:proprietary] dist/assets/PageLayout-DuArRgDW.js.br                             2.94 kB
[frontend:build:proprietary] dist/assets/ImageUploader-BcsVLp-9.js.gz                          3.03 kB
[frontend:build:proprietary] dist/assets/MultiSelect-DoI6zRWA.js.br                            3.03 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-BNua21v8.js.gz       3.06 kB
[frontend:build:proprietary] dist/assets/Split-B6XX1xA_.js.gz                                  3.09 kB
[frontend:build:proprietary] dist/assets/authentik-Dwk9ywUh.svg.gz                             3.09 kB
[frontend:build:proprietary] dist/assets/Crop-Db1iSoo0.js.gz                                   3.10 kB
[frontend:build:proprietary] dist/assets/Redact-DeKaDM4o.js.gz                                 3.20 kB
[frontend:build:proprietary] dist/assets/SignatureAppearanceSettings-BRZzyQFk.js.br            3.21 kB
[frontend:build:proprietary] dist/assets/keycloak-DM6ZSSwi.svg.gz                              3.22 kB
[frontend:build:proprietary] dist/assets/createStampTool-Cum3gR28.js.br                        3.27 kB
[frontend:build:proprietary] dist/assets/LoginLightModeHeader-BHWFo69e.svg.gz                  3.33 kB
[frontend:build:proprietary] dist/assets/AddStamp-DRfLkmez.js.br                               3.35 kB
[frontend:build:proprietary] dist/assets/MultiSelect-DoI6zRWA.js.gz                            3.35 kB
[frontend:build:proprietary] dist/assets/Compare-CgSSIvn3.css.gz                               3.37 kB
[frontend:build:proprietary] dist/assets/PageLayout-DuArRgDW.js.gz                             3.41 kB
[frontend:build:proprietary] dist/assets/SignatureAppearanceSettings-BRZzyQFk.js.gz            3.60 kB
[frontend:build:proprietary] dist/assets/createStampTool-Cum3gR28.js.gz                        3.67 kB
[frontend:build:proprietary] dist/assets/AddStamp-DRfLkmez.js.gz                               3.74 kB
[frontend:build:proprietary] dist/assets/vendor-react-CW0cBZaz.js.br                           3.82 kB
[frontend:build:proprietary] dist/assets/FileManagerView-Cr6XM_Pe.css.br                       3.82 kB
[frontend:build:proprietary] dist/assets/FormFill-BKvgQsSI.js.br                               4.02 kB
[frontend:build:proprietary] dist/assets/cloudron-CE2lB6-G.svg.br                              4.03 kB
[frontend:build:proprietary] dist/assets/ColorPicker-BA3uOqz2.js.br                            4.07 kB
[frontend:build:proprietary] dist/assets/ShowJS-CZ1kseyU.js.br                                 4.19 kB
[frontend:build:proprietary] dist/assets/oidc-CQnNXu0z.svg.br                                  4.24 kB
[frontend:build:proprietary] dist/assets/ToolStep-D464Ryif.js.br                               4.25 kB
[frontend:build:proprietary] dist/assets/vendor-react-CW0cBZaz.js.gz                           4.28 kB
[frontend:build:proprietary] dist/assets/FileManagerView-Cr6XM_Pe.css.gz                       4.41 kB
[frontend:build:proprietary] dist/assets/OCRSettings-BysYQxn-.js.br                            4.41 kB
[frontend:build:proprietary] dist/assets/ColorPicker-BA3uOqz2.js.gz                            4.47 kB
[frontend:build:proprietary] dist/assets/FormFill-BKvgQsSI.js.gz                               4.51 kB
[frontend:build:proprietary] dist/assets/ShowJS-CZ1kseyU.js.gz                                 4.66 kB
[frontend:build:proprietary] dist/assets/ToolStep-D464Ryif.js.gz                               4.76 kB
[frontend:build:proprietary] dist/assets/cloudron-CE2lB6-G.svg.gz                              4.78 kB
[frontend:build:proprietary] dist/assets/ConvertSettings-Dh4AzTKt.js.br                        4.99 kB
[frontend:build:proprietary] dist/assets/compareWorker-9BT5gm9c.js                             5.14 kB
[frontend:build:proprietary] dist/assets/OCRSettings-BysYQxn-.js.gz                            5.16 kB
[frontend:build:proprietary] dist/assets/oidc-CQnNXu0z.svg.gz                                  5.21 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-B5Elvq5f.js.br        5.23 kB
[frontend:build:proprietary] dist/assets/EditTableOfContents-DM4kmemA.js.br                    5.24 kB
[frontend:build:proprietary] dist/assets/LoginBackgroundPanel-DkWRvf5z.png                     5.43 kB
[frontend:build:proprietary] dist/assets/ConvertSettings-Dh4AzTKt.js.gz                        5.66 kB
[frontend:build:proprietary] dist/assets/EditTableOfContents-DM4kmemA.js.gz                    5.92 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-B5Elvq5f.js.gz        5.99 kB
[frontend:build:proprietary] dist/assets/authentik-Dwk9ywUh.svg                                7.02 kB │ gzip:     3.09 kB
[frontend:build:proprietary] dist/assets/GetPdfInfo-d25rvjuR.js.br                             7.12 kB
[frontend:build:proprietary] dist/assets/keycloak-DM6ZSSwi.svg                                 7.58 kB │ gzip:     3.22 kB
[frontend:build:proprietary] dist/assets/GetPdfInfo-d25rvjuR.js.gz                             7.98 kB
[frontend:build:proprietary] dist/assets/LoginLightModeHeader-BHWFo69e.svg                     7.99 kB │ gzip:     3.33 kB
[frontend:build:proprietary] dist/assets/index-ChI6S0o2.js.br                                  8.17 kB
[frontend:build:proprietary] dist/assets/Annotate-DJEYEJUE.js.br                               8.43 kB
[frontend:build:proprietary] dist/assets/index-ChI6S0o2.js.gz                                  9.19 kB
[frontend:build:proprietary] dist/assets/useMetadataExtraction-CmPoMeLe.js.br                  9.22 kB
[frontend:build:proprietary] dist/assets/Annotate-DJEYEJUE.js.gz                               9.50 kB
[frontend:build:proprietary] dist/assets/cloudron-CE2lB6-G.svg                                 9.74 kB │ gzip:     4.78 kB
[frontend:build:proprietary] dist/assets/useMetadataExtraction-CmPoMeLe.js.gz                 10.21 kB
[frontend:build:proprietary] dist/assets/ValidateSignature-BfGFYB8A.js.br                     10.28 kB
[frontend:build:proprietary] dist/assets/pick-calendar-levels-props-EryiUE2a.js.br            10.36 kB
[frontend:build:proprietary] dist/assets/SignSettings-Bc73IaV6.js.br                          11.46 kB
[frontend:build:proprietary] dist/assets/ValidateSignature-BfGFYB8A.js.gz                     11.46 kB
[frontend:build:proprietary] dist/assets/oidc-CQnNXu0z.svg                                    11.59 kB │ gzip:     5.21 kB
[frontend:build:proprietary] dist/assets/pick-calendar-levels-props-EryiUE2a.js.gz            11.72 kB
[frontend:build:proprietary] dist/assets/SignSettings-Bc73IaV6.js.gz                          12.75 kB
[frontend:build:proprietary] dist/assets/FileEditor-aaTvJHkY.js.br                            12.77 kB
[frontend:build:proprietary] dist/assets/Automate-BmNAC_Cd.js.br                              13.60 kB
[frontend:build:proprietary] dist/assets/FileEditor-aaTvJHkY.js.gz                            14.14 kB
[frontend:build:proprietary] dist/assets/Automate-BmNAC_Cd.js.gz                              15.39 kB
[frontend:build:proprietary] dist/assets/SharedSign-DjePoK_M.js.br                            15.92 kB
[frontend:build:proprietary] dist/assets/FileManagerView-DDZIcm0w.js.br                       16.21 kB
[frontend:build:proprietary] dist/assets/SharedSign-DjePoK_M.js.gz                            18.17 kB
[frontend:build:proprietary] dist/assets/FileManagerView-DDZIcm0w.js.gz                       18.40 kB
[frontend:build:proprietary] dist/assets/Compare-ZxpZaYaQ.js.br                               23.54 kB
[frontend:build:proprietary] dist/assets/Compare-ZxpZaYaQ.js.gz                               26.67 kB
[frontend:build:proprietary] dist/assets/PdfTextEditor-Bee0XL9J.js.br                         27.13 kB
[frontend:build:proprietary] dist/assets/PdfTextEditor-Bee0XL9J.js.gz                         31.08 kB
[frontend:build:proprietary] dist/assets/PageEditor-gPj3As_J.js.br                            35.99 kB
[frontend:build:proprietary] dist/assets/Viewer-udzHuUwp.js.br                                38.67 kB
[frontend:build:proprietary] dist/assets/PageEditor-gPj3As_J.js.gz                            40.72 kB
[frontend:build:proprietary] dist/assets/Viewer-udzHuUwp.js.gz                                45.37 kB
[frontend:build:proprietary] dist/assets/index-BIRenwS1.css.br                                51.53 kB
[frontend:build:proprietary] dist/assets/index-BIRenwS1.css.gz                                62.13 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-58zTfFwR.js.br                        68.81 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-58zTfFwR.js.gz                        84.90 kB
[frontend:build:proprietary] dist/assets/AuditChartsSection-BrH5Cxu3.js.br                    93.34 kB
[frontend:build:proprietary] dist/assets/AuditChartsSection-BrH5Cxu3.js.gz                   110.50 kB
[frontend:build:proprietary] dist/assets/pixelCompareWorker-CLSuGMj2.js.br                   119.93 kB
[frontend:build:proprietary] dist/assets/pixelCompareWorker-CLSuGMj2.js.gz                   142.39 kB
[frontend:build:proprietary] dist/assets/pdf-engine-BPdFjzQc.js.br                           151.70 kB
[frontend:build:proprietary] dist/assets/pdf-engine-BPdFjzQc.js.gz                           199.94 kB
[frontend:build:proprietary] dist/assets/index-DKExZBDM.js.br                                222.03 kB
[frontend:build:proprietary] dist/assets/SecurePDF-2883oxel.png                              234.49 kB
[frontend:build:proprietary] dist/assets/index-DKExZBDM.js.gz                                250.47 kB
[frontend:build:proprietary] dist/assets/pdf.worker.min-DiYokoyG.mjs.br                      315.82 kB
[frontend:build:proprietary] dist/assets/pdf.worker.min-DiYokoyG.mjs.gz                      382.58 kB
[frontend:build:proprietary] dist/assets/pixelCompareWorker-CLSuGMj2.js                      469.75 kB
[frontend:build:proprietary] dist/assets/AddToPDF-BPHLX1DK.png                               734.20 kB
[frontend:build:proprietary] dist/assets/index-2TB6MpHU.js.br                                821.46 kB
[frontend:build:proprietary] dist/assets/index-2TB6MpHU.js.gz                              1,009.88 kB
[frontend:build:proprietary] dist/assets/pdf.worker.min-DiYokoyG.mjs                       1,292.87 kB
[frontend:build:proprietary] dist/assets/pdfium-RAgkpwfK.wasm                              4,633.79 kB │ gzip: 2,138.03 kB
[frontend:build:proprietary] dist/assets/HoverActionMenu-C_b7tJea.css                          0.38 kB │ gzip:     0.27 kB
[frontend:build:proprietary] dist/assets/ObscuredOverlay-qW5WBsHl.css                          0.61 kB │ gzip:     0.33 kB
[frontend:build:proprietary] dist/assets/OverlayPdfsSettings-CHa0npci.css                      0.67 kB │ gzip:     0.36 kB
[frontend:build:proprietary] dist/assets/ShowJS-DZ9Eyz-s.css                                   1.85 kB │ gzip:     0.83 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-Bc95VS3p.css         2.11 kB │ gzip:     0.73 kB
[frontend:build:proprietary] dist/assets/PageEditor-LTP_4RLU.css                               2.32 kB │ gzip:     0.93 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-CkjrW_s2.css          2.50 kB │ gzip:     0.99 kB
[frontend:build:proprietary] dist/assets/styles-BaSic968.css                                   2.52 kB │ gzip:     0.80 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-CMCHwpY1.css                           4.75 kB │ gzip:     1.13 kB
[frontend:build:proprietary] dist/assets/FormFill-ChcRngcu.css                                 5.05 kB │ gzip:     1.35 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BzL6Gb5Z.css                  5.15 kB │ gzip:     1.34 kB
[frontend:build:proprietary] dist/assets/Viewer-DZevCBcV.css                                   6.87 kB │ gzip:     1.49 kB
[frontend:build:proprietary] dist/assets/FileEditor-BXZhHh82.css                              10.33 kB │ gzip:     2.66 kB
[frontend:build:proprietary] dist/assets/Compare-CgSSIvn3.css                                 16.82 kB │ gzip:     3.37 kB
[frontend:build:proprietary] dist/assets/FileManagerView-Cr6XM_Pe.css                         23.74 kB │ gzip:     4.45 kB
[frontend:build:proprietary] dist/assets/index-BIRenwS1.css                                  390.07 kB │ gzip:    62.87 kB
[frontend:build:proprietary] dist/assets/Sort-BAyH98zn.js                                      0.13 kB │ gzip:     0.14 kB
[frontend:build:proprietary] dist/assets/Warning-37v_UMHJ.js                                   0.14 kB │ gzip:     0.14 kB
[frontend:build:proprietary] dist/assets/TextFields-krUNpcSl.js                                0.14 kB │ gzip:     0.15 kB
[frontend:build:proprietary] dist/assets/ViewList-ebgBovHE.js                                  0.17 kB │ gzip:     0.16 kB
[frontend:build:proprietary] dist/assets/Error-DR5sMY9s.js                                     0.19 kB │ gzip:     0.17 kB
[frontend:build:proprietary] dist/assets/Save-B8MziS5M.js                                      0.22 kB │ gzip:     0.19 kB
[frontend:build:proprietary] dist/assets/Undo-DeEGJyIP.js                                      0.24 kB │ gzip:     0.21 kB
[frontend:build:proprietary] dist/assets/fileStubHelpers-CnAaZ99N.js                           0.27 kB │ gzip:     0.23 kB
[frontend:build:proprietary] dist/assets/Refresh-DYEJB5fo.js                                   0.29 kB │ gzip:     0.24 kB
[frontend:build:proprietary] dist/assets/DownloadRounded-BQX4aOeo.js                           0.31 kB │ gzip:     0.23 kB
[frontend:build:proprietary] dist/assets/textUtils-B7NfPJfH.js                                 0.33 kB │ gzip:     0.22 kB
[frontend:build:proprietary] dist/assets/useWorkbenchBarButtons-DfjDJbDH.js                    0.33 kB │ gzip:     0.25 kB
[frontend:build:proprietary] dist/assets/FileUploadButton-4Wm2wgms.js                          0.40 kB │ gzip:     0.29 kB
[frontend:build:proprietary] dist/assets/useViewScopedFiles-r_mLNy5_.js                        0.42 kB │ gzip:     0.29 kB
[frontend:build:proprietary] dist/assets/ChangePermissionsSettings-lIRbRiFt.js                 0.44 kB │ gzip:     0.32 kB
[frontend:build:proprietary] dist/assets/useWheelZoom-W1oI9Gj2.js                              0.46 kB │ gzip:     0.35 kB
[frontend:build:proprietary] dist/assets/CropAutomationSettings-CJPnVH-D.js                    0.50 kB │ gzip:     0.35 kB
[frontend:build:proprietary] dist/assets/AdjustContrastSingleStepSettings-yTqIEyKd.js          0.51 kB │ gzip:     0.30 kB
[frontend:build:proprietary] dist/assets/RemovePasswordSettings-8p0RdR59.js                    0.52 kB │ gzip:     0.33 kB
[frontend:build:proprietary] dist/assets/SliderWithInput-DozGmEc0.js                           0.54 kB │ gzip:     0.34 kB
[frontend:build:proprietary] dist/assets/NumberInputWithUnit-CCLxJ79p.js                       0.55 kB │ gzip:     0.38 kB
[frontend:build:proprietary] dist/assets/useAccordionSteps-C06hmPyE.js                         0.55 kB │ gzip:     0.36 kB
[frontend:build:proprietary] dist/assets/ExtractImagesSettings-CyGkr3UN.js                     0.57 kB │ gzip:     0.40 kB
[frontend:build:proprietary] dist/assets/RotateAutomationSettings-DuLUgrOf.js                  0.59 kB │ gzip:     0.38 kB
[frontend:build:proprietary] dist/assets/Draw-BikzXnFS.js                                      0.62 kB │ gzip:     0.40 kB
[frontend:build:proprietary] dist/assets/Code-D3LGOIMl.js                                      0.63 kB │ gzip:     0.40 kB
[frontend:build:proprietary] dist/assets/ExtractPagesSettings-C73R5SSM.js                      0.63 kB │ gzip:     0.42 kB
[frontend:build:proprietary] dist/assets/AddStampAutomationSettings-BOpmeRoe.js                0.67 kB │ gzip:     0.39 kB
[frontend:build:proprietary] dist/assets/MergeSettings-BCKr9u5g.js                             0.70 kB │ gzip:     0.37 kB
[frontend:build:proprietary] dist/assets/CertSignAutomationSettings-DQOl_HVr.js                0.70 kB │ gzip:     0.33 kB
[frontend:build:proprietary] dist/assets/ObscuredOverlay-BEXpgTlf.js                           0.71 kB │ gzip:     0.36 kB
[frontend:build:proprietary] dist/assets/AddText-CJw3r69t.js                                   0.79 kB │ gzip:     0.44 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAutomationSettings-DY4JAgaD.js          0.79 kB │ gzip:     0.41 kB
[frontend:build:proprietary] dist/assets/AddImage-Tb646Kqh.js                                  0.79 kB │ gzip:     0.44 kB
[frontend:build:proprietary] dist/assets/RemovePagesSettings-Qj4FPdcQ.js                       0.80 kB │ gzip:     0.49 kB
[frontend:build:proprietary] dist/assets/Skeleton-eLDy4WPp.js                                  0.80 kB │ gzip:     0.48 kB
[frontend:build:proprietary] dist/assets/RotateRight-CbQS60gl.js                               0.81 kB │ gzip:     0.48 kB
[frontend:build:proprietary] dist/assets/Sign-BRvodSH8.js                                      0.83 kB │ gzip:     0.47 kB
[frontend:build:proprietary] dist/assets/SplitAutomationSettings-DWQNvDPV.js                   0.83 kB │ gzip:     0.49 kB
[frontend:build:proprietary] dist/assets/Repair-aoaj7OXj.js                                    0.88 kB │ gzip:     0.51 kB
[frontend:build:proprietary] dist/assets/SingleLargePage-D94QSssl.js                           0.92 kB │ gzip:     0.54 kB
[frontend:build:proprietary] dist/assets/UnlockPdfForms-CA8BmBdu.js                            0.92 kB │ gzip:     0.53 kB
[frontend:build:proprietary] dist/assets/RemoveCertificateSign-Bg1SSUKg.js                     0.92 kB │ gzip:     0.53 kB
[frontend:build:proprietary] dist/assets/SanitizeSettings-3lbHI0SD.js                          0.94 kB │ gzip:     0.51 kB
[frontend:build:proprietary] dist/assets/RedactSingleStepSettings-iiLiurgN.js                  0.96 kB │ gzip:     0.51 kB
[frontend:build:proprietary] dist/assets/RemoveImage-8K3P726t.js                               0.97 kB │ gzip:     0.55 kB
[frontend:build:proprietary] dist/assets/HoverActionMenu-CINW9fxu.js                           1.00 kB │ gzip:     0.57 kB
[frontend:build:proprietary] dist/assets/AdjustContrastColorSettings-BYt-VepI.js               1.00 kB │ gzip:     0.37 kB
[frontend:build:proprietary] dist/assets/AddWatermarkSingleStepSettings-DX5Lx78V.js            1.01 kB │ gzip:     0.48 kB
[frontend:build:proprietary] dist/assets/signaturePreview-B95QiOc8.js                          1.05 kB │ gzip:     0.60 kB
[frontend:build:proprietary] dist/assets/FlattenSettings-DWJsZVxh.js                           1.11 kB │ gzip:     0.61 kB
[frontend:build:proprietary] dist/assets/ButtonSelector-C-oVwO0F.js                            1.12 kB │ gzip:     0.58 kB
[frontend:build:proprietary] dist/assets/ExtractImages-izgJURDD.js                             1.21 kB │ gzip:     0.62 kB
[frontend:build:proprietary] dist/assets/Sanitize-BvRY6Wjx.js                                  1.21 kB │ gzip:     0.63 kB
[frontend:build:proprietary] dist/assets/AddPasswordSettings-BAHyvnTp.js                       1.26 kB │ gzip:     0.54 kB
[frontend:build:proprietary] dist/assets/RemoveBlanksSettings-DXS1kW8y.js                      1.35 kB │ gzip:     0.65 kB
[frontend:build:proprietary] dist/assets/PageSelectionSyntaxHint-BkZlj5B4.js                   1.37 kB │ gzip:     0.68 kB
[frontend:build:proprietary] dist/assets/ChangeMetadataSingleStep-y6vBqYAs.js                  1.41 kB │ gzip:     0.53 kB
[frontend:build:proprietary] dist/assets/AdjustPageScaleSettings-Sfss_fMC.js                   1.45 kB │ gzip:     0.69 kB
[frontend:build:proprietary] dist/assets/RemoveAnnotations-D9_YCXIR.js                         1.46 kB │ gzip:     0.73 kB
[frontend:build:proprietary] dist/assets/useBaseTool-BykdGST-.js                               1.47 kB │ gzip:     0.78 kB
[frontend:build:proprietary] dist/assets/usePageSelectionTips-BWconWbz.js                      1.50 kB │ gzip:     0.65 kB
[frontend:build:proprietary] dist/assets/ExtractPages-CILQjW3B.js                              1.53 kB │ gzip:     0.78 kB
[frontend:build:proprietary] dist/assets/List-BeJ2XdrD.js                                      1.54 kB │ gzip:     0.75 kB
[frontend:build:proprietary] dist/assets/RemovePassword-DDRu-leo.js                            1.58 kB │ gzip:     0.78 kB
[frontend:build:proprietary] dist/assets/use-move-CmntEdrY.js                                  1.64 kB │ gzip:     0.70 kB
[frontend:build:proprietary] dist/assets/AutoRename-OGE7jVx1.js                                1.67 kB │ gzip:     0.81 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplitSettings-BB9Pvcvh.js                 1.71 kB │ gzip:     0.64 kB
[frontend:build:proprietary] dist/assets/ChangePermissions-DQOCEEI8.js                         1.74 kB │ gzip:     0.83 kB
[frontend:build:proprietary] dist/assets/CropCoordinateInputs-DorMFtsv.js                      1.91 kB │ gzip:     0.73 kB
[frontend:build:proprietary] dist/assets/PageLayoutSettings-IzmKAE0a.js                        2.03 kB │ gzip:     0.90 kB
[frontend:build:proprietary] dist/assets/TimestampPdf-D3Q1XQ7f.js                              2.23 kB │ gzip:     1.10 kB
[frontend:build:proprietary] dist/assets/AddPageNumbers-CLAWZSrY.js                            2.27 kB │ gzip:     1.11 kB
[frontend:build:proprietary] dist/assets/ReplaceColorSettings-l2SYI_Pm.js                      2.33 kB │ gzip:     0.83 kB
[frontend:build:proprietary] dist/assets/AdjustPageScale-BSokWOJe.js                           2.35 kB │ gzip:     1.02 kB
[frontend:build:proprietary] dist/assets/Convert-eFGrW0sx.js                                   2.36 kB │ gzip:     1.19 kB
[frontend:build:proprietary] dist/assets/AddAttachments-Cy7gEPcl.js                            2.45 kB │ gzip:     1.21 kB
[frontend:build:proprietary] dist/assets/RemovePages-ja7s9YJT.js                               2.45 kB │ gzip:     1.02 kB
[frontend:build:proprietary] dist/assets/Flatten-BSP9vsMx.js                                   2.72 kB │ gzip:     1.20 kB
[frontend:build:proprietary] dist/assets/Compress-CVbY11Zj.js                                  2.76 kB │ gzip:     1.23 kB
[frontend:build:proprietary] dist/assets/WordsToRedactInput-Gw8z6rOG.js                        3.03 kB │ gzip:     1.31 kB
[frontend:build:proprietary] dist/assets/AddAttachmentsSettings-DJY3Z0Y3.js                    3.09 kB │ gzip:     1.38 kB
[frontend:build:proprietary] dist/assets/RemoveBlanks-ro07PGYZ.js                              3.10 kB │ gzip:     1.27 kB
[frontend:build:proprietary] dist/assets/ScannerImageSplit-z1kpr8DD.js                         3.14 kB │ gzip:     1.34 kB
[frontend:build:proprietary] dist/assets/Rotate-DKGIXZ54.js                                    3.29 kB │ gzip:     1.44 kB
[frontend:build:proprietary] dist/assets/AddPassword-Biu-I2c7.js                               3.29 kB │ gzip:     1.43 kB
[frontend:build:proprietary] dist/assets/WatermarkFormatting-OlurwIbl.js                       3.30 kB │ gzip:     1.22 kB
[frontend:build:proprietary] dist/assets/OverlayPdfs-Dln0SaQn.js                               3.45 kB │ gzip:     1.39 kB
[frontend:build:proprietary] dist/assets/ReplaceColor-B5-2NB9e.js                              3.47 kB │ gzip:     1.38 kB
[frontend:build:proprietary] dist/assets/PriceDisplay-BBvVjBNh.js                              3.52 kB │ gzip:     1.48 kB
[frontend:build:proprietary] dist/assets/PageEditorControls-Dzuvwjsa.js                        3.55 kB │ gzip:     1.31 kB
[frontend:build:proprietary] dist/assets/OverlayPdfsSettings-Dxvm6gRu.js                       3.77 kB │ gzip:     1.40 kB
[frontend:build:proprietary] dist/assets/BookletImposition-D4WLmOCq.js                         3.93 kB │ gzip:     1.49 kB
[frontend:build:proprietary] dist/assets/ColorInput-Bo2ORoBJ.js                                3.98 kB │ gzip:     1.84 kB
[frontend:build:proprietary] dist/assets/AdjustContrast-CaNaUSa_.js                            4.06 kB │ gzip:     1.82 kB
[frontend:build:proprietary] dist/assets/BookletImpositionSettings-CdorFA6-.js                 4.09 kB │ gzip:     1.38 kB
[frontend:build:proprietary] dist/assets/Table-D7wqMFdx.js                                     4.25 kB │ gzip:     1.67 kB
[frontend:build:proprietary] dist/assets/CompressSettings-CK2R1jsF.js                          4.43 kB │ gzip:     1.78 kB
[frontend:build:proprietary] dist/assets/Merge-CGQQpQJl.js                                     4.63 kB │ gzip:     2.16 kB
[frontend:build:proprietary] dist/assets/Accordion-BATVUpqm.js                                 4.63 kB │ gzip:     1.82 kB
[frontend:build:proprietary] dist/assets/ReorganizePages-D6-uCVgK.js                           5.09 kB │ gzip:     2.14 kB
[frontend:build:proprietary] dist/assets/ChangeMetadata-PBQnxyeA.js                            5.18 kB │ gzip:     1.62 kB
[frontend:build:proprietary] dist/assets/useThumbnailGeneration-CFR8YptL.js                    5.21 kB │ gzip:     1.97 kB
[frontend:build:proprietary] dist/assets/createToolFlow-C-Iz9YaX.js                            5.37 kB │ gzip:     2.25 kB
[frontend:build:proprietary] dist/assets/SplitSettings-taX5Or4Z.js                             5.66 kB │ gzip:     1.79 kB
[frontend:build:proprietary] dist/assets/OCR-BRojNlgN.js                                       5.78 kB │ gzip:     2.34 kB
[frontend:build:proprietary] dist/assets/useSavedSignatures-bwNkyDPu.js                        6.46 kB │ gzip:     2.18 kB
[frontend:build:proprietary] dist/assets/Slider-ooREHxvO.js                                    6.92 kB │ gzip:     2.77 kB
[frontend:build:proprietary] dist/assets/ImageUploader-BcsVLp-9.js                             6.94 kB │ gzip:     3.03 kB
[frontend:build:proprietary] dist/assets/Pagination-De2L2xsZ.js                                7.03 kB │ gzip:     2.68 kB
[frontend:build:proprietary] dist/assets/CertSign-DPwySfcn.js                                  7.30 kB │ gzip:     2.41 kB
[frontend:build:proprietary] dist/assets/AddPageNumbersAppearanceSettings-BNua21v8.js          7.51 kB │ gzip:     3.06 kB
[frontend:build:proprietary] dist/assets/Crop-Db1iSoo0.js                                      7.79 kB │ gzip:     3.10 kB
[frontend:build:proprietary] dist/assets/createStampTool-Cum3gR28.js                           8.20 kB │ gzip:     3.67 kB
[frontend:build:proprietary] dist/assets/Redact-DeKaDM4o.js                                    8.60 kB │ gzip:     3.20 kB
[frontend:build:proprietary] dist/assets/MultiSelect-DoI6zRWA.js                               8.67 kB │ gzip:     3.35 kB
[frontend:build:proprietary] dist/assets/AddWatermark-DOWcGoN7.js                              8.89 kB │ gzip:     2.82 kB
[frontend:build:proprietary] dist/assets/Split-B6XX1xA_.js                                     8.97 kB │ gzip:     3.09 kB
[frontend:build:proprietary] dist/assets/AddStamp-DRfLkmez.js                                  9.55 kB │ gzip:     3.74 kB
[frontend:build:proprietary] dist/assets/PageLayout-DuArRgDW.js                               10.46 kB │ gzip:     3.42 kB
[frontend:build:proprietary] dist/assets/ShowJS-CZ1kseyU.js                                   11.33 kB │ gzip:     4.66 kB
[frontend:build:proprietary] dist/assets/ColorPicker-BA3uOqz2.js                              11.92 kB │ gzip:     4.47 kB
[frontend:build:proprietary] dist/assets/vendor-react-CW0cBZaz.js                             11.97 kB │ gzip:     4.28 kB
[frontend:build:proprietary] dist/assets/ToolStep-D464Ryif.js                                 12.16 kB │ gzip:     4.76 kB
[frontend:build:proprietary] dist/assets/FormFill-BKvgQsSI.js                                 12.77 kB │ gzip:     4.51 kB
[frontend:build:proprietary] dist/assets/SignatureAppearanceSettings-BRZzyQFk.js              13.49 kB │ gzip:     3.60 kB
[frontend:build:proprietary] dist/assets/OCRSettings-BysYQxn-.js                              15.93 kB │ gzip:     5.19 kB
[frontend:build:proprietary] dist/assets/StampPositionFormattingSettings-B5Elvq5f.js          18.69 kB │ gzip:     5.99 kB
[frontend:build:proprietary] dist/assets/EditTableOfContents-DM4kmemA.js                      19.42 kB │ gzip:     5.93 kB
[frontend:build:proprietary] dist/assets/ConvertSettings-Dh4AzTKt.js                          22.99 kB │ gzip:     5.67 kB
[frontend:build:proprietary] dist/assets/GetPdfInfo-d25rvjuR.js                               26.05 kB │ gzip:     8.00 kB
[frontend:build:proprietary] dist/assets/index-ChI6S0o2.js                                    27.33 kB │ gzip:     9.19 kB
[frontend:build:proprietary] dist/assets/useMetadataExtraction-CmPoMeLe.js                    31.58 kB │ gzip:    10.22 kB
[frontend:build:proprietary] dist/assets/Annotate-DJEYEJUE.js                                 34.95 kB │ gzip:     9.52 kB
[frontend:build:proprietary] dist/assets/ValidateSignature-BfGFYB8A.js                        35.64 kB │ gzip:    11.48 kB
[frontend:build:proprietary] dist/assets/pick-calendar-levels-props-EryiUE2a.js               41.93 kB │ gzip:    11.73 kB
[frontend:build:proprietary] dist/assets/FileEditor-aaTvJHkY.js                               42.38 kB │ gzip:    14.15 kB
[frontend:build:proprietary] dist/assets/SignSettings-Bc73IaV6.js                             43.20 kB │ gzip:    12.78 kB
[frontend:build:proprietary] dist/assets/Automate-BmNAC_Cd.js                                 48.09 kB │ gzip:    15.41 kB
[frontend:build:proprietary] dist/assets/SharedSign-DjePoK_M.js                               66.05 kB │ gzip:    18.23 kB
[frontend:build:proprietary] dist/assets/FileManagerView-DDZIcm0w.js                          66.57 kB │ gzip:    18.45 kB
[frontend:build:proprietary] dist/assets/Compare-ZxpZaYaQ.js                                  80.53 kB │ gzip:    26.68 kB
[frontend:build:proprietary] dist/assets/PdfTextEditor-Bee0XL9J.js                            90.67 kB │ gzip:    31.14 kB
[frontend:build:proprietary] dist/assets/PageEditor-gPj3As_J.js                              126.31 kB │ gzip:    40.80 kB
[frontend:build:proprietary] dist/assets/Viewer-udzHuUwp.js                                  152.00 kB │ gzip:    45.46 kB
[frontend:build:proprietary] dist/assets/AuditChartsSection-BrH5Cxu3.js                      375.16 kB │ gzip:   110.73 kB
[frontend:build:proprietary] dist/assets/AppConfigModal-58zTfFwR.js                          381.75 kB │ gzip:    85.15 kB
[frontend:build:proprietary] dist/assets/index-DKExZBDM.js                                   602.78 kB │ gzip:   250.67 kB
[frontend:build:proprietary] dist/assets/pdf-engine-BPdFjzQc.js                            1,043.84 kB │ gzip:   201.35 kB
[frontend:build:proprietary] dist/assets/index-2TB6MpHU.js                                 3,400.28 kB │ gzip: 1,012.69 kB
[frontend:build:proprietary] 
[frontend:build:proprietary] (!) Some chunks are larger than 500 kB after minification. Consider:
[frontend:build:proprietary] - Using dynamic import() to code-split the application
[frontend:build:proprietary] - Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
[frontend:build:proprietary] - Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
[frontend:build:proprietary] [prerender-og] wrote 152 prerendered route pages (root-relative URLs)

> Task :common:test
> Task :proprietary:test

> Task :common:jacocoTestReport

==== JaCoCo Coverage Summary ====
Metric      | Coverage | Covered/Total | Status | Target   
------------+----------+---------------+--------+----------
LINE        | 78.97%   | 9413/11920    | PASS   | >= 13.00%
INSTRUCTION | 81.22%   | 40336/49660   | PASS   | >= 14.00%
BRANCH      | 67.62%   | 4152/6140     | PASS   | >= 9.00% 
------------+----------+---------------+--------+----------
Detailed HTML report available at: /build/source/app/common/build/reports/jacoco/test/html
Great job! All tracked coverage metrics meet their targets.
=================================

2026-08-28T09:07:26.160Z  INFO 2486 --- [ionShutdownHook] o.s.boot.jetty.GracefulShutdown          : Commencing graceful shutdown. Waiting for active requests to complete
2026-08-28T09:07:26.161Z  INFO 2486 --- [ jetty-shutdown] o.s.boot.jetty.GracefulShutdown          : Graceful shutdown complete
2026-08-28T09:07:26.857Z  INFO 2486 --- [ionShutdownHook] o.e.jetty.server.AbstractConnector       : Stopped oejs.ServerConnector@7454845e{HTTP/1.1, (http/1.1)}{0.0.0.0:0}
2026-08-28T09:07:26.871Z  INFO 2486 --- [ionShutdownHook] j.LocalContainerEntityManagerFactoryBean : Closing JPA EntityManagerFactory for persistence unit 'default'
2026-08-28T09:07:26.874Z  INFO 2486 --- [ionShutdownHook] com.zaxxer.hikari.HikariDataSource       : HikariPool-1 - Shutdown initiated...
2026-08-28T09:07:26.876Z  INFO 2486 --- [ionShutdownHook] com.zaxxer.hikari.HikariDataSource       : HikariPool-1 - Shutdown completed.
2026-08-28T09:07:26.877Z  INFO 2486 --- [ionShutdownHook] org.eclipse.jetty.server.Server          : Stopped oejs.Server@30dbf921{STOPPING}[12.1.8,sto=0]
2026-08-28T09:07:26.879Z  INFO 2486 --- [ionShutdownHook] o.e.j.s.h.ContextHandler.application     : Destroying Spring FrameworkServlet 'dispatcherServlet'
2026-08-28T09:07:26.881Z  INFO 2486 --- [ionShutdownHook] o.e.j.e.servlet.ServletContextHandler    : Stopped osbjs.JettyEmbeddedWebAppContext@388d6d00{application,/,b=[file:/tmp/jetty-docbase.0.13941713993982056368/, jar:file:///build/tmp.3cD4zpgF5C/caches/modules-2/files-2.1/org.webjars/swagger-ui/5.32.2/7ab64d00ba57cf2bbca5b64588f5fd540422351c/swagger-ui-5.32.2.jar!/META-INF/resources/],a=AVAILABLE,h=oeje11s.SessionHandler@92e8994{STOPPED}}
2026-08-28T09:07:26.883Z  INFO 2486 --- [ionShutdownHook] o.s.boot.jetty.GracefulShutdown          : Commencing graceful shutdown. Waiting for active requests to complete
2026-08-28T09:07:26.883Z  INFO 2486 --- [ jetty-shutdown] o.s.boot.jetty.GracefulShutdown          : Graceful shutdown complete
2026-08-28T09:07:26.884Z  INFO 2486 --- [ionShutdownHook] o.e.jetty.server.AbstractConnector       : Stopped oejs.ServerConnector@7b8e3c6a{HTTP/1.1, (http/1.1)}{0.0.0.0:0}
2026-08-28T09:07:26.888Z  INFO 2486 --- [ionShutdownHook] j.LocalContainerEntityManagerFactoryBean : Closing JPA EntityManagerFactory for persistence unit 'default'
2026-08-28T09:07:26.888Z  INFO 2486 --- [ionShutdownHook] com.zaxxer.hikari.HikariDataSource       : HikariPool-2 - Shutdown initiated...
2026-08-28T09:07:26.889Z  INFO 2486 --- [ionShutdownHook] com.zaxxer.hikari.HikariDataSource       : HikariPool-2 - Shutdown completed.
2026-08-28T09:07:26.889Z  INFO 2486 --- [ionShutdownHook] org.eclipse.jetty.server.Server          : Stopped oejs.Server@124eb013{STOPPING}[12.1.8,sto=0]
2026-08-28T09:07:26.890Z  INFO 2486 --- [ionShutdownHook] o.e.j.s.h.ContextHandler.application     : Destroying Spring FrameworkServlet 'dispatcherServlet'
2026-08-28T09:07:26.891Z  INFO 2486 --- [ionShutdownHook] o.e.j.e.servlet.ServletContextHandler    : Stopped osbjs.JettyEmbeddedWebAppContext@6fed4275{application,/,b=[file:/tmp/jetty-docbase.0.1451783106402154472/, jar:file:///build/tmp.3cD4zpgF5C/caches/modules-2/files-2.1/org.webjars/swagger-ui/5.32.2/7ab64d00ba57cf2bbca5b64588f5fd540422351c/swagger-ui-5.32.2.jar!/META-INF/resources/],a=AVAILABLE,h=oeje11s.SessionHandler@275f46a3{STOPPED}}
2026-08-28T09:07:26.892Z  INFO 2486 --- [ionShutdownHook] o.s.boot.jetty.GracefulShutdown          : Commencing graceful shutdown. Waiting for active requests to complete
2026-08-28T09:07:26.892Z  INFO 2486 --- [ jetty-shutdown] o.s.boot.jetty.GracefulShutdown          : Graceful shutdown complete
2026-08-28T09:07:26.893Z  INFO 2486 --- [ionShutdownHook] o.e.jetty.server.AbstractConnector       : Stopped oejs.ServerConnector@149a01d4{HTTP/1.1, (http/1.1)}{0.0.0.0:0}
2026-08-28T09:07:26.895Z  INFO 2486 --- [ionShutdownHook] j.LocalContainerEntityManagerFactoryBean : Closing JPA EntityManagerFactory for persistence unit 'default'
2026-08-28T09:07:26.896Z  INFO 2486 --- [ionShutdownHook] com.zaxxer.hikari.HikariDataSource       : HikariPool-3 - Shutdown initiated...
2026-08-28T09:07:26.896Z  INFO 2486 --- [ionShutdownHook] com.zaxxer.hikari.HikariDataSource       : HikariPool-3 - Shutdown completed.
2026-08-28T09:07:26.897Z  INFO 2486 --- [ionShutdownHook] org.eclipse.jetty.server.Server          : Stopped oejs.Server@77c91a39{STOPPING}[12.1.8,sto=0]
2026-08-28T09:07:26.898Z  INFO 2486 --- [ionShutdownHook] o.e.j.s.h.ContextHandler.application     : Destroying Spring FrameworkServlet 'dispatcherServlet'
2026-08-28T09:07:26.898Z  INFO 2486 --- [ionShutdownHook] o.e.j.e.servlet.ServletContextHandler    : Stopped osbjs.JettyEmbeddedWebAppContext@53c525b4{application,/,b=[file:/tmp/jetty-docbase.0.11399274674468527388/, jar:file:///build/tmp.3cD4zpgF5C/caches/modules-2/files-2.1/org.webjars/swagger-ui/5.32.2/7ab64d00ba57cf2bbca5b64588f5fd540422351c/swagger-ui-5.32.2.jar!/META-INF/resources/],a=AVAILABLE,h=oeje11s.SessionHandler@39b47891{STOPPED}}

> Task :stirling-pdf:npmBuild
[frontend:build:proprietary] dist/sw-folder-retry.js.gz                      1.27 kB
[frontend:build:proprietary] dist/css/cookieconsentCustomisation.css.gz      1.92 kB
[frontend:build:proprietary] dist/images/google-drive.svg.gz                 0.59 kB
[frontend:build:proprietary] dist/images/google-drive.svg.br                 0.54 kB
[frontend:build:proprietary] dist/sw-folder-retry.js.br                      1.03 kB
[frontend:build:proprietary] dist/css/cookieconsent.css.gz                   5.30 kB
[frontend:build:proprietary] dist/og-metadata.json.gz                        4.16 kB
[frontend:build:proprietary] dist/css/cookieconsentCustomisation.css.br      1.58 kB
[frontend:build:proprietary] dist/css/cookieconsent.css.br                   4.72 kB
[frontend:build:proprietary] dist/og-metadata.json.br                        3.50 kB
[frontend:build:proprietary] dist/js/thirdParty/cookieconsent.umd.js.gz      10.17 kB
[frontend:build:proprietary] dist/js/thirdParty/cookieconsent.umd.js.br      9.06 kB
[frontend:build:proprietary] dist/locales/az-AZ/translation.toml.br          88.26 kB
[frontend:build:proprietary] dist/locales/az-AZ/translation.toml.gz          108.54 kB
[frontend:build:proprietary] dist/locales/ar-AR/translation.toml.gz          111.60 kB
[frontend:build:proprietary] dist/locales/ar-AR/translation.toml.br          87.08 kB
[frontend:build:proprietary] dist/locales/ca-CA/translation.toml.gz          106.54 kB
[frontend:build:proprietary] dist/locales/bg-BG/translation.toml.br          93.18 kB
[frontend:build:proprietary] dist/locales/bg-BG/translation.toml.gz          122.26 kB
[frontend:build:proprietary] dist/locales/cs-CZ/translation.toml.gz          109.12 kB
[frontend:build:proprietary] dist/locales/bo-CN/translation.toml.gz          125.28 kB
[frontend:build:proprietary] dist/locales/ca-CA/translation.toml.br          86.69 kB
[frontend:build:proprietary] dist/locales/da-DK/translation.toml.gz          102.67 kB
[frontend:build:proprietary] dist/locales/de-DE/translation.toml.gz          108.88 kB
[frontend:build:proprietary] dist/locales/en-GB/translation.toml.gz          97.97 kB
[frontend:build:proprietary] dist/locales/cs-CZ/translation.toml.br          88.46 kB
[frontend:build:proprietary] dist/locales/bo-CN/translation.toml.br          95.26 kB
[frontend:build:proprietary] dist/locales/da-DK/translation.toml.br          84.73 kB
[frontend:build:proprietary] dist/locales/de-DE/translation.toml.br          89.12 kB
[frontend:build:proprietary] dist/locales/en-US/translation.toml.gz          98.07 kB
[frontend:build:proprietary] dist/locales/el-GR/translation.toml.gz          127.16 kB
[frontend:build:proprietary] dist/locales/es-ES/translation.toml.gz          105.85 kB
[frontend:build:proprietary] dist/locales/en-GB/translation.toml.br          79.02 kB
[frontend:build:proprietary] dist/locales/eu-ES/translation.toml.gz          104.92 kB
[frontend:build:proprietary] dist/locales/en-US/translation.toml.br          79.04 kB
[frontend:build:proprietary] dist/locales/el-GR/translation.toml.br          95.48 kB
[frontend:build:proprietary] dist/locales/fa-IR/translation.toml.gz          114.12 kB
[frontend:build:proprietary] dist/locales/fr-FR/translation.toml.gz          108.48 kB
[frontend:build:proprietary] dist/locales/es-ES/translation.toml.br          85.86 kB
[frontend:build:proprietary] dist/locales/ga-IE/translation.toml.gz          111.32 kB
[frontend:build:proprietary] dist/locales/eu-ES/translation.toml.br          86.19 kB
[frontend:build:proprietary] dist/locales/fa-IR/translation.toml.br          88.94 kB
[frontend:build:proprietary] dist/locales/fr-FR/translation.toml.br          87.76 kB
[frontend:build:proprietary] dist/locales/hr-HR/translation.toml.gz          106.62 kB
[frontend:build:proprietary] dist/locales/hi-IN/translation.toml.gz          122.77 kB
[frontend:build:proprietary] dist/locales/ga-IE/translation.toml.br          90.34 kB
[frontend:build:proprietary] dist/locales/hu-HU/translation.toml.gz          110.97 kB
[frontend:build:proprietary] dist/locales/id-ID/translation.toml.gz          100.57 kB
[frontend:build:proprietary] dist/locales/hr-HR/translation.toml.br          87.49 kB
[frontend:build:proprietary] dist/locales/hi-IN/translation.toml.br          92.59 kB
[frontend:build:proprietary] dist/locales/hu-HU/translation.toml.br          89.80 kB
[frontend:build:proprietary] dist/locales/it-IT/translation.toml.gz          103.42 kB
[frontend:build:proprietary] dist/locales/id-ID/translation.toml.br          82.62 kB
[frontend:build:proprietary] dist/locales/ja-JP/translation.toml.gz          109.57 kB
[frontend:build:proprietary] dist/locales/ko-KR/translation.toml.gz          105.17 kB
[frontend:build:proprietary] dist/locales/it-IT/translation.toml.br          85.00 kB
[frontend:build:proprietary] dist/locales/ja-JP/translation.toml.br          85.33 kB
[frontend:build:proprietary] dist/locales/nl-NL/translation.toml.gz          105.26 kB
[frontend:build:proprietary] dist/locales/ml-ML/translation.toml.gz          130.07 kB
[frontend:build:proprietary] dist/locales/ko-KR/translation.toml.br          83.17 kB
[frontend:build:proprietary] dist/locales/no-NB/translation.toml.gz          102.04 kB
[frontend:build:proprietary] dist/locales/pl-PL/translation.toml.gz          108.79 kB
[frontend:build:proprietary] dist/locales/nl-NL/translation.toml.br          86.49 kB
[frontend:build:proprietary] dist/locales/no-NB/translation.toml.br          84.08 kB
[frontend:build:proprietary] dist/locales/pl-PL/translation.toml.br          88.58 kB
[frontend:build:proprietary] dist/locales/pt-BR/translation.toml.gz          103.11 kB
[frontend:build:proprietary] dist/locales/pt-PT/translation.toml.gz          105.73 kB
[frontend:build:proprietary] dist/locales/ml-ML/translation.toml.br          97.38 kB
[frontend:build:proprietary] dist/locales/ro-RO/translation.toml.gz          107.33 kB
[frontend:build:proprietary] dist/locales/pt-PT/translation.toml.br          85.77 kB
[frontend:build:proprietary] dist/locales/pt-BR/translation.toml.br          85.75 kB
[frontend:build:proprietary] dist/locales/sk-SK/translation.toml.gz          109.78 kB
[frontend:build:proprietary] dist/locales/ru-RU/translation.toml.gz          123.10 kB
[frontend:build:proprietary] dist/locales/ro-RO/translation.toml.br          87.62 kB
[frontend:build:proprietary] dist/locales/sl-SI/translation.toml.gz          105.68 kB
[frontend:build:proprietary] dist/locales/sr-LATN-RS/translation.toml.gz     106.33 kB
[frontend:build:proprietary] dist/locales/sk-SK/translation.toml.br          89.05 kB
[frontend:build:proprietary] dist/locales/sv-SE/translation.toml.gz          103.30 kB
[frontend:build:proprietary] dist/locales/sr-LATN-RS/translation.toml.br     87.28 kB
[frontend:build:proprietary] dist/locales/sl-SI/translation.toml.br          86.67 kB
[frontend:build:proprietary] dist/locales/ru-RU/translation.toml.br          93.10 kB
[frontend:build:proprietary] dist/locales/tr-TR/translation.toml.gz          107.32 kB
[frontend:build:proprietary] dist/locales/sv-SE/translation.toml.br          84.81 kB
[frontend:build:proprietary] dist/locales/th-TH/translation.toml.gz          116.68 kB
[frontend:build:proprietary] dist/locales/uk-UA/translation.toml.gz          123.34 kB
[frontend:build:proprietary] dist/locales/tr-TR/translation.toml.br          87.57 kB
[frontend:build:proprietary] dist/vendor/jscanify/jscanify.js.gz             2.03 kB
[frontend:build:proprietary] dist/locales/vi-VN/translation.toml.gz          103.52 kB
[frontend:build:proprietary] dist/vendor/jscanify/jscanify.js.br             1.75 kB
[frontend:build:proprietary] dist/locales/zh-BO/translation.toml.gz          107.03 kB
[frontend:build:proprietary] dist/locales/zh-CN/translation.toml.gz          102.33 kB
[frontend:build:proprietary] dist/locales/vi-VN/translation.toml.br          83.43 kB
[frontend:build:proprietary] dist/locales/zh-BO/translation.toml.br          83.66 kB
[frontend:build:proprietary] dist/locales/uk-UA/translation.toml.br          93.94 kB
[frontend:build:proprietary] dist/locales/zh-TW/translation.toml.gz          106.13 kB
[frontend:build:proprietary] dist/locales/th-TH/translation.toml.br          88.32 kB
[frontend:build:proprietary] dist/locales/zh-CN/translation.toml.br          80.74 kB
[frontend:build:proprietary] dist/locales/zh-TW/translation.toml.br          83.07 kB
[frontend:build:proprietary] dist/vendor/jscanify/opencv.js.gz               2,874.76 kB
[frontend:build:proprietary] dist/vendor/jscanify/opencv.js.br               2,054.50 kB
[frontend:build:proprietary] ✓ built in 31.72s
[frontend:build:proprietary] 

> Task :proprietary:jacocoTestReport

==== JaCoCo Coverage Summary ====
Metric      | Coverage | Covered/Total | Status | Target   
------------+----------+---------------+--------+----------
LINE        | 63.00%   | 10516/16691   | PASS   | >= 13.00%
INSTRUCTION | 63.51%   | 43486/68473   | PASS   | >= 14.00%
BRANCH      | 51.04%   | 3752/7351     | PASS   | >= 9.00% 
------------+----------+---------------+--------+----------
Detailed HTML report available at: /build/source/app/proprietary/build/reports/jacoco/test/html
Great job! All tracked coverage metrics meet their targets.
=================================


> Task :stirling-pdf:compileJava UP-TO-DATE
> Task :compileJava NO-SOURCE
> Task :classes UP-TO-DATE
> Task :compileTestJava NO-SOURCE
> Task :testClasses UP-TO-DATE

> Task :stirling-pdf:copyFrontendAssets
Copying frontend build from /build/source/frontend/editor/dist to /build/source/app/core/src/main/resources/static...
Backend static resources will be preserved
Frontend assets copied successfully!

> Task :stirling-pdf:processResources UP-TO-DATE
> Task :stirling-pdf:classes UP-TO-DATE
> Task :stirling-pdf:jar SKIPPED
> Task :test NO-SOURCE

> Task :stirling-pdf:compileTestJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :stirling-pdf:processTestResources
> Task :stirling-pdf:testClasses
OpenJDK 64-Bit Server VM warning: Sharing is only supported for boot loader classes because bootstrap classpath has been appended
WARNING: A restricted method in java.lang.System has been called
WARNING: java.lang.System::load has been called by stirling.software.jpdfium.panama.NativeLoader in an unnamed module (file:/build/tmp.3cD4zpgF5C/caches/modules-2/files-2.1/com.stirling/jpdfium/1.0.4/b2eaa2fe4dc2edcb3d6ca1b6beca034558dab999/jpdfium-1.0.4.jar)
WARNING: Use --enable-native-access=ALL-UNNAMED to avoid a warning for callers in this module
WARNING: Restricted methods will be blocked in a future release unless native access is enabled

Fontconfig error: Cannot load default config file: File not found

> Task :stirling-pdf:test

CertSignControllerTest > testSignPdfWithPkcs12() FAILED
    java.security.cert.CertificateExpiredException at CertSignControllerTest.java:205

CertSignControllerTest > testSignPdfWithCer() FAILED
    java.security.cert.CertificateExpiredException at CertSignControllerTest.java:354

CertSignControllerTest > testSignPdfWithCrt() FAILED
    java.security.cert.CertificateExpiredException at CertSignControllerTest.java:322

CertSignControllerTest > testSignPdfWithDer() FAILED
    java.security.cert.CertificateExpiredException at CertSignControllerTest.java:386

CertSignControllerTest > testSignPdfWithJks() FAILED
    java.security.cert.CertificateExpiredException at CertSignControllerTest.java:258

CertSignControllerTest > testSignPdfWithPem() FAILED
    java.security.cert.CertificateExpiredException at CertSignControllerTest.java:290

CertSignControllerTest > testSignPdfWithPfx() FAILED
    java.security.cert.CertificateExpiredException at CertSignControllerTest.java:178

ValidateSignatureController (more) Tests > Signed PDF with untrusted self-signed certificate > Populates certificate metadata fields from the signer certificate FAILED
    java.lang.AssertionError at ValidateSignatureControllerMoreTest.java:198

ValidateSignatureController (more) Tests > Signed PDF with untrusted self-signed certificate > Sets signature dictionary metadata (name, reason, location) FAILED
    org.opentest4j.AssertionFailedError at ValidateSignatureControllerMoreTest.java:223

ValidateSignatureController (more) Tests > Signed PDF with untrusted self-signed certificate > With revocation mode 'none' reports revocation not-checked FAILED
    org.opentest4j.AssertionFailedError at ValidateSignatureControllerMoreTest.java:242

ValidateSignatureController (more) Tests > Signed PDF with untrusted self-signed certificate > Uses signing-time as validation time source when no timestamp token FAILED
    org.opentest4j.AssertionFailedError at ValidateSignatureControllerMoreTest.java:260

ValidateSignatureController (more) Tests > Signed PDF with untrusted self-signed certificate > Recognizes the signature and reports CMS valid but chain untrusted FAILED
    org.opentest4j.AssertionFailedError at ValidateSignatureControllerMoreTest.java:179

ValidateSignatureController (more) Tests > Signed PDF with matching custom trust anchor > Custom cert that equals the signer yields a valid trusted chain FAILED
    org.opentest4j.AssertionFailedError at ValidateSignatureControllerMoreTest.java:285

PdfSigningServiceImplTest > signWithKeystore > wires arguments through to CertSignController and returns the output bytes FAILED
    java.security.cert.CertificateExpiredException at PdfSigningServiceImplTest.java:75

PdfSigningServiceImplTest > signWithKeystore > empty pdf bytes mark the wrapper as empty FAILED
    java.security.cert.CertificateExpiredException at PdfSigningServiceImplTest.java:144

3585 tests completed, 15 failed, 2 skipped

> Task :stirling-pdf:test FAILED

[Incubating] Problems report is available at: file:///build/source/build/reports/problems/problems-report.html

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':stirling-pdf:test'.
> There were failing tests. See the report at: file:///build/source/app/core/build/reports/tests/test/index.html

* Try:
> Run with --scan to get full insights.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.4/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 2m 6s
23 actionable tasks: 14 executed, 9 up-to-date
```
