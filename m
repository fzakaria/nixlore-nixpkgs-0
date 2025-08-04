From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.65.0 -> 0.65.1
Date: Mon, 04 Aug 2025 20:52:13 +0000
Message-ID: <431011.c3152377691@nixpkgs.nixlore.dev>
In-Reply-To: <431011@nixpkgs.nixlore.dev>
References: <431011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431011#issuecomment-3152377691
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431011`
Commit: `a6ec8ba86f84beba6e2ff9f84300afd1662f1fc9`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- lua51Packages.fzf-lua
- lua53Packages.fzf-lua
- luajitPackages.fzf-lua
- vimPlugins.CopilotChat-nvim
- vimPlugins.advanced-git-search-nvim
- vimPlugins.codecompanion-history-nvim
- vimPlugins.codecompanion-nvim
- vimPlugins.easy-dotnet-nvim
- vimPlugins.fzf-lua
- vimPlugins.himalaya-vim
- vimPlugins.nvim-neoclip-lua
- vimPlugins.nvim-notify
- vimPlugins.obsidian-nvim
- vimPlugins.octo-nvim
- vimPlugins.solarized-osaka-nvim
- vimPlugins.tokyonight-nvim
- vimPlugins.vectorcode-nvim
- vimPlugins.zk-nvim

  :white_check_mark: 79 packages built:

- adl
- ani-cli
- ani-skip
- arsenal
- arsenal.dist
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- clerk
- dra-cla
- felix-fm
- fishPlugins.fzf-fish
- fontpreview
- fzf
- fzf-git-sh
- fzf-zsh
- fzf.man
- gh-f
- gh-notify
- git-smash
- git-toolbelt
- hyprpanel
- jj-fzf
- jq-zsh-plugin
- kakounePlugins.fzf-kak
- kns
- license-cli
- lua52Packages.fzf-lua
- lua54Packages.fzf-lua
- lunarvim
- mov-cli
- mov-cli.dist
- mycli
- mycli.dist
- navi
- ocamlPackages.fzf
- ocamlPackages.magic-trace
- python312Packages.iterfzf
- python312Packages.iterfzf.dist
- python312Packages.pyfzf
- python312Packages.pyfzf.dist
- python312Packages.spyder
- python312Packages.spyder.dist
- python312Packages.typer-shell
- python312Packages.typer-shell.dist
- python313Packages.iterfzf
- python313Packages.iterfzf.dist
- python313Packages.pyfzf
- python313Packages.pyfzf.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python313Packages.typer-shell
- python313Packages.typer-shell.dist
- ripgrep-all
- spacevim
- sway-launcher-desktop
- sysz
- tmuxPlugins.extrakto
- tmuxPlugins.fuzzback
- tmuxPlugins.pass
- tmuxPlugins.session-wizard
- tmuxPlugins.t-smart-tmux-session-manager
- tmuxPlugins.tmux-fzf
- tmuxPlugins.tmux-sessionx
- ugit
- unipicker
- vimPlugins.fzf-hoogle-vim
- vimPlugins.fzf-vim
- vimPlugins.fzfWrapper
- vimPlugins.telescope-zoxide
- vimPlugins.vim-fzf-coauthorship
- vimPlugins.vim-zettel
- vimPlugins.zoxide-vim
- wikiman
- wtwitch
- xmloscopy
- yazi
- ytfzf
- zoxide
- zsh-forgit

---

Error logs: `x86_64-linux`

lua51Packages.fzf-lua
<pre>  16|~      │                                                 │
  17|~      │                                                 │
  18|~      │                                                 │
  19|~      │                                                 │
  20|~      │                                                 │
  21|~      │                                                 │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/files_spec.lua:159

make: *** [Makefile:15: test] Error 1</pre>

lua53Packages.fzf-lua
<pre>  16|~      │                                                 │
  17|~      │                                                 │
  18|~      │                                                 │
  19|~      │                                                 │
  20|~      │                                                 │
  21|~      │                                                 │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:268
    /build/source/lua/fzf-lua/test/helpers.lua:483
    tests/files_spec.lua:27

make: *** [Makefile:15: test] Error 1</pre>
