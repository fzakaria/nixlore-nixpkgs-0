From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: 0.1.2 -> 0.2.3
Date: Wed, 26 Aug 2026 19:54:42 +0000
Message-ID: <556691.c5430368224@nixpkgs.nixlore.dev>
In-Reply-To: <556691@nixpkgs.nixlore.dev>
References: <556691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556691#issuecomment-5430368224
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Attempting to require module: avante.sidebar
Error in pre-vimrc command line..script /nix/store/9639vsac8win3y2wsj8g4k8xz19hmi57-vimplugin-avante.nvim-0.2.0/plugin/avante.lua:
E5113: Lua chunk: ...RequireCheckHook/opt/testPlugin/lua/avante/utils/log.lua:73: avante.nvim: Invalid log level: 3
stack traceback:
        [C]: in function 'assert'
        ...RequireCheckHook/opt/testPlugin/lua/avante/utils/log.lua:73: in function 'set_level'
        ...RequireCheckHook/opt/testPlugin/lua/avante/utils/log.lua:109: in main chunk
        [C]: in function 'require'
        ...equireCheckHook/opt/testPlugin/lua/avante/utils/init.lua:9: in main chunk
        [C]: in function 'require'
        ...vimRequireCheckHook/opt/testPlugin/lua/avante/config.lua:192: in main chunk
        [C]: in function 'require'
        ...8xz19hmi57-vimplugin-avante.nvim-0.2.0/plugin/avante.lua:16: in main chunk
Error in pre-vimrc command line:
E5108: Lua: ...reCheckHook/opt/testPlugin/lua/avante/providers/init.lua:24: loop or previous error loading module 'avante.config'
stack traceback:
        [C]: in function 'require'
        ...reCheckHook/opt/testPlugin/lua/avante/providers/init.lua:24: in main chunk
        [C]: in function 'require'
        ...imRequireCheckHook/opt/testPlugin/lua/avante/sidebar.lua:77: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
:Failed to require module: avante.sidebar
```
