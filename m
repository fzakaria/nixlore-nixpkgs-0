From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {gcc9,gcc10,gcc11,gcc12}: drop
Date: Wed, 20 Aug 2025 10:29:59 +0000
Message-ID: <435019.rc2287726189@nixpkgs.nixlore.dev>
In-Reply-To: <435019.patch.f3186c59589c@nixpkgs.nixlore.dev>
References: <435019@nixpkgs.nixlore.dev> <435019.patch.f3186c59589c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435019#discussion_r2287726189
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1642,6 +1665,9 @@ mapAliases {
>    tex-match = throw "'tex-match' has been removed due to lack of maintenance upstream. Consider using 'hieroglyphic' instead"; # Added 2024-09-24
>    texinfo5 = throw "'texinfo5' has been removed from nixpkgs"; # Added 2024-09-10
>    timescaledb = throw "'timescaledb' has been removed. Use 'postgresqlPackages.timescaledb' instead."; # Added 2025-07-19
> +  titanion = throw "titanion has been removed from Nixpkgs, as it depends on GDC which was removed"; # Added 2025-08-08
> +  torus-trooper = throw "torus-trooper has been removed from Nixpkgs, as it depends on GDC which was removed"; # Added 2025-08-08
> +  tumiki-fighters = throw "tumiki-fighters has been removed from Nixpkgs, as it depends on GDC which was removed"; # Added 2025-08-08

oof that's a shame, I love those games. I'll try to do something about it
