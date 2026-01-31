From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unnecessary dependencies on mesa
Date: Sat, 31 Jan 2026 22:50:44 +0000
Message-ID: <485650.c3829509422@nixpkgs.nixlore.dev>
In-Reply-To: <485650@nixpkgs.nixlore.dev>
References: <485650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485650#issuecomment-3829509422
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485650`
Commit: [`520e2f27a560e720ed6e12e13d93f3711fffba4a`](https://github.com/NixOS/nixpkgs/commit/520e2f27a560e720ed6e12e13d93f3711fffba4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/520e2f27a560e720ed6e12e13d93f3711fffba4a..pull/485650/head))
Merge: [`7874e4c24715845a6098d5216a646c4711fd1c5d`](https://github.com/NixOS/nixpkgs/commit/7874e4c24715845a6098d5216a646c4711fd1c5d)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21551151404

      ```
       > ***
       > Unfortunately, we cannot download file celeste-linux.zip automatically.
       > Please go to https://maddymakesgamesinc.itch.io/celeste to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 celeste-linux.zip
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/celeste-linux.zip
       >
       > ***
       ```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- celestegame

  :white_check_mark: 12 packages built:

- android-translation-layer
- art-standalone
- bionic-translation
- cudaPackages.cuda_demo_suite
- grayjay
- isle-portable
- isle-portable.lib
- librelane
- librelane.dist
- magic-vlsi
- qqmusic
- rovium

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- bionic-translation
- isle-portable
- isle-portable.lib
- librelane
- librelane.dist
- magic-vlsi

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- magic-vlsi

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- magic-vlsi
