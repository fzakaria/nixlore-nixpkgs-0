From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Some CMake v4 fixes
Date: Thu, 25 Sep 2025 15:55:01 +0000
Message-ID: <444660.rc2379628324@nixpkgs.nixlore.dev>
In-Reply-To: <444660.patch.0693b8d33457@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev> <444660.patch.0693b8d33457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660#discussion_r2379628324
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cx/cxxopts/package.nix b/pkgs/by-name/cx/cxxopts/package.nix
> @@ -8,15 +8,15 @@
>    enableUnicodeHelp ? true,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "cxxopts";
> -  version = "3.2.1";
> +  version = "3.3.1";

a reference to the release notes in the commit message would be nice...

https://github.com/jarro2783/cxxopts/releases/tag/v3.3.1

Notable changes here:
- gcc 15 compat
- cmake 4 compat
