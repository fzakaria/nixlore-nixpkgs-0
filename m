From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] superTuxKart: 1.4 -> 1.5
Date: Sun, 26 Oct 2025 21:02:27 +0000
Message-ID: <455861.rc2464110130@nixpkgs.nixlore.dev>
In-Reply-To: <455861.patch.4a9e4fafab94@nixpkgs.nixlore.dev>
References: <455861@nixpkgs.nixlore.dev> <455861.patch.4a9e4fafab94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455861#discussion_r2464110130
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superTuxKart/package.nix b/pkgs/by-name/su/superTuxKart/package.nix
> @@ -162,17 +147,19 @@ stdenv.mkDerivation rec {
> [...]
> -      Kart.
> +      Karts. Nitro. Action! SuperTuxKart is a 3D open-source arcade racer
> +      with a variety of characters, tracks, and modes to play.
> +      Our aim is to create a game that is more fun than realistic,
> +      and provide an enjoyable experience for all ages.
>      '';
>      homepage = "https://supertuxkart.net/";
>      license = lib.licenses.gpl2Plus;

It looks like the license has been updated at some point.
```suggestion
    license = lib.licenses.gpl3Plus;
```
