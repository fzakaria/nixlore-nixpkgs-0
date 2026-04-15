From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 22:26:27 +0000
Message-ID: <510357.rc3089754649@nixpkgs.nixlore.dev>
In-Reply-To: <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3089754649
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -6436,12 +6436,12 @@ final: prev: {
> [...]
> +    version = "0.1-unstable-2026-04-10";
>      src = fetchFromGitHub {
>        owner = "ray-x";
>        repo = "guihua.lua";
> -      rev = "c4f1b5ee1a66dbcef0b2c5ee26e42b9757684f61";
> -      hash = "sha256-rl2Tp9ykVwNHldYQIwtIjgWx1RVFeYe4Feyhdf2bK34=";
> +      rev = "d178056728548ed8a99cce94de47b7500bd6889a";
> +      hash = "sha256-GkSUwoDHFu615eTRaN2hjZJPxWe+77JqO8mEJ2YsIgw=";

```
vimplugin-guihua.lua-0.1-unstable> Attempting to require module: guihua.ts_obsolete.highlight
vimplugin-guihua.lua-0.1-unstable> Error in pre-vimrc command line:
vimplugin-guihua.lua-0.1-unstable> E5108: Lua: module 'vim.treesitter._highlight' not found:
vimplugin-guihua.lua-0.1-unstable> 	no field package.preload['vim.treesitter._highlight']
vimplugin-guihua.lua-0.1-unstable> 	no file './vim/treesitter/_highlight.lua'
vimplugin-guihua.lua-0.1-unstable> 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/share/luajit-2.1/vim/treesitter/_highlight.lua'
vimplugin-guihua.lua-0.1-unstable> 	no file '/usr/local/share/lua/5.1/vim/treesitter/_highlight.lua'
vimplugin-guihua.lua-0.1-unstable> 	no file '/usr/local/share/lua/5.1/vim/treesitter/_highlight/init.lua'
vimplugin-guihua.lua-0.1-unstable> 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/share/lua/5.1/vim/treesitter/_highlight.lua'
vimplugin-guihua.lua-0.1-unstable> 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/share/lua/5.1/vim/treesitter/_highlight/init.lua'
vimplugin-guihua.lua-0.1-unstable> 	no file './vim/treesitter/_highlight.so'
vimplugin-guihua.lua-0.1-unstable> 	no file '/usr/local/lib/lua/5.1/vim/treesitter/_highlight.so'
vimplugin-guihua.lua-0.1-unstable> 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/lib/lua/5.1/vim/treesitter/_highlight.so'
vimplugin-guihua.lua-0.1-unstable> 	no file '/usr/local/lib/lua/5.1/loadall.so'
vimplugin-guihua.lua-0.1-unstable> 	no file './vim.so'
vimplugin-guihua.lua-0.1-unstable> 	no file '/usr/local/lib/lua/5.1/vim.so'
vimplugin-guihua.lua-0.1-unstable> 	no file '/nix/store/qizgipggv1s7j0v7y7qrxk2llx0chn2j-luajit-2.1.1741730670/lib/lua/5.1/vim.so'
vimplugin-guihua.lua-0.1-unstable> 	no file '/usr/local/lib/lua/5.1/loadall.so'
vimplugin-guihua.lua-0.1-unstable> stack traceback:
vimplugin-guihua.lua-0.1-unstable> 	[C]: at 0x01031992c0
vimplugin-guihua.lua-0.1-unstable> 	[C]: in function 'require'
vimplugin-guihua.lua-0.1-unstable> 	[string ":lua"]:1: in main chunk
vimplugin-guihua.lua-0.1-unstable> Entering Ex mode.  Type "visual" to go to Normal mode.
vimplugin-guihua.lua-0.1-unstable> :Failed to require module: guihua.ts_obsolete.highlight
```
