From: "VlaDexa" <VlaDexa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Thu, 08 Jan 2026 18:48:02 +0000
Message-ID: <474644.c3725195225@nixpkgs.nixlore.dev>
In-Reply-To: <474644@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#issuecomment-3725195225
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474644`
Commit: [`de812f944c3c12b3c045dc2bf0f0aca0f513dce1`](https://github.com/NixOS/nixpkgs/commit/de812f944c3c12b3c045dc2bf0f0aca0f513dce1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de812f944c3c12b3c045dc2bf0f0aca0f513dce1..pull/474644/head))
Merge: [`c0d832c7e61d9cdb71c7d38d8f3c210d049a71bc`](https://github.com/NixOS/nixpkgs/commit/c0d832c7e61d9cdb71c7d38d8f3c210d049a71bc)

Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/20827486123

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- element-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- element-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

---

Error logs: `x86_64-darwin`

element-desktop
<pre>  • loaded configuration  file=/nix/build/nix-23578-1049310563/source/electron-builder.ts
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=39.2.3 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=darwin arch=x64 electron=39.2.3 appOutDir=dist/mac
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-23578-1049310563/source/electron-dist/Electron.app destination=/nix/build/nix-23578-1049310563/source/dist/mac/Electron.app
  • executing @electron/fuses  electronPath=dist/mac/Element.app
  ⨯ Cannot read properties of undefined (reading &#x27;toString&#x27;)  failedTask=build stackTrace=TypeError: Cannot read properties of undefined (reading &#x27;toString&#x27;)
    at flipFuses (/nix/build/nix-23578-1049310563/source/node_modules/@electron/fuses/src/index.ts:195:35)
    at MacPackager.doAddElectronFuses (/nix/build/nix-23578-1049310563/source/node_modules/app-builder-lib/src/platformPackager.ts:367:5)
    at MacPackager.doPack (/nix/build/nix-23578-1049310563/source/node_modules/app-builder-lib/src/platformPackager.ts:354:7)
    at MacPackager.pack (/nix/build/nix-23578-1049310563/source/node_modules/app-builder-lib/src/macPackager.ts:252:9)
    at Packager.doBuild (/nix/build/nix-23578-1049310563/source/node_modules/app-builder-lib/src/packager.ts:507:11)
    at executeFinally (/nix/build/nix-23578-1049310563/source/node_modules/builder-util/src/promise.ts:12:14)
    at Packager.build (/nix/build/nix-23578-1049310563/source/node_modules/app-builder-lib/src/packager.ts:427:31)
    at executeFinally (/nix/build/nix-23578-1049310563/source/node_modules/builder-util/src/promise.ts:12:14)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

---

Error logs: `aarch64-darwin`

element-desktop
<pre>  • loaded configuration  file=/nix/build/nix-7442-1527802668/source/electron-builder.ts
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=39.2.3 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=39.2.3 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-7442-1527802668/source/electron-dist/Electron.app destination=/nix/build/nix-7442-1527802668/source/dist/mac-arm64/Electron.app
  • executing @electron/fuses  electronPath=dist/mac-arm64/Element.app
  ⨯ Cannot read properties of undefined (reading &#x27;toString&#x27;)  failedTask=build stackTrace=TypeError: Cannot read properties of undefined (reading &#x27;toString&#x27;)
    at flipFuses (/nix/build/nix-7442-1527802668/source/node_modules/@electron/fuses/src/index.ts:195:35)
    at MacPackager.doAddElectronFuses (/nix/build/nix-7442-1527802668/source/node_modules/app-builder-lib/src/platformPackager.ts:367:5)
    at MacPackager.doPack (/nix/build/nix-7442-1527802668/source/node_modules/app-builder-lib/src/platformPackager.ts:354:7)
    at MacPackager.pack (/nix/build/nix-7442-1527802668/source/node_modules/app-builder-lib/src/macPackager.ts:252:9)
    at Packager.doBuild (/nix/build/nix-7442-1527802668/source/node_modules/app-builder-lib/src/packager.ts:507:11)
    at executeFinally (/nix/build/nix-7442-1527802668/source/node_modules/builder-util/src/promise.ts:12:14)
    at Packager.build (/nix/build/nix-7442-1527802668/source/node_modules/app-builder-lib/src/packager.ts:427:31)
    at executeFinally (/nix/build/nix-7442-1527802668/source/node_modules/builder-util/src/promise.ts:12:14)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
