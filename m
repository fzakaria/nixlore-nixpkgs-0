From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: fix darwin build
Date: Tue, 03 Feb 2026 02:13:07 +0000
Message-ID: <486275.c3838489646@nixpkgs.nixlore.dev>
In-Reply-To: <486275@nixpkgs.nixlore.dev>
References: <486275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486275#issuecomment-3838489646
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#486275](https://github.com/NixOS/nixpkgs/pull/486275)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486275`
Commit: [`27110f76c877531f80c145562d2b096a2ef943cc`](https://github.com/NixOS/nixpkgs/commit/27110f76c877531f80c145562d2b096a2ef943cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27110f76c877531f80c145562d2b096a2ef943cc..pull/486275/head))
Merge: [`6685161d31560b5804835cac2abfe547a145b80d`](https://github.com/NixOS/nixpkgs/commit/6685161d31560b5804835cac2abfe547a145b80d)

Logs: https://github.com/rebmit/nixpkgs-review-gha/actions/runs/21613892753

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

---

Error logs: `x86_64-darwin`

element-desktop
<pre>  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=darwin arch=x64 electron=39.4.0 appOutDir=dist/mac
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-20664-182759212/source/electron-dist/Electron.app destination=/nix/build/nix-20664-182759212/source/dist/mac/Electron.app
  • could not find package matching version  pkgName=@types/node version=^22.10.3 parentPath=/nix/build/nix-20664-182759212/source/node_modules/png-to-ico
  • could not find package matching version  pkgName=@types/pg-pool version=2.0.6 parentPath=/nix/build/nix-20664-182759212/source/node_modules/@opentelemetry/instrumentation-pg
  ⨯ Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.  failedTask=build stackTrace=Error: Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.
    at Object.&lt;anonymous&gt; (/nix/build/nix-20664-182759212/source/node_modules/app-builder-lib/src/util/macosIconComposer.ts:15:38)
    at Module._compile (node:internal/modules/cjs/loader:1761:14)
    at Object..js (node:internal/modules/cjs/loader:1893:10)
    at Module.load (node:internal/modules/cjs/loader:1481:32)
    at Module._load (node:internal/modules/cjs/loader:1300:12)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:245:24)
    at Module.require (node:internal/modules/cjs/loader:1504:12)
    at require (node:internal/modules/helpers:152:16)
    at Object.&lt;anonymous&gt; (/nix/build/nix-20664-182759212/source/node_modules/app-builder-lib/src/platformPackager.ts:51:1)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

---

Error logs: `aarch64-darwin`

element-desktop
<pre>  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=39.4.0 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-4049-3935720960/source/electron-dist/Electron.app destination=/nix/build/nix-4049-3935720960/source/dist/mac-arm64/Electron.app
  • could not find package matching version  pkgName=@types/node version=^22.10.3 parentPath=/nix/build/nix-4049-3935720960/source/node_modules/png-to-ico
  • could not find package matching version  pkgName=@types/pg-pool version=2.0.6 parentPath=/nix/build/nix-4049-3935720960/source/node_modules/@opentelemetry/instrumentation-pg
  ⨯ Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.  failedTask=build stackTrace=Error: Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.
    at Object.&lt;anonymous&gt; (/nix/build/nix-4049-3935720960/source/node_modules/app-builder-lib/src/util/macosIconComposer.ts:15:38)
    at Module._compile (node:internal/modules/cjs/loader:1761:14)
    at Object..js (node:internal/modules/cjs/loader:1893:10)
    at Module.load (node:internal/modules/cjs/loader:1481:32)
    at Module._load (node:internal/modules/cjs/loader:1300:12)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:245:24)
    at Module.require (node:internal/modules/cjs/loader:1504:12)
    at require (node:internal/modules/helpers:152:16)
    at Object.&lt;anonymous&gt; (/nix/build/nix-4049-3935720960/source/node_modules/app-builder-lib/src/platformPackager.ts:51:1)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
