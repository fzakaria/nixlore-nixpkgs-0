From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode{,-desktop}: 1.14.35 -> 1.14.48
Date: Mon, 11 May 2026 12:59:52 +0000
Message-ID: <519007.c4420908537@nixpkgs.nixlore.dev>
In-Reply-To: <519007@nixpkgs.nixlore.dev>
References: <519007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519007#issuecomment-4420908537
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519007`
Commit: [`97ec6f413fe2972b402f6bb009841dfcd987e5e0`](https://github.com/NixOS/nixpkgs/commit/97ec6f413fe2972b402f6bb009841dfcd987e5e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97ec6f413fe2972b402f6bb009841dfcd987e5e0..pull/519007/head))
Merge: [`23db44b091318251fab31eda578ce68f7da91aa7`](https://github.com/NixOS/nixpkgs/commit/23db44b091318251fab31eda578ce68f7da91aa7)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/25671025534

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop

---
### `aarch64-linux`

  :x: 1 package failed to build:

- opencode-desktop

  :white_check_mark: 1 package built:

- opencode

---

Error logs: `aarch64-linux`

opencode-desktop
<pre>  • loaded configuration  file=/build/source/packages/desktop/electron-builder.config.ts
  • description is missed in the package.json  appPackageFile=/build/source/packages/desktop/package.json
  • writing effective config  file=dist/builder-effective-config.yaml
  • packageManager not detected by file, falling back to environment detection  resolvedPackageManager=npm detected=/build/source/packages/desktop
  • detected workspace root for project using packageManager field  pm=bun config=bun@1.3.13 resolved=/build/source projectDir=/build/source/packages/desktop
  • executing @electron/rebuild  electronVersion=41.3.0 arch=arm64 buildFromSource=false workspaceRoot=/build/source projectDir=./ appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=linux arch=arm64 electron=41.3.0 appOutDir=dist/linux-arm64-unpacked
  • using custom unpacked Electron distribution  electronDist=/build/.home/.electron-dist
  • copying unpacked Electron  source=/build/.home/.electron-dist destination=/build/source/packages/desktop/dist/linux-arm64-unpacked
  • searching for node modules  pm=bun searchDir=/build/source/packages/desktop
  • note: bun does not support any CLI for dependency tree extraction, utilizing file traversal collector instead
  • using manual traversal of node_modules to build dependency tree
  • file source doesn&#x27;t exist  from=/build/source/packages/desktop/native
  • file source doesn&#x27;t exist  from=/build/source/packages/desktop/native
buildPhase completed in 44 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;packages/desktop/dist/linux-unpacked/resources&#x27;: No such file or directory</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencode-desktop

  :white_check_mark: 1 package built:

- opencode

---

Error logs: `aarch64-darwin`

opencode-desktop
<pre>    at spawn (node:child_process:796:9)
    at execFile (node:child_process:349:17)
    at /nix/build/nix-13068-129987777/source/node_modules/.bun/builder-util@26.8.1/node_modules/builder-util/src/util.ts:115:13
    at new Promise (&lt;anonymous&gt;)
    at exec (/nix/build/nix-13068-129987777/source/node_modules/.bun/builder-util@26.8.1/node_modules/builder-util/src/util.ts:114:10)
    at getValidIdentities (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:239:11)
    at _findIdentity (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:274:23)
    at findIdentity (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:328:14)
    at MacPackager.sign (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/macPackager.ts:294:36)
    at /nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/macPackager.ts:596:13
    at async Promise.all (index 0)
    at readDirectoryAndSign (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/macPackager.ts:593:7)
    at MacPackager.signApp (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/macPackager.ts:604:5)
    at MacPackager.doSignAfterPack (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/platformPackager.ts:441:21)
    at MacPackager.doPack (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/platformPackager.ts:357:7)
    at MacPackager.pack (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/macPackager.ts:252:9)
    at Packager.doBuild (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/packager.ts:538:11)
    at executeFinally (/nix/build/nix-13068-129987777/source/node_modules/.bun/builder-util@26.8.1/node_modules/builder-util/src/promise.ts:12:14)
    at Packager.build (/nix/build/nix-13068-129987777/source/node_modules/.bun/app-builder-lib@26.8.1+378fa37387592c70/node_modules/app-builder-lib/src/packager.ts:458:31)
    at executeFinally (/nix/build/nix-13068-129987777/source/node_modules/.bun/builder-util@26.8.1/node_modules/builder-util/src/promise.ts:12:14)</pre>
