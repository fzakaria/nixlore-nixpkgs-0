From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 1.11.0 -> 1.13.0
Date: Tue, 26 May 2026 10:13:52 +0000
Message-ID: <524393.c4543258113@nixpkgs.nixlore.dev>
In-Reply-To: <524393@nixpkgs.nixlore.dev>
References: <524393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524393#issuecomment-4543258113
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524393`
Commit: [`99bb22e78dcc6da387e6988c26aea64710ada253`](https://github.com/NixOS/nixpkgs/commit/99bb22e78dcc6da387e6988c26aea64710ada253) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99bb22e78dcc6da387e6988c26aea64710ada253..pull/524393/head))
Merge: [`cde0f8d54167a9e0058f90d5fd7a59db075943b8`](https://github.com/NixOS/nixpkgs/commit/cde0f8d54167a9e0058f90d5fd7a59db075943b8)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/26445616384

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- feishin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- feishin

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- feishin

---

feishin
<pre>  • packaging       platform=darwin arch=x64 electron=41.6.1 appOutDir=dist/mac
  • using custom unpacked Electron distribution  electronDist=
  • copying unpacked Electron  source=/nix/build/nix-8365-139347831/source/Electron.app destination=/nix/build/nix-8365-139347831/source/dist/mac/Electron.app
  • searching for node modules  pm=pnpm searchDir=/nix/build/nix-8365-139347831/source
(node:22711) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
  • missing optional dependencies  dependencies=[&quot;@types/trusted-types@2.0.7&quot;]
  • dependency not found on disk  dependencies=[&quot;abstract-socket@2.1.1&quot;,&quot;nan@2.26.2&quot;,&quot;bindings@1.5.0&quot;,&quot;file-uri-to-path@1.0.0&quot;]
  ⨯ Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.  failedTask=build stackTrace=Error: Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.
    at Object.&lt;anonymous&gt; (/nix/build/nix-8365-139347831/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/util/macosIconComposer.ts:15:38)
    at Module._compile (node:internal/modules/cjs/loader:1830:14)
    at Object..js (node:internal/modules/cjs/loader:1961:10)
    at Module.load (node:internal/modules/cjs/loader:1553:32)
    at Module._load (node:internal/modules/cjs/loader:1355:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
    at Module.require (node:internal/modules/cjs/loader:1576:12)
    at require (node:internal/modules/helpers:153:16)
    at Object.&lt;anonymous&gt; (/nix/build/nix-8365-139347831/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/platformPackager.ts:51:1)
    at Module._compile (node:internal/modules/cjs/loader:1830:14)
\</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- feishin

---

feishin
<pre>  • packaging       platform=darwin arch=arm64 electron=41.6.1 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=
  • copying unpacked Electron  source=/nix/build/nix-19295-724073345/source/Electron.app destination=/nix/build/nix-19295-724073345/source/dist/mac-arm64/Electron.app
  • searching for node modules  pm=pnpm searchDir=/nix/build/nix-19295-724073345/source
(node:28653) [DEP0190] DeprecationWarning: Passing args to a child process with shell option true can lead to security vulnerabilities, as the arguments are not escaped, only concatenated.
(Use `node --trace-deprecation ...` to show where the warning was created)
  • missing optional dependencies  dependencies=[&quot;@types/trusted-types@2.0.7&quot;]
  • dependency not found on disk  dependencies=[&quot;abstract-socket@2.1.1&quot;,&quot;nan@2.26.2&quot;,&quot;bindings@1.5.0&quot;,&quot;file-uri-to-path@1.0.0&quot;]
  ⨯ Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.  failedTask=build stackTrace=Error: Failed to check actool version. Is Xcode 26 or higher installed? See output of the `actool --version` CLI command for more details.
    at Object.&lt;anonymous&gt; (/nix/build/nix-19295-724073345/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/util/macosIconComposer.ts:15:38)
    at Module._compile (node:internal/modules/cjs/loader:1830:14)
    at Object..js (node:internal/modules/cjs/loader:1961:10)
    at Module.load (node:internal/modules/cjs/loader:1553:32)
    at Module._load (node:internal/modules/cjs/loader:1355:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:255:19)
    at Module.require (node:internal/modules/cjs/loader:1576:12)
    at require (node:internal/modules/helpers:153:16)
    at Object.&lt;anonymous&gt; (/nix/build/nix-19295-724073345/source/node_modules/.pnpm/app-builder-lib@26.8.2_dmg-builder@26.8.2_electron-builder-squirrel-windows@26.8.2/node_modules/app-builder-lib/src/platformPackager.ts:51:1)
    at Module._compile (node:internal/modules/cjs/loader:1830:14)
\</pre>
