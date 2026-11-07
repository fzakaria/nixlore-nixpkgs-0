From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: 2.14.3 -> 2.15.0, adopt
Date: Sat, 07 Nov 2026 14:07:18 +0000
Message-ID: <583279.rc4502055600@nixpkgs.nixlore.dev>
In-Reply-To: <583279.patch.11fe1f9a267c@nixpkgs.nixlore.dev>
References: <583279@nixpkgs.nixlore.dev> <583279.patch.11fe1f9a267c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583279#discussion_r4502055600
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
> @@ -196,6 +143,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2Plus; # or the FreeType License (BSD + advertising clause)
>      platforms = lib.platforms.all;
>      pkgConfigModules = [ "freetype2" ];
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ tmarkus ];

```suggestion
    maintainers = with lib.maintainers; [ tmarkus ];
    teams = [ lib.teams.freedesktop ];
```

Mind also adding the freedesktop team while we are at it?
