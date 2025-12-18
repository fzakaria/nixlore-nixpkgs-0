From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 20:37:07 +0000
Message-ID: <472119.rc2632551235@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632551235
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3994,7 +3999,7 @@ assertNoAdditions {
>  
>    vim-illuminate = super.vim-illuminate.overrideAttrs {
>      # Optional treesitter integration
> -    checkInputs = [ self.nvim-treesitter ];
> +    checkInputs = [ self.nvim-treesitter-legacy ];

Plugin has NOT been updated to work with `main` https://github.com/RRethy/vim-illuminate/issues/247
