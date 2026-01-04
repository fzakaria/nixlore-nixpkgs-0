From: "Afillated" <Afillated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Vesktop
Date: Sun, 04 Jan 2026 18:19:40 +0000
Message-ID: <476918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476918
X-GitHub-Login: Afillated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Install Vesktop as a environment.systemPackage on the unstable nixos branch

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318346439

### Relevant log output
```console
❯ nix log /nix/store/r92d5armia9vf10bmbn0bzw7rr7frqk5-vesktop-1.6.3.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ja2vfh1jcj3vkb1icamzzafg4f7nyvgn-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
 ERROR  EACCES: permission denied, mkdir '/homeless-shelter/.local/share/pnpm/.tools/pnpm/10.7.1_tmp_37'
For help, run: pnpm help
Found 'pnpm' with version ''
Using fetcherVersion: 2
Configuring pnpm store
/build /build/source
/build/source
Installing dependencies
Lockfile is up to date, resolution step is skipped
Packages: +712

Progress: resolved 0, reused 1, downloaded 0, added 0
Progress: resolved 0, reused 13, downloaded 0, added 0
Progress: resolved 0, reused 43, downloaded 0, added 0
Progress: resolved 0, reused 53, downloaded 0, added 0
Progress: resolved 0, reused 61, downloaded 0, added 0
Progress: resolved 0, reused 74, downloaded 0, added 0
Progress: resolved 0, reused 75, downloaded 0, added 0
Progress: resolved 0, reused 79, downloaded 0, added 0
Progress: resolved 0, reused 81, downloaded 0, added 0
Progress: resolved 0, reused 82, downloaded 0, added 0
Progress: resolved 0, reused 87, downloaded 0, added 0
Progress: resolved 0, reused 110, downloaded 0, added 0
Progress: resolved 0, reused 111, downloaded 0, added 0
Progress: resolved 0, reused 132, downloaded 0, added 0
Progress: resolved 0, reused 209, downloaded 0, added 0
Progress: resolved 0, reused 212, downloaded 0, added 0
Progress: resolved 0, reused 255, downloaded 0, added 0
Progress: resolved 0, reused 283, downloaded 0, added 0
Progress: resolved 0, reused 293, downloaded 0, added 0
Progress: resolved 0, reused 314, downloaded 0, added 0
Progress: resolved 0, reused 362, downloaded 0, added 0
Progress: resolved 0, reused 365, downloaded 0, added 0
Progress: resolved 0, reused 383, downloaded 0, added 0
Progress: resolved 0, reused 472, downloaded 0, added 0
Progress: resolved 0, reused 601, downloaded 0, added 0
Progress: resolved 0, reused 668, downloaded 0, added 1
Progress: resolved 0, reused 669, downloaded 0, added 1
Progress: resolved 0, reused 670, downloaded 0, added 1
Progress: resolved 0, reused 670, downloaded 0, added 2
Progress: resolved 0, reused 670, downloaded 0, added 3
Progress: resolved 0, reused 670, downloaded 0, added 4
Progress: resolved 0, reused 670, downloaded 0, added 12
Progress: resolved 0, reused 670, downloaded 0, added 13
Progress: resolved 0, reused 670, downloaded 0, added 42
Progress: resolved 0, reused 670, downloaded 0, added 49
Progress: resolved 0, reused 670, downloaded 0, added 97
Progress: resolved 0, reused 670, downloaded 0, added 146
Progress: resolved 0, reused 670, downloaded 0, added 172
Progress: resolved 0, reused 670, downloaded 0, added 173
Progress: resolved 0, reused 670, downloaded 0, added 208
Progress: resolved 0, reused 670, downloaded 0, added 242
Progress: resolved 0, reused 670, downloaded 0, added 252
Progress: resolved 0, reused 670, downloaded 0, added 256
Progress: resolved 0, reused 670, downloaded 0, added 257
Progress: resolved 0, reused 670, downloaded 0, added 265
Progress: resolved 0, reused 670, downloaded 0, added 272
Progress: resolved 0, reused 670, downloaded 0, added 294
Progress: resolved 0, reused 670, downloaded 0, added 299
Progress: resolved 0, reused 670, downloaded 0, added 307
Progress: resolved 0, reused 670, downloaded 0, added 309
Progress: resolved 0, reused 670, downloaded 0, added 320
Progress: resolved 0, reused 670, downloaded 0, added 323
Progress: resolved 0, reused 670, downloaded 0, added 355
Progress: resolved 0, reused 670, downloaded 0, added 374
Progress: resolved 0, reused 670, downloaded 0, added 401
Progress: resolved 0, reused 670, downloaded 0, added 434
Progress: resolved 0, reused 670, downloaded 0, added 476
Progress: resolved 0, reused 670, downloaded 0, added 499
Progress: resolved 0, reused 670, downloaded 0, added 528
Progress: resolved 0, reused 670, downloaded 0, added 578
Progress: resolved 0, reused 670, downloaded 0, added 582
Progress: resolved 0, reused 670, downloaded 0, added 583
Progress: resolved 0, reused 670, downloaded 0, added 592
Progress: resolved 0, reused 670, downloaded 0, added 595
Progress: resolved 0, reused 670, downloaded 0, added 596
Progress: resolved 0, reused 670, downloaded 0, added 597
Progress: resolved 0, reused 670, downloaded 0, added 642
Progress: resolved 0, reused 670, downloaded 0, added 651
Progress: resolved 0, reused 670, downloaded 0, added 653
Progress: resolved 0, reused 670, downloaded 0, added 654
Progress: resolved 0, reused 670, downloaded 0, added 658
Progress: resolved 0, reused 670, downloaded 0, added 669
Progress: resolved 0, reused 670, downloaded 0, added 673
Progress: resolved 0, reused 670, downloaded 0, added 674
Progress: resolved 0, reused 670, downloaded 0, added 675
Progress: resolved 0, reused 670, downloaded 0, added 676
Progress: resolved 0, reused 670, downloaded 0, added 677
Progress: resolved 0, reused 670, downloaded 0, added 680
Progress: resolved 0, reused 670, downloaded 0, added 685
Progress: resolved 0, reused 670, downloaded 0, added 708
Progress: resolved 0, reused 670, downloaded 0, added 712
Progress: resolved 0, reused 670, downloaded 0, added 712, done

devDependencies:
+ libvesktop <- packages/libvesktop

Done in 41.8s using pnpm v10.26.1
Patching scripts
patching script interpreter paths in node_modules/7zip-bin node_modules/@develar node_modules/@electron node_modules/@esbuild node_modules/@eslint node_modules/@eslint-community node_modules/@fal-works node_mo>
node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@electron/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
node_modules/@electron/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@electron/fuses/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@electron/get/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@eslint/eslintrc/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/@typescript-eslint/typescript-estree/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/>
node_modules/@vencord/venmic/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/arrpc/src/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/atob/bin/atob.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/cmake-js/bin/cmake-js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/cmake-js/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/config-file-ts/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/crc-32/bin/crc32.njs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/electron-builder-squirrel-windows/node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0>
node_modules/electron-builder-squirrel-windows/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/nod>
node_modules/electron-builder-squirrel-windows/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/n>
node_modules/electron-publish/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/electron-updater/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/eslint-plugin-import/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/eslint-plugin-react/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/eslint-plugin-react/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/global-agent/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/global-prefix/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
node_modules/node-gyp/gyp/tools/emacs/run-unit-tests.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/node-gyp/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/pkg-prebuilds/bin/verify.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/pkg-prebuilds/bin/copy.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/rc/cli.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/read-binary-file-arch/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/tiny-async-pool/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/tsconfig-paths/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/tsx/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/url-join/bin/changelog: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cikdc61gfwvdma6y0p9b5d5d448aqcv6-nodejs-24.12.0/bin/node"
Finished pnpmConfigHook
configurePhase completed in 1 minutes 47 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

> vesktop@1.6.3 build /build/source
> tsx scripts/build/build.mts

Using prebuilt libvesktop binaries. Run `pnpm buildLibVesktop` and build again to build from source - see README.md for more details
  • electron-builder  version=26.0.12 os=6.18.2-zen2
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.7.1 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=linux arch=x64 electron=38.7.1 appOutDir=dist/linux-unpacked
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron expectedFile=electr>
  • copying Electron  source=/nix/store/cqi61b4spx17m2426ga4bhq466ygl3vz-electron-unwrapped-38.7.1/libexec/electron destination=/build/source/dist/linux-unpacked
(node:657) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
  • Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
Please see https://electron.build/publish
  • executing @electron/fuses  electronPath=dist/linux-unpacked/vesktop
  ⨯ EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'  failedTask=build stackTrace=Error: EACCES: permission denied, open '/build/source/dist/linux-unpacked/vesktop'
lines 146-200/200 (END)
```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source`

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476918
