From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: add macOS app bundles
Date: Fri, 04 Sep 2026 20:57:19 +0000
Message-ID: <522055.rc3937836671@nixpkgs.nixlore.dev>
In-Reply-To: <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
References: <522055@nixpkgs.nixlore.dev> <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522055#discussion_r3937836671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -24,10 +25,6 @@ let
> [...]
>      version = "1.08.20190120";
>  
> -    src = fetchurl {
> -      url = "mirror://gnu/freedink/freedink-data-${finalAttrs.version}.tar.gz";
> -      hash = "sha256-cV9EdzsFtzqeybYrDhUvPygb4aFRL7qqOGF22pTP+50=";
> -    };
>  
>      prePatch = "substituteInPlace Makefile --replace-fail /usr/local $out";

That should be postPatch
