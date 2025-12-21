From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.telescope-hierarchy-nvim: init at 2025-12-19
Date: Sun, 21 Dec 2025 22:49:10 +0000
Message-ID: <472541.c3679638651@nixpkgs.nixlore.dev>
In-Reply-To: <472541@nixpkgs.nixlore.dev>
References: <472541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472541#issuecomment-3679638651
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472541 --package vimPlugins.telescope-hierarchy-nvim`
Commit: `2ae46ed7d4e3956644378f8c8a3cbf08802592f7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.telescope-hierarchy-nvim

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.telescope-hierarchy-nvim

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vimPlugins.telescope-hierarchy-nvim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.telescope-hierarchy-nvim

---

Error logs: `x86_64-linux`

vimPlugins.telescope-hierarchy-nvim
<pre>  - telescope-hierarchy.treesitter
  - telescope-hierarchy.state
  - telescope-hierarchy.enums.mode
  - telescope-hierarchy.enums.direction
  - telescope-hierarchy.theme
All lua modules were checked.

Require check failed for the following modules:
  - telescope-hierarchy.lsp
  - telescope-hierarchy.cache.entry
  - telescope-hierarchy.tree.node
  - telescope-hierarchy.tree.init
  - telescope-hierarchy.defaults
  - telescope-hierarchy
  - telescope-hierarchy.ui
  - telescope-hierarchy.log
  - telescope-hierarchy.actions

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

Error logs: `aarch64-linux`

vimPlugins.telescope-hierarchy-nvim
<pre>  - telescope-hierarchy.enums.direction
  - telescope-hierarchy.enums.mode
  - telescope-hierarchy.cache.init
  - telescope-hierarchy.theme
  - telescope-hierarchy.state
All lua modules were checked.

Require check failed for the following modules:
  - telescope-hierarchy.ui
  - telescope-hierarchy.tree.node
  - telescope-hierarchy.tree.init
  - telescope-hierarchy.lsp
  - telescope-hierarchy.cache.entry
  - telescope-hierarchy.actions
  - telescope-hierarchy.log
  - telescope-hierarchy.defaults
  - telescope-hierarchy

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

Error logs: `x86_64-darwin`

vimPlugins.telescope-hierarchy-nvim
<pre>  - telescope-hierarchy.theme
  - telescope-hierarchy.enums.direction
  - telescope-hierarchy.enums.mode
  - telescope-hierarchy.state
  - telescope-hierarchy.treesitter
All lua modules were checked.

Require check failed for the following modules:
  - telescope-hierarchy.tree.init
  - telescope-hierarchy.tree.node
  - telescope-hierarchy
  - telescope-hierarchy.actions
  - telescope-hierarchy.cache.entry
  - telescope-hierarchy.lsp
  - telescope-hierarchy.log
  - telescope-hierarchy.defaults
  - telescope-hierarchy.ui

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

Error logs: `aarch64-darwin`

vimPlugins.telescope-hierarchy-nvim
<pre>  - telescope-hierarchy.theme
  - telescope-hierarchy.enums.direction
  - telescope-hierarchy.enums.mode
  - telescope-hierarchy.state
  - telescope-hierarchy.treesitter
All lua modules were checked.

Require check failed for the following modules:
  - telescope-hierarchy.tree.init
  - telescope-hierarchy.tree.node
  - telescope-hierarchy
  - telescope-hierarchy.actions
  - telescope-hierarchy.cache.entry
  - telescope-hierarchy.lsp
  - telescope-hierarchy.log
  - telescope-hierarchy.defaults
  - telescope-hierarchy.ui

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
