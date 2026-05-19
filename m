From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: 0-unstable-2026-05-07 -> 0-unstable-2026-05-19
Date: Tue, 19 May 2026 11:01:15 +0000
Message-ID: <521320.c4487082844@nixpkgs.nixlore.dev>
In-Reply-To: <521320@nixpkgs.nixlore.dev>
References: <521320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521320#issuecomment-4487082844
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521320`
Commit: [`c318b76691b50aaedfc2928d8a776df4cc2f157f`](https://github.com/NixOS/nixpkgs/commit/c318b76691b50aaedfc2928d8a776df4cc2f157f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c318b76691b50aaedfc2928d8a776df4cc2f157f..pull/521320/head))
Merge: [`dcf03137472e1465d4d4328944904c8b1fc4988e`](https://github.com/NixOS/nixpkgs/commit/dcf03137472e1465d4d4328944904c8b1fc4988e)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/26092545981

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- models-dev
- opencode
- opencode-desktop

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- models-dev
- opencode
- opencode-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencode-desktop

  :white_check_mark: 1 package built:

- models-dev

---

opencode-desktop
<pre>  • writing effective config  file=dist/builder-effective-config.yaml
  • packageManager not detected by file, falling back to environment detection  resolvedPackageManager=npm detected=/nix/build/nix-6756-3933056219/source/packages/desktop
  • detected workspace root for project using packageManager field  pm=bun config=bun@1.3.13 resolved=/nix/build/nix-6756-3933056219/source projectDir=/nix/build/nix-6756-3933056219/source/packages/desktop
  • executing @electron/rebuild  electronVersion=41.6.1 arch=x64 buildFromSource=false workspaceRoot=/nix/build/nix-6756-3933056219/source projectDir=./ appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=darwin arch=x64 electron=41.6.1 appOutDir=dist/mac
  • using custom unpacked Electron distribution  electronDist=/nix/build/nix-6756-3933056219/.home/.electron-dist
  • copying unpacked Electron  source=/nix/build/nix-6756-3933056219/.home/.electron-dist/Electron.app destination=/nix/build/nix-6756-3933056219/source/packages/desktop/dist/mac/Electron.app
  • searching for node modules  pm=bun searchDir=/nix/build/nix-6756-3933056219/source/packages/desktop
  • note: bun does not support any CLI for dependency tree extraction, utilizing file traversal collector instead
  • using manual traversal of node_modules to build dependency tree
  • file source doesn&#x27;t exist  from=/nix/build/nix-6756-3933056219/source/packages/desktop/native
  • file source doesn&#x27;t exist  from=/nix/build/nix-6756-3933056219/source/packages/desktop/native
  • skipped macOS code signing  reason=identity explicitly is set to null
buildPhase completed in 1 minutes 25 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
mv: missing destination file operand after &#x27;/nix/store/h7j6lsk70gp6nwyycgzpnvv5dvxnl9cy-opencode-desktop-1.15.3/Applications/OpenCode.app&#x27;
Try &#x27;mv --help&#x27; for more information.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- models-dev
- opencode
- opencode-desktop
