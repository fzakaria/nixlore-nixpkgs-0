From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.slang-server-nvim init at 2026-06-22
Date: Sun, 16 Aug 2026 17:07:24 +0000
Message-ID: <553368.c5308613994@nixpkgs.nixlore.dev>
In-Reply-To: <553368@nixpkgs.nixlore.dev>
References: <553368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553368#issuecomment-5308613994
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553368 --package vimPlugins.slang-server-nvim`
Commit: `6b95b5f13510cfbb600bb2b28d7fe16922d17332`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.slang-server-nvim

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.slang-server-nvim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.slang-server-nvim

---

vimPlugins.slang-server-nvim
<pre>  - slang-server._core.config
  - slang-server._core.highlights
  - slang-server._lsp.capabilities
  - slang-server._lsp.client
  - slang-server._lsp.types
  - slang-server.handlers
  - slang-server
  - slang-server.types
  - slang-server.util
All lua modules were checked.

Require check failed for the following modules:
  - slang-server._core.ui
  - slang-server.hierarchy
  - slang-server.navigation.cells
  - slang-server.navigation.hierarchy
  - slang-server.navigation.init

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

vimPlugins.slang-server-nvim
<pre>  - slang-server._commands.setTopLevel
  - slang-server._commands.addToWaves
  - slang-server._commands.setBuildFile
  - slang-server.util
  - slang-server.types
  - slang-server._lsp.types
  - slang-server._lsp.client
  - slang-server._lsp.capabilities
  - slang-server.handlers
All lua modules were checked.

Require check failed for the following modules:
  - slang-server.navigation.init
  - slang-server.navigation.hierarchy
  - slang-server.navigation.cells
  - slang-server._core.ui
  - slang-server.hierarchy

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

vimPlugins.slang-server-nvim
<pre>  - slang-server._commands.addToWaves
  - slang-server._commands.setBuildFile
  - slang-server._lsp.capabilities
  - slang-server._lsp.types
  - slang-server._lsp.client
  - slang-server.types
  - slang-server.util
  - slang-server.handlers
  - lazy
All lua modules were checked.

Require check failed for the following modules:
  - slang-server._core.ui
  - slang-server.navigation.cells
  - slang-server.navigation.init
  - slang-server.navigation.hierarchy
  - slang-server.hierarchy

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
