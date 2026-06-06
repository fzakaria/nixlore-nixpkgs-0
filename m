From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.windline-nvim: init at 1.1.0
Date: Sat, 06 Jun 2026 11:38:04 +0000
Message-ID: <528759.c4638391505@nixpkgs.nixlore.dev>
In-Reply-To: <528759@nixpkgs.nixlore.dev>
References: <528759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528759#issuecomment-4638391505
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528759 --package vimPlugins.windline-nvim`
Commit: `e98b86b0b93bc57f60e34d1aa7759ddcc65a66c4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.windline-nvim

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.windline-nvim

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vimPlugins.windline-nvim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.windline-nvim

---

vimPlugins.windline-nvim
<pre>  - windline.components.vim
  - windline.components.lsp
  - windline
  - windline.helpers
  - windline.themes.gruvbox
  - windline.themes.init
  - windline.themes.wind
  - windline.utils
  - windline.component
All lua modules were checked.

Require check failed for the following modules:
  - wlanimation
  - wlanimation.animation
  - wlanimation.components.job
  - windline.components.basic
  - windline.cache_utils

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

vimPlugins.windline-nvim
<pre>  - windline.components.vim
  - windline.components.git
  - windline.component
  - windline.themes.init
  - windline.themes.wind
  - windline.themes.gruvbox
  - windline.helpers
  - windline.utils
  - windline
All lua modules were checked.

Require check failed for the following modules:
  - wlanimation
  - wlanimation.components.job
  - wlanimation.animation
  - windline.components.basic
  - windline.cache_utils

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

vimPlugins.windline-nvim
<pre>  - windline.components.vim
  - windline.components.git
  - windline.components.lsp
  - windline.component
  - windline.utils
  - windline.helpers
  - windline.themes.init
  - windline.themes.gruvbox
  - windline.themes.wind
All lua modules were checked.

Require check failed for the following modules:
  - wlanimation
  - wlanimation.animation
  - wlanimation.components.job
  - windline.cache_utils
  - windline.components.basic

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

vimPlugins.windline-nvim
<pre>  - windline.components.vim
  - windline.components.git
  - windline.components.lsp
  - windline.component
  - windline.utils
  - windline.helpers
  - windline.themes.init
  - windline.themes.gruvbox
  - windline.themes.wind
All lua modules were checked.

Require check failed for the following modules:
  - wlanimation
  - wlanimation.animation
  - wlanimation.components.job
  - windline.cache_utils
  - windline.components.basic

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
