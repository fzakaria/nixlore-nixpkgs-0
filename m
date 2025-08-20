From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {gcc9,gcc10,gcc11,gcc12}: drop
Date: Wed, 20 Aug 2025 12:04:56 +0000
Message-ID: <435019.rc2287955419@nixpkgs.nixlore.dev>
In-Reply-To: <435019.rc2287726189@nixpkgs.nixlore.dev>
References: <435019@nixpkgs.nixlore.dev> <435019.rc2287726189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435019#discussion_r2287955419
X-GitHub-Login: emilazy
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

Yeah, they look very cool. I’d like to be able to keep them. I did try a bit, but the build system seemed to assume GDC pretty strongly. It’s possible that it’ll build with LDC or DMD with some build system tweaking, though I’m not sure if it’s D 1 or D 2 or what. Trying to bootstrap modern GDC with DMD or a distro binary would be another option, but sounds significantly more complicated, and I’m not sure if the former is even possible.
