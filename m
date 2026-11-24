From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.3.0 -> 2.4.1
Date: Tue, 24 Nov 2026 15:19:02 +0000
Message-ID: <592133.c7135820232@nixpkgs.nixlore.dev>
In-Reply-To: <592133@nixpkgs.nixlore.dev>
References: <592133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592133#issuecomment-7135820232
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592133`
Commit: `fe8c1bc41db6c84b5d6a419180f66701a5130e0e`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- opencode-desktop

  ✅ 1 package built:

- opencode

---

opencode-desktop
<pre>  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=44.11.5 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/.home/.electron-dist
  • copying unpacked Electron  source=/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/.home/.electron-dist/Electron.app destination=/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/packages/desktop/dist/mac-arm64/Electron.app
  • searching for node modules  pm=bun searchDir=/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/packages/desktop
  • note: bun does not support any CLI for dependency tree extraction, utilizing file traversal collector instead
  • using manual traversal of node_modules to build dependency tree
  • executing @electron/fuses  electronPath=dist/mac-arm64/OpenCode.app
  ⨯ Cannot read properties of undefined (reading &#x27;toString&#x27;)  failedTask=build stackTrace=TypeError: Cannot read properties of undefined (reading &#x27;toString&#x27;)
    at flipFuses (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/@electron+fuses@1.8.0/node_modules/@electron/fuses/src/index.ts:195:35)
    at MacPackager.doAddElectronFuses (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/app-builder-lib@26.15.7+12eeda16c03d730e/node_modules/app-builder-lib/src/platformPackager.ts:366:5)
    at MacPackager.doPack (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/app-builder-lib@26.15.7+12eeda16c03d730e/node_modules/app-builder-lib/src/platformPackager.ts:353:7)
    at MacPackager.doPack (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/app-builder-lib@26.15.7+12eeda16c03d730e/node_modules/app-builder-lib/src/macPackager.ts:188:14)
    at MacPackager.packMacTargets (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/app-builder-lib@26.15.7+12eeda16c03d730e/node_modules/app-builder-lib/src/macPackager.ts:346:7)
    at MacPackager.pack (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/app-builder-lib@26.15.7+12eeda16c03d730e/node_modules/app-builder-lib/src/macPackager.ts:304:7)
    at Packager.doBuild (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/app-builder-lib@26.15.7+12eeda16c03d730e/node_modules/app-builder-lib/src/packager.ts:530:11)
    at executeFinally (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/builder-util@26.15.3+759ce506b1ed1a42/node_modules/builder-util/src/promise.ts:12:14)
    at Packager.build (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/app-builder-lib@26.15.7+12eeda16c03d730e/node_modules/app-builder-lib/src/packager.ts:450:31)
    at executeFinally (/nix/var/nix/b/2943j1r3sqikzb9p921i3rirhg/source/node_modules/.bun/builder-util@26.15.3+759ce506b1ed1a42/node_modules/builder-util/src/promise.ts:12:14)
\</pre>
