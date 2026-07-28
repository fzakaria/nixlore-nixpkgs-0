From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bqplot: 0.12.46 -> 0.13.1
Date: Tue, 28 Jul 2026 13:40:01 +0000
Message-ID: <519230.rc3665979910@nixpkgs.nixlore.dev>
In-Reply-To: <519230.rc3665971833@nixpkgs.nixlore.dev>
References: <519230@nixpkgs.nixlore.dev> <519230.rc3665971833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519230#discussion_r3665979910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bqplot/default.nix b/pkgs/development/python-modules/bqplot/default.nix
> @@ -14,12 +14,12 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-lBdL4+skHJ+h1pelQxMomgvT/ogK3ZbGZA0xY73T0io=";
> +    hash = "sha256-3R9Vyb+XGxw+31caI+3s1weqtacsP12sPLmO4jP8YhY=";
>    };
>  
>    # upstream seems in flux for 0.13 release. they seem to want to migrate from

Deps are otherwise matching https://github.com/bqplot/bqplot/blob/0.13.1/setup.cfg

Maybe setuptools in build-system is missing
