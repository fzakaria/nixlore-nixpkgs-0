From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 19:06:13 +0000
Message-ID: <472119.rc2632318347@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632318347
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1433,7 +1433,7 @@ assertNoAdditions {
>    };
>  
>    haskell-scope-highlighting-nvim = super.haskell-scope-highlighting-nvim.overrideAttrs {
> -    dependencies = [ self.nvim-treesitter ];
> +    dependencies = [ self.nvim-treesitter-legacy ];

https://github.com/kiyoon/haskell-scope-highlighting.nvim
> Requirements:
> 
>     Neovim 0.10+
>     Haskell tree-sitter parser installed. (Usually done via nvim-treesitter)
>         nvim-treesitter is no longer a hard dependency. You can also use the main branch of nvim-treesitter.
>
