From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: enable strictDeps
Date: Wed, 07 Jan 2026 17:12:23 +0000
Message-ID: <477782.c3719881527@nixpkgs.nixlore.dev>
In-Reply-To: <477782@nixpkgs.nixlore.dev>
References: <477782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477782#issuecomment-3719881527
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`neovim-unwrapped` fails on darwin](https://gist.github.com/PerchunPak/56b5edb82cb4cd71be1b07e7a3a2ce08), other platforms:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477782`
Commit: `eb118657bc73300bec2ea3122ec7554ea06ffd93`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- vimPlugins.coc-sumneko-lua fails on master
- vimPlugins.vim-clap fails on master

  :white_check_mark: 557 packages built:

    truncated

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- lua54Packages.neotest
- lua54Packages.papis-nvim
- lua54Packages.sqlite
- vimPlugins.one-nvim
- vimPlugins.vim-markdown-composer

  :x: 6 packages failed to build:

- vimPlugins.coc-sumneko-lua fails on master
- vimPlugins.codewindow-nvim fails on master
- vimPlugins.go-nvim https://github.com/NixOS/nixpkgs/pull/477519
- vimPlugins.iswap-nvim fails on master
- vimPlugins.leap-ast-nvim fails on master
- vimPlugins.vim-clap fails on master

  :white_check_mark: 2332 packages built:

    truncated
