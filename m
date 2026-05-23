From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.15.7 -> 1.15.10
Date: Sat, 23 May 2026 12:09:17 +0000
Message-ID: <523270.c4525295910@nixpkgs.nixlore.dev>
In-Reply-To: <523270@nixpkgs.nixlore.dev>
References: <523270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523270#issuecomment-4525295910
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523270`
Commit: [`0d7f9454f709fc8593e042f2d685a51ec17c479c`](https://github.com/NixOS/nixpkgs/commit/0d7f9454f709fc8593e042f2d685a51ec17c479c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d7f9454f709fc8593e042f2d685a51ec17c479c..pull/523270/head))
Merge: [`a258944c63a878e97f67adf69d13dbad59bc1f7c`](https://github.com/NixOS/nixpkgs/commit/a258944c63a878e97f67adf69d13dbad59bc1f7c)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/26332007276

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- opencode-desktop

---

opencode-desktop
<pre>  • writing effective config  file=dist/builder-effective-config.yaml
  • packageManager not detected by file, falling back to environment detection  resolvedPackageManager=npm detected=/nix/build/nix-7001-3093743853/source/packages/desktop
  • detected workspace root for project using packageManager field  pm=bun config=bun@1.3.14 resolved=/nix/build/nix-7001-3093743853/source projectDir=/nix/build/nix-7001-3093743853/source/packages/desktop
  • executing @electron/rebuild  electronVersion=41.6.1 arch=x64 buildFromSource=false workspaceRoot=/nix/build/nix-7001-3093743853/source projectDir=./ appDir=./
  • installing native dependencies  arch=x64
  • completed installing native dependencies
  • packaging       platform=darwin arch=x64 electron=41.6.1 appOutDir=dist/mac
  • using custom unpacked Electron distribution  electronDist=/nix/build/nix-7001-3093743853/.home/.electron-dist
  • copying unpacked Electron  source=/nix/build/nix-7001-3093743853/.home/.electron-dist/Electron.app destination=/nix/build/nix-7001-3093743853/source/packages/desktop/dist/mac/Electron.app
  • searching for node modules  pm=bun searchDir=/nix/build/nix-7001-3093743853/source/packages/desktop
  • note: bun does not support any CLI for dependency tree extraction, utilizing file traversal collector instead
  • using manual traversal of node_modules to build dependency tree
  • file source doesn&#x27;t exist  from=/nix/build/nix-7001-3093743853/source/packages/desktop/native
  • file source doesn&#x27;t exist  from=/nix/build/nix-7001-3093743853/source/packages/desktop/native
  • skipped macOS code signing  reason=identity explicitly is set to null
buildPhase completed in 1 minutes 57 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
mv: missing destination file operand after &#x27;/nix/store/vj9cv9v0bdhspy0jms2cl1iwkbs1chn9-opencode-desktop-1.15.10/Applications/OpenCode.app&#x27;
Try &#x27;mv --help&#x27; for more information.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- opencode
- opencode-desktop
