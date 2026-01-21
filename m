From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dissolve c3d2 team
Date: Wed, 21 Jan 2026 15:45:56 +0000
Message-ID: <478809.rc2713174169@nixpkgs.nixlore.dev>
In-Reply-To: <478809.rc2709664263@nixpkgs.nixlore.dev>
References: <478809@nixpkgs.nixlore.dev> <478809.rc2709664263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478809#discussion_r2713174169
X-GitHub-Login: SuperSandro2000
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

#482321
