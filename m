From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.24.1 -> 0.25.0
Date: Sun, 19 Jul 2026 07:42:05 +0000
Message-ID: <542837.c5014901703@nixpkgs.nixlore.dev>
In-Reply-To: <542837@nixpkgs.nixlore.dev>
References: <542837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542837#issuecomment-5014901703
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 542837`
Commit: [`6dfe0a890fb281d8d424816de60caeff7bc55f4d`](https://github.com/NixOS/nixpkgs/commit/6dfe0a890fb281d8d424816de60caeff7bc55f4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6dfe0a890fb281d8d424816de60caeff7bc55f4d..pull/542837/head))
Merge: [`a5da64bcac4d116ad07c5e93a8715b45002dc9da`](https://github.com/NixOS/nixpkgs/commit/a5da64bcac4d116ad07c5e93a8715b45002dc9da)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/29678349488

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freetube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freetube

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- freetube

---

Error logs: `aarch64-darwin`

freetube
<pre>    at exec (/nix/build/nix-3108-1246545746/source/node_modules/.pnpm/builder-util@26.15.3/node_modules/builder-util/src/util.ts:151:10)
    at getValidIdentities (/nix/build/nix-3108-1246545746/source/node_modules/.pnpm/app-builder-lib@26.15.3_dmg-builder@26.15.3_electron-builder-squirrel-windows@26.15.3/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:240:11)
    at _findIdentity (/nix/build/nix-3108-1246545746/source/node_modules/.pnpm/app-builder-lib@26.15.3_dmg-builder@26.15.3_electron-builder-squirrel-windows@26.15.3/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:275:23)
    at findIdentity (/nix/build/nix-3108-1246545746/source/node_modules/.pnpm/app-builder-lib@26.15.3_dmg-builder@26.15.3_electron-builder-squirrel-windows@26.15.3/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:330:14)
    at MacTargetHelper.findSigningIdentity (/nix/build/nix-3108-1246545746/source/node_modules/.pnpm/app-builder-lib@26.15.3_dmg-builder@26.15.3_electron-builder-squirrel-windows@26.15.3/node_modules/app-builder-lib/src/mac/MacTargetHelper.ts:37:36)
    at MacPackager.sign (/nix/build/nix-3108-1246545746/source/node_modules/.pnpm/app-builder-lib@26.15.3_dmg-builder@26.15.3_electron-builder-squirrel-windows@26.15.3/node_modules/app-builder-lib/src/macPackager.ts:384:40)
    at /nix/build/nix-3108-1246545746/source/node_modules/.pnpm/app-builder-lib@26.15.3_dmg-builder@26.15.3_electron-builder-squirrel-windows@26.15.3/node_modules/app-builder-lib/src/macPackager.ts:540:13
    at async Promise.all (index 0)
    at readDirectoryAndSign (/nix/build/nix-3108-1246545746/source/node_modules/.pnpm/app-builder-lib@26.15.3_dmg-builder@26.15.3_electron-builder-squirrel-windows@26.15.3/node_modules/app-builder-lib/src/macPackager.ts:531:7)
    at MacPackager.signApp (/nix/build/nix-3108-1246545746/source/node_modules/.pnpm/app-builder-lib@26.15.3_dmg-builder@26.15.3_electron-builder-squirrel-windows@26.15.3/node_modules/app-builder-lib/src/macPackager.ts:548:5)
    at MacPackager.doSignAfterPack (/nix/build/nix-3108-1246545746/source/node_modules/.pnpm/app-builder-lib@26.15.3_dmg-builder@26.15.3_electron-builder-squirrel-windows@26.15.3/node_modules/app-builder-lib/src/platformPackager.ts:442:21)
 ELIFECYCLE  Command failed with exit code 1.
 ELIFECYCLE  Command failed with exit code 1.

ERROR: &#x27;pnpm run build&#x27; failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
   If there isnt one, set `dontPnpmBuild = true`.
</pre>
