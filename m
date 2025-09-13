From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.scipy: 1.16.1 -> 1.16.2, python313Packages.numpy: 2.3.2 -> 2.3.3
Date: Sat, 13 Sep 2025 22:51:37 +0000
Message-ID: <442754.rc2346998605@nixpkgs.nixlore.dev>
In-Reply-To: <442754.rc2346996927@nixpkgs.nixlore.dev>
References: <442754@nixpkgs.nixlore.dev> <442754.rc2346996927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442754#discussion_r2346998605
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -59,15 +59,15 @@ let
> [...]
>    pname = "numpy";
> -  version = "2.3.2";
> +  version = "2.3.3";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.11";
>  
>    src = fetchPypi {

No reason that I'm aware of.
