From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 19:48:09 +0000
Message-ID: <472119.rc2632429098@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632429098
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1658,7 +1658,7 @@ assertNoAdditions {
>    leap-ast-nvim = super.leap-ast-nvim.overrideAttrs {
>      dependencies = with self; [
>        leap-nvim
> -      nvim-treesitter
> +      nvim-treesitter-legacy

https://github.com/ggandor/leap-ast.nvim hasn't been updated in 3 years and isn't compatible (ts_utils doesn't exist in main)

> Requirements
> 
>     Neovim >= 0.7.0
>     [leap.nvim](https://github.com/ggandor/leap.nvim)
>     [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) (This dependency is only temporary; it will not be necessary in the future.)
