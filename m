From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: move icon to spec-compliant location
Date: Fri, 20 Feb 2026 15:50:16 +0000
Message-ID: <491957.rc2833871311@nixpkgs.nixlore.dev>
In-Reply-To: <491957.rc2832988819@nixpkgs.nixlore.dev>
References: <491957@nixpkgs.nixlore.dev> <491957.rc2832988819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491957#discussion_r2833871311
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ln -s "$out/${systemDir}/ut-bin" "$out/bin/ut1999"
>        ln -s "$out/${systemDir}/ucc-bin" "$out/bin/ut1999-ucc"
>  
> -      install -D "${./ut1999.svg}" "$out/share/pixmaps/ut1999.svg"
> +      install -D "${./ut1999.svg}" "$out/share/icons/hicolor/scalable/ut1999.svg"

it was not! thanks for catching it, oops
