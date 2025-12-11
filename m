From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.willow: 1.11.0 -> 1.12.0, update dependencies
Date: Thu, 11 Dec 2025 06:43:25 +0000
Message-ID: <457359.rc2609374591@nixpkgs.nixlore.dev>
In-Reply-To: <457359.rc2583491492@nixpkgs.nixlore.dev>
References: <457359@nixpkgs.nixlore.dev> <457359.rc2583491492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457359#discussion_r2609374591
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
> @@ -16,16 +15,14 @@
>  
>  buildPythonPackage rec {
>    pname = "willow";
> -  version = "1.11.0";
> +  version = "1.12.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";

It's still there on line 13.
