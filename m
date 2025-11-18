From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladeRF: fix `clang` build
Date: Tue, 18 Nov 2025 06:36:10 +0000
Message-ID: <462059.rc2536508178@nixpkgs.nixlore.dev>
In-Reply-To: <462059.rc2531508707@nixpkgs.nixlore.dev>
References: <462059@nixpkgs.nixlore.dev> <462059.rc2531508707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462059#discussion_r2536508178
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbladeRF/package.nix b/pkgs/by-name/li/libbladeRF/package.nix
> @@ -26,6 +27,15 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # fix clang build: https://github.com/Nuand/bladeRF/pull/1045
> +    (fetchpatch {

Copied the patch.
