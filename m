From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: 0-unstable-2026-05-07 -> 0-unstable-2026-05-19
Date: Tue, 19 May 2026 10:50:53 +0000
Message-ID: <521320.c4487006289@nixpkgs.nixlore.dev>
In-Reply-To: <521320@nixpkgs.nixlore.dev>
References: <521320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521320#issuecomment-4487006289
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521320`
Commit: `b0b53618760a4854e43efb0f0668edc5d7450c22`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- opencode-desktop

  :white_check_mark: 1 package built:

- models-dev

---

Error logs: `x86_64-darwin`

opencode-desktop
<pre>  • writing effective config  file=dist/builder-effective-config.yaml
  • packageManager not detected by file, falling back to environment detection  resolvedPackageManager=npm detected=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/source/packages/desktop
  • detected workspace root for project using packageManager field  pm=bun config=bun@1.3.13 resolved=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/source projectDir=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/source/packages/desktop
  • executing @electron/rebuild  electronVersion=41.6.1 arch=x64 buildFromSource=false workspaceRoot=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/source projectDir=./ appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=darwin arch=x64 electron=41.6.1 appOutDir=dist/mac
  • using custom unpacked Electron distribution  electronDist=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/.home/.electron-dist
  • copying unpacked Electron  source=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/.home/.electron-dist/Electron.app destination=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/source/packages/desktop/dist/mac/Electron.app
  • searching for node modules  pm=bun searchDir=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/source/packages/desktop
  • note: bun does not support any CLI for dependency tree extraction, utilizing file traversal collector instead
  • using manual traversal of node_modules to build dependency tree
  • file source doesn&#x27;t exist  from=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/source/packages/desktop/native
  • file source doesn&#x27;t exist  from=/nix/var/nix/b/3hf9zah1bij6l0i0c6g8j75v91/source/packages/desktop/native
  • skipped macOS code signing  reason=identity explicitly is set to null
buildPhase completed in 49 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
mv: missing destination file operand after &#x27;/nix/store/h7j6lsk70gp6nwyycgzpnvv5dvxnl9cy-opencode-desktop-1.15.3/Applications/OpenCode.app&#x27;
Try &#x27;mv --help&#x27; for more information.</pre>
