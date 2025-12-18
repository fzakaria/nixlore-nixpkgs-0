From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 20:31:39 +0000
Message-ID: <472119.rc2632538092@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632538092
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2731,41 +2731,46 @@ assertNoAdditions {
> [...]
>    nvim-treesitter-refactor = super.nvim-treesitter-refactor.overrideAttrs {
> -    dependencies = [ self.nvim-treesitter ];
> +    dependencies = [ self.nvim-treesitter-legacy ];
>    };
>  
>    nvim-treesitter-sexp = super.nvim-treesitter-sexp.overrideAttrs {
> -    dependencies = [ self.nvim-treesitter ];
> +    dependencies = [ self.nvim-treesitter-legacy ];

Has not been updated to work with `main` https://github.com/PaterJason/nvim-treesitter-sexp/issues/15
