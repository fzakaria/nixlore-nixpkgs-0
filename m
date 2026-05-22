From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maculay2+dependencies: add meta.platforms
Date: Fri, 22 May 2026 11:49:53 +0000
Message-ID: <522728.rc3288130950@nixpkgs.nixlore.dev>
In-Reply-To: <522728.rc3284865598@nixpkgs.nixlore.dev>
References: <522728@nixpkgs.nixlore.dev> <522728.rc3284865598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522728#discussion_r3288130950
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
> @@ -65,5 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/Macaulay2/frobby";
>      license = lib.licenses.gpl2Plus;
>      maintainers = with lib.maintainers; [ coolcuber ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

TIL nix runs on Cygwin
