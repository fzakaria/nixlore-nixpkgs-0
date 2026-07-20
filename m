From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rfcat: disable for python >= 3.13
Date: Mon, 20 Jul 2026 17:18:19 +0000
Message-ID: <543171.rc3616151929@nixpkgs.nixlore.dev>
In-Reply-To: <543171.rc3615834325@nixpkgs.nixlore.dev>
References: <543171@nixpkgs.nixlore.dev> <543171.rc3615834325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543171#discussion_r3616151929
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
> @@ -17,6 +18,8 @@ buildPythonPackage rec {
>    version = "2.0.1";
>    format = "setuptools";
>  
> +  disabled = pythonAtLeast "3.13"; # rfcat only supports up to python312 due to the limitation of future-1.0.0

You can turn it into a PR dropping the package.
