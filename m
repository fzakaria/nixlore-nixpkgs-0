From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-09-08
Date: Wed, 10 Sep 2025 10:07:32 +0000
Message-ID: <441377.c3274249838@nixpkgs.nixlore.dev>
In-Reply-To: <441377@nixpkgs.nixlore.dev>
References: <441377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441377#issuecomment-3274249838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441377`
Commit: `bb27e4a38718850fff2f2dc73a3b687d78e0bf8a`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- luajitPackages.neotest
- vimPlugins.neotest
- vimPlugins.rustaceanvim

  :white_check_mark: 77 packages built:

- lua51Packages.fzf-lua
- lua51Packages.gitsigns-nvim
- lua51Packages.grug-far-nvim
- lua51Packages.lua-resty-jwt
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-openssl
- lua51Packages.lua-resty-session
- lua51Packages.lush-nvim
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.neotest
- lua51Packages.orgmode
- lua51Packages.rest-nvim
- lua51Packages.rustaceanvim
- lua51Packages.tiktoken_core
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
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
- lua53Packages.fzf-lua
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
- lua54Packages.fzf-lua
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
- luajitPackages.fzf-lua
- luajitPackages.gitsigns-nvim
- luajitPackages.grug-far-nvim
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-openssl
- luajitPackages.lua-resty-session
- luajitPackages.lush-nvim
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.orgmode
- luajitPackages.rest-nvim
- luajitPackages.rustaceanvim
- luajitPackages.tiktoken_core
- luarocks-packages-updater
- luarocks-packages-updater.dist
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.grug-far-nvim
- vimPlugins.lush-nvim
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.orgmode
- vimPlugins.rest-nvim
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

luajitPackages.neotest
<pre>            stack traceback:
            	...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function &lt;...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31&gt;

Success	||	integrated strategy opens attach window

Success: 	4
Failed : 	1
Errors : 	0
========================================
Tests Failed. Exit: 1

========================================
Testing: 	/build/source/tests/unit/client/events_spec.lua
Success	||	events processor emits event
Success	||	events processor emits events with arguments

Success: 	2
Failed : 	0
Errors : 	0
========================================	</pre>
