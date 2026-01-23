From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.wildfire-nvim: init at 0-unstable-2025-10-14
Date: Fri, 23 Jan 2026 14:23:57 +0000
Message-ID: <483080.rc2721411917@nixpkgs.nixlore.dev>
In-Reply-To: <483080.rc2721388958@nixpkgs.nixlore.dev>
References: <483080@nixpkgs.nixlore.dev> <483080.rc2721388958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483080#discussion_r2721411917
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

oh, good catch
I messed up splitting my commit, since the vim plugin updater changed an unrelated plugin for a whatever reason.
