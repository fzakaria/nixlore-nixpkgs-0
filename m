From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 1.11.0 -> 1.13.0
Date: Tue, 26 May 2026 11:49:32 +0000
Message-ID: <524393.c4543894907@nixpkgs.nixlore.dev>
In-Reply-To: <524393@nixpkgs.nixlore.dev>
References: <524393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524393#issuecomment-4543894907
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524393`
Commit: `fc69becf4c8d1036c61a1b7728b88c08670fd490`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- feishin

---

feishin
<pre>  • packaging       platform=darwin arch=arm64 electron=41.6.1 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=
  • copying unpacked Electron  source=/nix/var/nix/builds/nix-43873-1028171837/source/Electron.app destination=/nix/var/nix/builds/nix-43873-1028171837/source/dist/mac-arm64/Electron.app
  • searching for node modules  pm=pnpm searchDir=/nix/var/nix/builds/nix-43873-1028171837/source
(node:49279) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
  • missing optional dependencies  dependencies=[&quot;@types/trusted-types@2.0.7&quot;]
  • dependency not found on disk  dependencies=[&quot;abstract-socket@2.1.1&quot;,&quot;nan@2.26.2&quot;,&quot;bindings@1.5.0&quot;,&quot;file-uri-to-path@1.0.0&quot;]
  ⨯ ENOENT: no such file or directory, open &#x27;/nix/var/nix/builds/nix-43873-1028171837/icon-compile-D1S9Qz/out/Icon.icns&#x27;  failedTask=build stackTrace=Error: ENOENT: no such file or directory, open &#x27;/nix/var/nix/builds/nix-43873-1028171837/icon-compile-D1S9Qz/out/Icon.icns&#x27;
    at open (node:internal/fs/promises:640:25)
    at Object.readFile (node:internal/fs/promises:1287:14)
    at generateAssetCatalogForIcon (/nix/var/nix/builds/nix-43873-1028171837/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/util/macosIconComposer.ts:110:22)
    at runner (/nix/var/nix/builds/nix-43873-1028171837/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/platformPackager.ts:806:28)
    at MacPackager.applyCommonInfo (/nix/var/nix/builds/nix-43873-1028171837/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/macPackager.ts:548:26)
    at createMacApp (/nix/var/nix/builds/nix-43873-1028171837/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/electron/electronMac.ts:118:3)
    at beforeCopyExtraFiles (/nix/var/nix/builds/nix-43873-1028171837/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/electron/ElectronFramework.ts:85:5)
    at MacPackager.doPack (/nix/var/nix/builds/nix-43873-1028171837/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/platformPackager.ts:324:7)
    at MacPackager.pack (/nix/var/nix/builds/nix-43873-1028171837/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/macPackager.ts:252:9)
    at Packager.doBuild (/nix/var/nix/builds/nix-43873-1028171837/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/packager.ts:538:11)
\</pre>
