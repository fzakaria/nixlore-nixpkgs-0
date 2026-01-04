From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 14:41:07 +0000
Message-ID: <476644.rc2659712047@nixpkgs.nixlore.dev>
In-Reply-To: <476644.rc2659705053@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev> <476644.rc2659705053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#discussion_r2659712047
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
> @@ -55,7 +56,13 @@ buildPythonPackage {
> [...]
>  
> -  patches = [ ./dont-compile-frontend.patch ];
> +  patches = [
> +    ./dont-compile-frontend.patch
> +    (fetchpatch2 {
> +      url = "https://github.com/beancount/fava/pull/2176/commits/a4e3eb624b989edf89f3eccbda8560b7ebeeffec.patch?full_index=1";
> +      hash = "sha256-hkyT+jMhAvyTMIMPSKodhjpozY4tGoFbKJnmF1SG17o=";
> +    })

Done
