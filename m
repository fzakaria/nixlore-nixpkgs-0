From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voicevox: patch to ignore node version
Date: Wed, 31 Dec 2025 13:07:51 +0000
Message-ID: <475597.c3702181277@nixpkgs.nixlore.dev>
In-Reply-To: <475597@nixpkgs.nixlore.dev>
References: <475597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475597#issuecomment-3702181277
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475597
- Attribute: `voicevox`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; voicevox.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/3c4fxpdh8vv92g04vqh7bz252q90mcqd-source.drv
building '/nix/store/3c4fxpdh8vv92g04vqh7bz252q90mcqd-source.drv'...
structuredAttrs is enabled

trying https://github.com/VOICEVOX/voicevox/archive/refs/tags/0.25.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 14040k   0 14040k   0     0  8736k     0  --:--:--  0:00:01 --:--:-- 19107k
unpacking source archive /build/download.tar.gz
/nix/store/bjp3b8mx1ys83dhpy571hiwbkhbxxgak-source

```
### Step 2: Build `.pnpmDeps`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; voicevox.pnpmDeps'`
- **Status**: Exit Code: 0

pnpmDeps Build Logs
```
/nix/store/3pyq9yill079zgp6cga9x09d2cr2k05z-voicevox-pnpm-deps

```
### Step 3: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).voicevox'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
voicevox> node_modules/.pnpm/node_modules/.bin/lz-string: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/eslint-config-prettier: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/msw: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/vue-demi-switch: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/asar: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/electron-osx-flat: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/electron-osx-sign: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/resolve: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/editorconfig: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/json5: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/ejs: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/nanoid: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/node-gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/electron-rebuild: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/read-binary-file-arch: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/mime: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/jake: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/is-docker: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/katex: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/esgenerate: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/he: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/escodegen: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/rimraf: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/esvalidate: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/crc32: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/color-support: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> node_modules/.pnpm/node_modules/.bin/esparse: interpreter directive changed from "#!/bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
voicevox> Finished pnpmConfigHook
voicevox> Running phase: buildPhase
voicevox> 
voicevox> > voicevox@0.25.0 electron:build:compile /build/source
voicevox> > cross-env VITE_TARGET=electron vite build
voicevox> 
voicevox> vite v6.3.5 building for production...
voicevox> 
voicevox> (!) outDir /build/source/dist is not inside project root and will not be emptied.
voicevox> Use --emptyOutDir to override.
voicevox> 
voicevox> [plugin vite:resolve] Module "fs" has been externalized for browser compatibility, imported by "/build/source/node_modules/.pnpm/kuromoji@https+++codeload.github.com+VOICEVOX+kuromoji.js+tar.gz+0e8d670cd3df64217d0502_53a9e7fcfa42bff35426cb5b284418b1/node_modules/kuromoji/src/loader/NodeDictionaryLoader.js". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
voicevox> [plugin vite:resolve] Module "zlib" has been externalized for browser compatibility, imported by "/build/source/node_modules/.pnpm/kuromoji@https+++codeload.github.com+VOICEVOX+kuromoji.js+tar.gz+0e8d670cd3df64217d0502_53a9e7fcfa42bff35426cb5b284418b1/node_modules/kuromoji/src/loader/NodeDictionaryLoader.js". See https://vite.dev/guide/troubleshooting.html#module-externalized-for-browser-compatibility for more details.
voicevox> ✓ 1891 modules transformed.
voicevox> ../dist/index.html                                                    0.79 kB │ gzip:     0.51 kB
voicevox> ../dist/assets/icon_1-BNHoh-IK.png                                    6.82 kB
voicevox> ../dist/assets/portrait_1-DCJUx7rf.png                                7.32 kB
voicevox> ../dist/assets/portrait_2-CrG9JbLT.png                                8.56 kB
voicevox> ../dist/assets/icon_2-CNL7a9V3.png                                    9.03 kB
voicevox> ../dist/assets/portrait_4-Bt1ZLCUk.png                               19.79 kB
voicevox> ../dist/assets/icon_4-kPWtbzdZ.png                                   21.18 kB
voicevox> ../dist/assets/icon_3-E7aTIf0F.png                                   21.47 kB
voicevox> ../dist/assets/portrait_3-DEAkAoZ2.png                               21.80 kB
voicevox> ../dist/assets/flUhRq6tzZclQEJ-Vdg-IuiaDsNcIhQ8tQ-D-x-0Q06.woff2    128.62 kB
voicevox> ../dist/assets/flUhRq6tzZclQEJ-Vdg-IuiaDsNa-Dr0goTwe.woff           164.91 kB
voicevox> ../dist/assets/material-symbols-outlined-regular-Cxqo-oTz.woff2     259.02 kB
voicevox> ../dist/assets/unhinted-rounded-mplus-1p-regular-nJ8G6IIj.woff2   1,017.95 kB
voicevox> ../dist/assets/unhinted-rounded-mplus-1p-bold-B4G0MpZI.woff2      1,110.05 kB
voicevox> ../dist/assets/index-BdDYnR0j.css                                   482.09 kB │ gzip:    59.88 kB
voicevox> ../dist/assets/index-DeSoe5US.js                                      9.86 kB │ gzip:     3.62 kB
voicevox> ../dist/assets/index-DeKHYgdf.js                                  3,767.55 kB │ gzip: 1,172.90 kB
voicevox> ✓ built in 12.42s
voicevox> vite v6.3.5 building for production...
voicevox> ✓ 338 modules transformed.
voicevox> Checking suspicious imports in main.js, main-PbyigR-R.js, index-CiCGNLSQ.js
voicevox>   Allowed: 16
voicevox>   Allowed in try-catch: 1
voicevox>   Suspicious: 0
voicevox>   Unused allowed in try-catch modules: 0
voicevox> ../dist/main.js                0.11 kB │ gzip:   0.08 kB
voicevox> ../dist/index-CiCGNLSQ.js      8.84 kB │ gzip:   2.92 kB
voicevox> ../dist/main-PbyigR-R.js   1,018.53 kB │ gzip: 248.08 kB
voicevox> ✓ built in 1.64s
voicevox> vite v6.3.5 building for production...
voicevox> ✓ 17 modules transformed.
voicevox> Checking suspicious imports in preload.mjs
voicevox>   Allowed: 1
voicevox>   Allowed in try-catch: 0
voicevox>   Suspicious: 0
voicevox>   Unused allowed in try-catch modules: 0
voicevox> ../dist/preload.mjs  60.73 kB │ gzip: 15.31 kB
voicevox> ✓ built in 122ms
voicevox>   • electron-builder  version=26.0.12 os=6.12.60
voicevox>   • loaded configuration  file=/build/source/build/electronBuilderConfigLoader.cjs
voicevox>   • description is missed in the package.json  appPackageFile=/build/source/package.json
voicevox>   • writing effective config  file=dist_electron/builder-effective-config.yaml
voicevox>   • packaging       platform=linux arch=x64 electron=38.7.1 appOutDir=dist_electron/linux-unpacked
voicevox>   • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=electron-dist expectedFile=electron-v38.7.1-linux-x64.zip
voicevox>   • copying Electron  source=/build/source/electron-dist destination=/build/source/dist_electron/linux-unpacked
voicevox>   • Cannot detect repository by .git/config. Please specify "repository" in the package.json (https://docs.npmjs.com/files/package.json#repository).
voicevox> Please see https://electron.build/publish
voicevox>   • executing @electron/fuses  electronPath=dist_electron/linux-unpacked/voicevox
voicevox> Running phase: installPhase
voicevox> Copying '/nix/store/vdw4190b8wv2ixys3pi4igynl511wig1-voicevox.desktop/share/applications/voicevox.desktop' into '/nix/store/j8a6c0889mxzpcg96jp4aih8wkwxccg2-voicevox-0.25.0/share/applications'
voicevox> Running phase: fixupPhase
voicevox> shrinking RPATHs of ELF executables and libraries in /nix/store/j8a6c0889mxzpcg96jp4aih8wkwxccg2-voicevox-0.25.0
voicevox> checking for references to /build/ in /nix/store/j8a6c0889mxzpcg96jp4aih8wkwxccg2-voicevox-0.25.0...
voicevox> patching script interpreter paths in /nix/store/j8a6c0889mxzpcg96jp4aih8wkwxccg2-voicevox-0.25.0
voicevox> stripping (with command strip and flags -S -p) in  /nix/store/j8a6c0889mxzpcg96jp4aih8wkwxccg2-voicevox-0.25.0/bin
```
