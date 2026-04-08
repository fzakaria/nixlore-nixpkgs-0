From: "TermoZour" <TermoZour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: winboat
Date: Wed, 08 Apr 2026 11:11:10 +0000
Message-ID: <507861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507861
X-GitHub-Login: TermoZour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Just add winboat as package in the config.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326160244

### Relevant log output
```console
building '/nix/store/568681mlfdkzpfl6bbn9qsjacx7834x8-winboat-0.9.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/wv92jx3d2y8smpwyslbwm770zplq9wpq-source
source root is source
Running phase: patchPhase
Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/irxx3f9kdv8xvbjkg8ply5nlr4sfxi2a-winboat-0.9.0-npm-deps/package-lock.json
Fixing lockfile
Making cache writable
Setting npm_config_cache to /build/cache
Installing dependencies
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn deprecated inflight@1.0.6: This module is not supported, and leaks memory. Do not use it. Check out lru-cache if you want a good and tested way to coalesce async requests by a key value, which is much more comprehensive and powerful.
npm warn deprecated @npmcli/move-file@2.0.1: This functionality has been moved to @npmcli/fs
npm warn deprecated rimraf@2.6.3: Rimraf versions prior to v4 are no longer supported
npm warn deprecated rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported
npm warn deprecated glob@7.2.3: Glob versions prior to v9 are no longer supported
npm warn deprecated glob@8.1.0: Glob versions prior to v9 are no longer supported
npm warn deprecated glob@8.1.0: Glob versions prior to v9 are no longer supported
npm warn deprecated boolean@3.2.0: Package no longer supported. Contact Support at https://www.npmjs.com/support for more info.

added 665 packages, and audited 666 packages in 4s

119 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
patching script interpreter paths in node_modules
node_modules/cross-env/dist/bin/cross-env-shell.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/cross-env/dist/bin/cross-env.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/tiny-async-pool/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/usb/libusb/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/sh"
node_modules/usb/libusb/bootstrap.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/sh"
node_modules/usb/libusb/.private/pre-commit.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/sh"
node_modules/usb/libusb/.private/ci-build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/bash"
node_modules/usb/libusb/.private/appveyor_build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/bash"
node_modules/usb/libusb/.private/ci-container-build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/bash"
node_modules/usb/libusb/.private/post-rewrite.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/sh"
node_modules/usb/libusb/.private/bm.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/sh"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/nypm/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/pixelmatch/bin/pixelmatch: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/autoprefixer/bin/autoprefixer: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/node-gyp-build/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/node-gyp-build/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/node-gyp-build/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/sucrase/bin/sucrase: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/sucrase/bin/sucrase-node: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/vite/bin/vite.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@electron/get/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@electron/windows-sign/bin/electron-windows-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@electron/node-gyp/gyp/pylib/gyp/mac_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/common_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/MSVSSettings_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/win_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/easy_xml_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/flock_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/generator/msvs_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/__init__.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/pylib/gyp/input_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/sh"
node_modules/@electron/node-gyp/gyp/gyp_main.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/gyp/test_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3"
node_modules/@electron/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@electron/fuses/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/rollup/dist/bin/rollup: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/config-file-ts/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/update-browserslist-db/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/untyped/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/baseline-browser-mapping/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/he/bin/he: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@vueuse/motion/node_modules/@vueuse/shared/node_modules/vue-demi/bin/vue-demi-fix.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@vueuse/motion/node_modules/@vueuse/shared/node_modules/vue-demi/bin/vue-demi-switch.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@vueuse/motion/node_modules/@vueuse/core/node_modules/vue-demi/bin/vue-demi-fix.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@vueuse/motion/node_modules/@vueuse/core/node_modules/vue-demi/bin/vue-demi-switch.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/tailwindcss/node_modules/jiti/bin/jiti.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/tailwindcss/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/vue-tsc/bin/vue-tsc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/yaml/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/postject/dist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/marked/bin/marked.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/wv8bpzriikv65xnd1vciqpq7rnr8h2q2-bash-5.3p3/bin/bash"
node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@babel/parser/bin/babel-parser.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/@jimp/core/node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/cssesc/bin/cssesc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/giget/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/temp/node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/temp/node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/read-binary-file-arch/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/a6wmp2d9v6s39lbsvsb8dssdahdbfc05-nodejs-24.14.1/bin/node"
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Transpiling renderer & main...
vite v6.4.1 building for production...
[baseline-browser-mapping] The data in this module is over two months old.  To ensure accurate Baseline data, please update: `npm i baseline-browser-mapping@latest -D`

warn - The `darkMode` option in your Tailwind CSS configuration is set to `false`, which now behaves the same as `media`.
warn - Change `darkMode` to `media` or remove it entirely.
warn - https://tailwindcss.com/docs/upgrade-guide#remove-dark-mode-configuration
✓ 222 modules transformed.
node_modules/jimp/dist/browser/index.js (14227:17): Use of eval in "node_modules/jimp/dist/browser/index.js" is strongly discouraged as it poses security risks and may cause issues with minification.
../../build/renderer/index.html                     0.62 kB │ gzip:   0.33 kB
../../build/renderer/assets/index-D86m767f.css     35.76 kB │ gzip:   7.09 kB
../../build/renderer/assets/index-BClKkE2X.js   2,454.84 kB │ gzip: 657.82 kB
✓ built in 4.26s
Renderer & main successfully transpiled! (ready to be built with electron-builder)
npm warn Unknown cli config "--linux". This will stop working in the next major version of npm.
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  • electron-builder  version=26.0.12 os=6.12.76
  • loaded configuration  file=/build/source/electron-builder.json
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=41.0.2 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=argon2 arch=x64
  ⨯ Could not detect abi for version 41.0.2 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron  failedTask=build stackTrace=Error: Could not detect abi for version 41.0.2 and runtime electron.  Updating "node-abi" might help solve this issue if it is a new release of electron
    at Object.getAbi (/build/source/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at PrebuildInstall.prebuiltModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:61:179)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:70:37)
    at Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:143:35)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:115:17)
error: Cannot build '/nix/store/568681mlfdkzpfl6bbn9qsjacx7834x8-winboat-0.9.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1h9mmqh11plnh2cm0h0wr0vyy0vdlh9z-winboat-0.9.0
error: Cannot build '/nix/store/vajsfflg9i2n2g4cygyyzy864bz85862-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f1vc6vpzza1r6pcil3j5668bvfs8vxqn-system-path
error: Cannot build '/nix/store/pbcjlr0nf3n3cmy35hg0frk47czw2yl8-nixos-system-tz-framework-25.11.8919.d96b37bbeb98.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f6015b7zmi9fz6jsy3zykzb2hn6hfly5-nixos-system-tz-framework-25.11.8919.d96b37bbeb98
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.8919.d96b37bbeb98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/h4n5jn920f6rg2fb8syiiyb6a8lh6wp6-nixos-25.11/nixos`

### Notify maintainers

@Rexcrazy804 @ppom0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507861
