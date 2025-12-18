From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 19:37:01 +0000
Message-ID: <472119.rc2632400991@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632400991
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1514,7 +1514,7 @@ assertNoAdditions {
>    indent-tools-nvim = super.indent-tools-nvim.overrideAttrs {
>      dependencies = with self; [
>        arshlib-nvim
> -      nvim-treesitter
> +      nvim-treesitter-legacy

Doesn't even require `nvim-treesitter` but [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) needs its own `main` branch migration eventually. 

https://github.com/arsham/indent-tools.nvim
> This library supports [Neovim v0.7.0](https://github.com/neovim/neovim/releases/tag/v0.7.0) or newer.
> 
> This plugin depends are the following libraries. Please make sure to add them as dependencies in your package manager:
> 
>     [arshlib.nvim](https://github.com/arsham/arshlib.nvim)
>     (Optional) [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects)
> 
> The nvim-treesitter-textobjects is only used for repeatable jumps.
