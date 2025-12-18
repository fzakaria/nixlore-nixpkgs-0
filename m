From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 20:25:20 +0000
Message-ID: <472119.rc2632523733@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632523733
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2676,7 +2676,7 @@ assertNoAdditions {
>    nvim-surround = super.nvim-surround.overrideAttrs {
>      checkInputs = [
>        # Optional treesitter integration
> -      self.nvim-treesitter
> +      self.nvim-treesitter-legacy

Doesn't actually depend on `nvim-treesitter`

https://github.com/kylechui/nvim-surround
> 
> Requirements
> 
>     [Neovim 0.8+](https://github.com/neovim/neovim/releases)
>     [Recommended] If [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects) is installed, then Tree-sitter text-objects can be used to define surrounds, simplifying configuration
