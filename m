From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artix-games-launcher: init at 2.20
Date: Tue, 30 Sep 2025 23:12:07 +0000
Message-ID: <437315.rc2393028440@nixpkgs.nixlore.dev>
In-Reply-To: <437315.patch.0eabec273360@nixpkgs.nixlore.dev>
References: <437315@nixpkgs.nixlore.dev> <437315.patch.0eabec273360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437315#discussion_r2393028440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artix-games-launcher/package.nix b/pkgs/by-name/ar/artix-games-launcher/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  fetchurl,
> +  lib,
> +}:
> +let
> +  pname = "artix-games-launcher";
> +  version = "2.20";
> +  src = fetchurl {
> +    url = "https://launch.artix.com/latest/Artix_Games_Launcher-x86_64.AppImage";

This needs to go through web.archive.org.
