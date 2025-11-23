From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: modernize, add self as maintainer
Date: Sun, 23 Nov 2025 01:37:10 +0000
Message-ID: <458321.rc2553686190@nixpkgs.nixlore.dev>
In-Reply-To: <458321.patch.15dd5f4aa53b@nixpkgs.nixlore.dev>
References: <458321@nixpkgs.nixlore.dev> <458321.patch.15dd5f4aa53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458321#discussion_r2553686190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminus_font/package.nix b/pkgs/by-name/te/terminus_font/package.nix
> @@ -7,13 +7,13 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "terminus-font";
>    version = "4.49.1";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/project/${pname}/${pname}-${lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
> -    sha256 = "0yggffiplk22lgqklfmd2c0rw8gwchynjh5kz4bz8yv2h6vw2qfr";
> +    url = "mirror://sourceforge/project/${finalAttrs.pname}/${finalAttrs.pname}-${lib.versions.majorMinor finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

same
