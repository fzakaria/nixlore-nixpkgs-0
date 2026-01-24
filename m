From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.wildfire-nvim: init at 0-unstable-2025-10-14
Date: Sat, 24 Jan 2026 10:35:40 +0000
Message-ID: <483080.rc2724025148@nixpkgs.nixlore.dev>
In-Reply-To: <483080.rc2721388958@nixpkgs.nixlore.dev>
References: <483080@nixpkgs.nixlore.dev> <483080.rc2721388958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483080#discussion_r2724025148
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -22805,6 +22805,19 @@ final: prev: {
> [...]
> +      repo = "wildfire.nvim";
> +      rev = "918a1873c2b8010baa034f373cf28c53ce4f038f";
> +      hash = "sha256-HGNBUuUFtZU9ozFsM0X5QadfnK+cEiosQfnnrI6bdtI=";
> +    };
> +    meta.homepage = "https://github.com/SUSTech-data/wildfire.nvim/";
> +    meta.hydraPlatforms = [ ];
> +  };
> +

The one I fixed in https://github.com/NixOS/nixpkgs/pull/483179
