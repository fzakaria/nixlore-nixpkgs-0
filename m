From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dissolve c3d2 team
Date: Tue, 20 Jan 2026 18:50:35 +0000
Message-ID: <478809.rc2709664263@nixpkgs.nixlore.dev>
In-Reply-To: <478809.patch.c5478461d835@nixpkgs.nixlore.dev>
References: <478809@nixpkgs.nixlore.dev> <478809.patch.c5478461d835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478809#discussion_r2709664263
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediawiki/package.nix b/pkgs/by-name/me/mediawiki/package.nix
> @@ -40,6 +40,6 @@ stdenvNoCC.mkDerivation rec {
>      license = lib.licenses.gpl2Plus;
>      homepage = "https://www.mediawiki.org/";
>      platforms = lib.platforms.all;
> -    teams = [ lib.teams.c3d2 ];
> +    teams = with lib.maintainers; [ SuperSandro2000 ];

This breaks [online search for this package](https://search.nixos.org/packages?channel=unstable&query=mediawiki)

https://github.com/user-attachments/assets/77e8666e-76fe-4c85-ab94-260bc1d462e7
