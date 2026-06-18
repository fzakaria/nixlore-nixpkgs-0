From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AriaNg: fix build failure
Date: Thu, 18 Jun 2026 18:02:10 +0000
Message-ID: <529998.rc3437937332@nixpkgs.nixlore.dev>
In-Reply-To: <529998.rc3437933598@nixpkgs.nixlore.dev>
References: <529998@nixpkgs.nixlore.dev> <529998.rc3437933598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529998#discussion_r3437937332
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ariang/package.nix b/pkgs/by-name/ar/ariang/package.nix
> @@ -19,7 +19,11 @@ buildNpmPackage rec {
>      hash = "sha256-u4MnjGMvnnb9EGHwK2QYpW7cuX1e1+6z2/1X1baR8iA=";
>    };
>  
> -  npmDepsHash = "sha256-kxoSEdM8H7M9s6U2dtCdfuvqVROEk35jAkO7MgyVVRg=";
> +  patches = [
> +    ./0001-fix-update-lockfile.patch # https://github.com/mayswind/AriaNg/pull/826

I wasn't aware that the patch is this huge.
