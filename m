From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-bjnp: set license to gpl2Plus
Date: Fri, 25 Sep 2026 12:01:42 +0000
Message-ID: <556689.rc4104280005@nixpkgs.nixlore.dev>
In-Reply-To: <556689.rc3865124633@nixpkgs.nixlore.dev>
References: <556689@nixpkgs.nixlore.dev> <556689.rc3865124633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556689#discussion_r4104280005
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-bjnp/package.nix b/pkgs/by-name/cu/cups-bjnp/package.nix
> @@ -39,5 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      homepage = "http://cups-bjnp.sourceforge.net";
>      platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2Only;

I agree
