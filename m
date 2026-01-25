From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Sun, 25 Jan 2026 20:41:30 +0000
Message-ID: <481464.c3797209854@nixpkgs.nixlore.dev>
In-Reply-To: <481464@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#issuecomment-3797209854
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481464`
Commit: `e1e2f27c78a0b117726780ccb5eda09f88868328`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-dev-nvim
- vimPlugins.rocks-git-nvim
- vimPlugins.rocks-nvim

  :white_check_mark: 116 packages built:

- lua51Packages.argparse
- lua51Packages.cyan
- lua51Packages.fzy
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.llscheck
- lua51Packages.luacheck
- lua51Packages.lualine-nvim
- lua51Packages.luaprompt
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.moonscript
- lua51Packages.neorg
- lua51Packages.neorg-interim-ls
- lua51Packages.neotest
- lua51Packages.nvim-nio
- lua51Packages.papis-nvim
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.sqlite
- lua51Packages.teal-language-server
- lua51Packages.tl
- luaPackages.argparse (lua52Packages.argparse)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.fzy (lua52Packages.fzy)
- luaPackages.llscheck (lua52Packages.llscheck)
- luaPackages.luacheck (lua52Packages.luacheck)
- luaPackages.luaprompt (lua52Packages.luaprompt)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.sqlite (lua52Packages.sqlite)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- luaPackages.tl (lua52Packages.tl)
- lua53Packages.argparse
- lua53Packages.cyan
- lua53Packages.fzy
- lua53Packages.llscheck
- lua53Packages.luacheck
- lua53Packages.luaprompt
- lua53Packages.moonscript
- lua53Packages.neotest
- lua53Packages.papis-nvim
- lua53Packages.sofa
- lua53Packages.sqlite
- lua53Packages.teal-language-server
- lua53Packages.tl
- lua54Packages.argparse
- lua54Packages.cyan
- lua54Packages.fzy
- lua54Packages.llscheck
- lua54Packages.luacheck
- lua54Packages.luaprompt
- lua54Packages.moonscript
- lua54Packages.sofa
- lua54Packages.teal-language-server
- lua54Packages.tl
- luajitPackages.argparse
- luajitPackages.cyan
- luajitPackages.fzy
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.llscheck
- luajitPackages.luacheck
- luajitPackages.lualine-nvim
- luajitPackages.luaprompt
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.moonscript
- luajitPackages.neorg
- luajitPackages.neorg-interim-ls
- luajitPackages.neotest
- luajitPackages.nvim-nio
- luajitPackages.papis-nvim
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sofa
- luajitPackages.sqlite
- luajitPackages.teal-language-server
- luajitPackages.tl
- mpvScripts.mpv-webm
- nelua
- sile
- sile.dev
- sile.doc
- sile.man
- tests.writers.simple.luaNoLibs
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neorg-interim-ls
- vimPlugins.neotest
- vimPlugins.nvim-nio
- vimPlugins.papis-nvim
- vimPlugins.rest-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim

---

Error logs: `x86_64-linux`

luajitPackages.rocks-nvim
<pre>Error → ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua @ 66
Rocks pin/unpin pin/unpin plugin with only version
...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
The coroutine failed with this message:
spec/operations/pin_commands_spec.lua:31: Expected objects to be the same.
Passed in:
(table: 0x7ffff535e720) {
 *[1] = &#x27;rocks.nvim&#x27; }
Expected:
(table: 0x7ffff535e8b0) { }
stack traceback:
	[C]: in function &#x27;throw&#x27;
	...i-luajit2.1-busted-2.3.0-1/share/lua/5.1/busted/core.lua:149: in function &#x27;error&#x27;
	...it2.1-luassert-1.9.0-1/share/lua/5.1/luassert/assert.lua:51: in function &#x27;same&#x27;
	spec/operations/pin_commands_spec.lua:31: in function &lt;spec/operations/pin_commands_spec.lua:26&gt;

stack traceback:
	...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function &lt;...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31&gt;

E5113: Error while calling lua chunk: [NULL]</pre>
