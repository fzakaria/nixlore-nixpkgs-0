From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-06-04
Date: Thu, 04 Jun 2026 22:27:25 +0000
Message-ID: <528047.c4626567064@nixpkgs.nixlore.dev>
In-Reply-To: <528047@nixpkgs.nixlore.dev>
References: <528047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528047#issuecomment-4626567064
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528047 --package vimPlugins.notmuch-vim --package vimPlugins.faster-nvim --package vimPlugins.openscad-nvim`
Commit: `b47cff43f1eb6e151c86abf5ba92854eb2f85641`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- vimPlugins.faster-nvim
- vimPlugins.notmuch-vim
- vimPlugins.openscad-nvim

---

vimPlugins.faster-nvim
<pre>Attempting to require module: faster.features
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Successfully required module: faster.features

======================================================
Require check succeeded for the following modules:
  - faster.utils
  - faster
  - faster.longline
  - faster.bigfile
  - faster.macro
  - faster.behaviours
  - faster.features
All lua modules were checked.

Require check failed for the following modules:
  - faster.commands

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
