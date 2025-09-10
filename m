From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-09-08
Date: Wed, 10 Sep 2025 07:53:28 +0000
Message-ID: <441377.c3273765800@nixpkgs.nixlore.dev>
In-Reply-To: <441377@nixpkgs.nixlore.dev>
References: <441377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441377#issuecomment-3273765800
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441377`
Commit: `bb27e4a38718850fff2f2dc73a3b687d78e0bf8a`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- lua51Packages.fzf-lua
- lua51Packages.neotest
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- lua53Packages.fzf-lua
- lua54Packages.fzf-lua
- luajitPackages.fzf-lua
- vimPlugins.fzf-lua
- vimPlugins.vectorcode-nvim

  :white_check_mark: 72 packages built:

- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.lua-resty-jwt
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-openssl
- lua51Packages.lua-resty-session
- lua51Packages.lush-nvim
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.orgmode
- lua51Packages.rest-nvim
- lua51Packages.rustaceanvim
- lua51Packages.tiktoken_core
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.lua-resty-jwt (lua52Packages.lua-resty-jwt)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-openssl (lua52Packages.lua-resty-openssl)
- luaPackages.lua-resty-session (lua52Packages.lua-resty-session)
- luaPackages.lush-nvim (lua52Packages.lush-nvim)
- luaPackages.lze (lua52Packages.lze)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.rest-nvim (lua52Packages.rest-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- lua53Packages.grug-far-nvim
- lua53Packages.lua-resty-jwt
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-openssl
- lua53Packages.lua-resty-session
- lua53Packages.lush-nvim
- lua53Packages.lze
- lua53Packages.neotest
- lua53Packages.orgmode
- lua53Packages.rest-nvim
- lua53Packages.rustaceanvim
- lua53Packages.tiktoken_core
- lua54Packages.grug-far-nvim
- lua54Packages.lua-resty-jwt
- lua54Packages.lua-resty-openidc
- lua54Packages.lua-resty-openssl
- lua54Packages.lua-resty-session
- lua54Packages.lze
- lua54Packages.orgmode
- lua54Packages.rest-nvim
- lua54Packages.rustaceanvim
- lua54Packages.tiktoken_core
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-openssl
- luajitPackages.lua-resty-session
- luajitPackages.lush-nvim
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.neotest
- luajitPackages.orgmode
- luajitPackages.rest-nvim
- luajitPackages.rustaceanvim
- luajitPackages.tiktoken_core
- luarocks-packages-updater
- luarocks-packages-updater.dist
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lush-nvim
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.neotest
- vimPlugins.orgmode
- vimPlugins.rest-nvim
- vimPlugins.rustaceanvim

---

Error logs: `x86_64-linux`

lua51Packages.fzf-lua
<pre>  16|~
  17|~
  18|~
  19|~
  20|~
  21|~
  22|~
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/win_spec.lua:290

make: *** [Makefile:15: test] Error 1</pre>

lua51Packages.neotest
<pre>Success	||	neotest consumer - output_panel user forcefully closes the panel recreates terminal session if term channel is invalid
Success	||	neotest consumer - output_panel user forcefully closes the panel recreates panel buffer if it was closed
Success	||	neotest consumer - output_panel user forcefully closes the panel deletes panel buffer if it already exists with the same name

Success: 	3
Failed : 	0
Errors : 	0
========================================

========================================
Testing: 	/build/source/tests/unit/types/tree_spec.lua
Success	||	neotest tree parses lists
Success	||	neotest tree provides key access
Success	||	neotest tree iterates in order
Success	||	neotest tree iterates with predicate

Success: 	4
Failed : 	0
Errors : 	0
========================================	</pre>

luaPackages.fzf-lua
<pre>  16|~      │  1 MIT License
  17|~      │  2
  18|~      │  3 Copyright (c) 2021 iBhagwan                  │
  19|~      │  4                                              │
  20|~      │  5 Permission is hereby granted, free of charge,│
  21|~      │  6 of this software and associated documentation│
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,3           All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/files_spec.lua:174

make: *** [Makefile:15: test] Error 1</pre>

lua53Packages.fzf-lua
<pre>  16|│                                                              │
  17|│                                                              │
  18|│                                                              │
  19|│                                                              │
  20|│                                                              │
  21|│                                                              │
  22|│                                                              │
  23|╰──────────────────────────────────────────────────────────────╯
  24| &gt; fzf-lua  fzf_exec
  25|
  26|
  27|
  28|-- TERMINAL --
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/win_spec.lua:290

make: *** [Makefile:15: test] Error 1</pre>

lua54Packages.fzf-lua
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
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/files_spec.lua:203

make: *** [Makefile:15: test] Error 1</pre>

luajitPackages.fzf-lua
<pre>  16|~      │  1 [DEBUG] [mt] rg --column --line-number --no-h│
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
  28|-- TERMINAL --                                1,39          All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:210
    /build/source/lua/fzf-lua/test/helpers.lua:290
    /build/source/lua/fzf-lua/test/helpers.lua:501
    tests/grep_spec.lua:29

make: *** [Makefile:15: test] Error 1</pre>
