From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sunpy: 7.0.1 -> 7.0.2, unbreak; python3Packages.astropy-extension-helpers: merge into python3Packages.extension-helpers
Date: Mon, 13 Oct 2025 23:03:09 +0000
Message-ID: <451089.rc2427524621@nixpkgs.nixlore.dev>
In-Reply-To: <451089.patch.843ede398e20@nixpkgs.nixlore.dev>
References: <451089@nixpkgs.nixlore.dev> <451089.patch.843ede398e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451089#discussion_r2427524621
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
> @@ -1,67 +1,94 @@
> [...]
> -  version = "7.0.1";
> +  version = "7.0.2";
>    format = "setuptools";
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.11";
>  
>    src = fetchPypi {

For python packages we prefer fetching archives from the source repo where possible.

https://github.com/sunpy/sunpy
