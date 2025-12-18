From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 20:24:23 +0000
Message-ID: <472119.rc2632521355@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632521355
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2646,13 +2646,13 @@ assertNoAdditions {
> [...]
> +      nvim-treesitter-legacy
>        none-ls-nvim
>      ];
>    };
>  
>    nvim-paredit = super.nvim-paredit.overrideAttrs {
> -    dependencies = with self; [ nvim-treesitter ];
> +    dependencies = with self; [ nvim-treesitter-legacy ];

Doesn't appear to depend on `nvim-treesitter`. Only see it used in a `tests/config.lua`
