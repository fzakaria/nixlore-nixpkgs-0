From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdo: 2.5.1 -> 2.6.0
Date: Sat, 18 Apr 2026 16:24:34 +0000
Message-ID: <503418.rc3105471816@nixpkgs.nixlore.dev>
In-Reply-To: <503418.patch.510109d2b32f@nixpkgs.nixlore.dev>
References: <503418@nixpkgs.nixlore.dev> <503418.patch.510109d2b32f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503418#discussion_r3105471816
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdo/package.nix b/pkgs/by-name/cd/cdo/package.nix
> @@ -17,11 +17,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "cdo";
> -  version = "2.5.1";
> +  version = "2.6.0";
>  
>    src = fetchurl {
>      url = "https://code.mpimet.mpg.de/attachments/download/29864/cdo-${finalAttrs.version}.tar.gz";

Your URL is 404'ing. Maybe link to the internet archive?
