From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] z-library: init at 2.4.3
Date: Sat, 26 Jul 2025 21:29:14 +0000
Message-ID: <428181.rc2233274043@nixpkgs.nixlore.dev>
In-Reply-To: <428181.rc2229854483@nixpkgs.nixlore.dev>
References: <428181@nixpkgs.nixlore.dev> <428181.rc2229854483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428181#discussion_r2233274043
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/z-library/package.nix b/pkgs/by-name/so/z-library/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  stdenv,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "z-library";
> +  version = "2.4.3";
> +
> +  src = fetchurl {
> +    url = "https://s3proxy.cdn-zlib.sk/te_public_files/soft/linux/zlibrary-setup-latest.deb";

This suggestion is important and not addressed.
