From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot: Add info output + add myself as maintainer
Date: Thu, 10 Dec 2026 12:02:16 +0000
Message-ID: <487343.rc4871955891@nixpkgs.nixlore.dev>
In-Reply-To: <487343.rc4871645905@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev> <487343.rc4871645905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343#discussion_r4871955891
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
> @@ -121,12 +128,17 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  installTargets = [
> +    "install"
> +    "install-info"

If you don't want to build the documentation in cross compile, I suggest adding a toggle among the top-level parameters to control it.
