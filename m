From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sunpy: 7.0.1 -> 7.0.2, unbreak; python3Packages.astropy-extension-helpers: merge into python3Packages.extension-helpers
Date: Wed, 15 Oct 2025 12:58:53 +0000
Message-ID: <451089.rc2432469241@nixpkgs.nixlore.dev>
In-Reply-To: <451089.rc2427516957@nixpkgs.nixlore.dev>
References: <451089@nixpkgs.nixlore.dev> <451089.rc2427516957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451089#discussion_r2432469241
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sunpy/default.nix b/pkgs/development/python-modules/sunpy/default.nix
> @@ -1,67 +1,94 @@
> [...]
>    zeep,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "sunpy";
> -  version = "7.0.1";
> +  version = "7.0.2";
>    format = "setuptools";

Fixed! This actually revealed an incompatibility, see https://github.com/NixOS/nixpkgs/pull/451089/files#diff-f0a038ca51cd5b5fbfb47357c68d50f6ab94422a006f99f67c3a04030229c5cfR56-R62.
