From: "M3L6H" <M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.nvim-treesitter: switch to main branch
Date: Fri, 22 Aug 2025 11:09:19 +0000
Message-ID: <435851.c3213992944@nixpkgs.nixlore.dev>
In-Reply-To: <435851@nixpkgs.nixlore.dev>
References: <435851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435851#issuecomment-3213992944
X-GitHub-Login: M3L6H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435851`
Commit: `594776319abe68cd50250def732c534426fec3c7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- vimPlugins.demicolon-nvim
- vimPlugins.syntax-tree-surfer

  :white_check_mark: 35 packages built:

- vimPlugins.avante-nvim
- vimPlugins.corePlugins
- vimPlugins.nvim-treesitter-parsers.arduino
- vimPlugins.nvim-treesitter-parsers.blade
- vimPlugins.nvim-treesitter-parsers.chatito
- vimPlugins.nvim-treesitter-parsers.desktop
- vimPlugins.nvim-treesitter-parsers.editorconfig
- vimPlugins.nvim-treesitter-parsers.fennel
- vimPlugins.nvim-treesitter-parsers.gdscript
- vimPlugins.nvim-treesitter-parsers.gitattributes
- vimPlugins.nvim-treesitter-parsers.gpg
- vimPlugins.nvim-treesitter-parsers.idl
- vimPlugins.nvim-treesitter-parsers.inko
- vimPlugins.nvim-treesitter-parsers.javadoc
- vimPlugins.nvim-treesitter-parsers.julia
- vimPlugins.nvim-treesitter-parsers.latex
- vimPlugins.nvim-treesitter-parsers.llvm
- vimPlugins.nvim-treesitter-parsers.matlab
- vimPlugins.nvim-treesitter-parsers.mlir
- vimPlugins.nvim-treesitter-parsers.nickel
- vimPlugins.nvim-treesitter-parsers.nix
- vimPlugins.nvim-treesitter-parsers.pem
- vimPlugins.nvim-treesitter-parsers.php
- vimPlugins.nvim-treesitter-parsers.php_only
- vimPlugins.nvim-treesitter-parsers.poe_filter
- vimPlugins.nvim-treesitter-parsers.powershell
- vimPlugins.nvim-treesitter-parsers.purescript
- vimPlugins.nvim-treesitter-parsers.query
- vimPlugins.nvim-treesitter-parsers.superhtml
- vimPlugins.nvim-treesitter-parsers.swift
- vimPlugins.nvim-treesitter-parsers.tcl
- vimPlugins.nvim-treesitter-parsers.vimdoc
- vimPlugins.nvim-treesitter-parsers.wit
- vimPlugins.nvim-treesitter-parsers.xresources
- vimPlugins.nvim-treesitter-parsers.ziggy_schema

---

Error logs: `x86_64-linux`

vimPlugins.syntax-tree-surfer
<pre>	no file './nvim-treesitter.so'
	no file '/usr/local/lib/lua/5.1/nvim-treesitter.so'
	no file '/nix/store/ca0mjjdg1jvwa3g9jrqz0vjy8y5yc9w4-luajit-2.1.1741730670/lib/lua/5.1/nvim-treesitter.so'
	no file '/usr/local/lib/lua/5.1/loadall.so'
stack traceback:
	[C]: in function 'require'
	...x-tree-surfer-2023-10-06/lua/syntax-tree-surfer/init.lua:3: in main chunk
	[C]: in function 'require'
	[string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: syntax-tree-surfer

======================================================
No successful require checks.

Require check failed for the following modules:
  - syntax-tree-surfer

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
