From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: remove top-level aliases
Date: Sat, 19 Jul 2025 14:42:40 +0000
Message-ID: <426659.rc2217336539@nixpkgs.nixlore.dev>
In-Reply-To: <426659.patch.12c49aca94d4@nixpkgs.nixlore.dev>
References: <426659@nixpkgs.nixlore.dev> <426659.patch.12c49aca94d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426659#discussion_r2217336539
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1590,22 +1590,22 @@ mapAliases {
> [...]
> +  plv8 = throw "'cstore_fdw' has been removed. Use 'postgresqlPackages.plv8' instead."; # Added 2025-07-19
>    postcss-cli = throw "postcss-cli has been removed because it was broken"; # added 2025-03-24
> -  postgis = postgresqlPackages.postgis;
> +  postgis = throw "'cstore_fdw' has been removed. Use 'postgresqlPackages.postgis' instead."; # Added 2025-07-19
>    tex-match = throw "'tex-match' has been removed due to lack of maintenance upstream. Consider using 'hieroglyphic' instead"; # Added 2024-09-24
>    texinfo5 = throw "'texinfo5' has been removed from nixpkgs"; # Added 2024-09-10
> -  timescaledb = postgresqlPackages.timescaledb;
> +  timescaledb = throw "'cstore_fdw' has been removed. Use 'postgresqlPackages.timescaledb' instead."; # Added 2025-07-19

I think the search/replace didn't go as expected? Every attribute now claims that cstore_fdw has been removed.
