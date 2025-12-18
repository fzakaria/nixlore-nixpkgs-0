From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 18:10:24 +0000
Message-ID: <472119.rc2632072031@nixpkgs.nixlore.dev>
In-Reply-To: <472119.r3594294569@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.r3594294569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632072031
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -11972,6 +11972,19 @@ final: prev: {
> [...]
> +      repo = "nvim-treesitter";
> +      rev = "42fc28ba918343ebfd5565147a42a26580579482";
> +      hash = "sha256-CVs9FTdg3oKtRjz2YqwkMr0W5qYLGfVyxyhE3qnGYbI=";
> +    };
> +    meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
> +    meta.hydraPlatforms = [ ];
> +  };
> +

This shouldn't be in generated, it should be a non-generated temporary implementation. Generated is for plugins that will be updated via the updater, this branch is unsupported/unmaintained upstream.
