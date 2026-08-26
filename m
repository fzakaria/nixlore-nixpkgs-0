From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-bjnp: set license to gpl2Plus
Date: Wed, 26 Aug 2026 17:24:27 +0000
Message-ID: <556689.rc3865124633@nixpkgs.nixlore.dev>
In-Reply-To: <556689.patch.9c6dcc005d0e@nixpkgs.nixlore.dev>
References: <556689@nixpkgs.nixlore.dev> <556689.patch.9c6dcc005d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556689#discussion_r3865124633
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-bjnp/package.nix b/pkgs/by-name/cu/cups-bjnp/package.nix
> @@ -39,5 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      homepage = "http://cups-bjnp.sourceforge.net";
>      platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2Only;

```suggestion
    license = lib.licenses.gpl2Plus;
```
From the [project page](https://sourceforge.net/projects/cups-bjnp/):
>Version 2.0.1 is now released under GPLv2 or later to be compatible with the changed cups license. No other changes.
