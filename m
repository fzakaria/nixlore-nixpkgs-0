From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: switch to finalAttrs pattern #1
Date: Sat, 14 Feb 2026 14:13:59 +0000
Message-ID: <481410.rc2807531191@nixpkgs.nixlore.dev>
In-Reply-To: <481410.rc2702684718@nixpkgs.nixlore.dev>
References: <481410@nixpkgs.nixlore.dev> <481410.rc2702684718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481410#discussion_r2807531191
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acpilight/package.nix b/pkgs/by-name/ac/acpilight/package.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>      substituteInPlace Makefile --replace udevadm true
>    '';
>  
> -  buildInputs = [ pyenv ];
> +  buildInputs = [ finalAttrs.pyenv ];

False positive: https://github.com/guylamar2006/nixpkgs/blob/63eb23475e1bea33ddb27a53502fbdd07de48466/pkgs/by-name/ac/acpilight/package.nix#L20
