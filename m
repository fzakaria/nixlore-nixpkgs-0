From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.willow: 1.11.0 -> 1.12.0, update dependencies
Date: Thu, 06 Nov 2025 03:20:28 +0000
Message-ID: <457359.rc2497032600@nixpkgs.nixlore.dev>
In-Reply-To: <457359.patch.d48b9acf0bb1@nixpkgs.nixlore.dev>
References: <457359@nixpkgs.nixlore.dev> <457359.patch.d48b9acf0bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457359#discussion_r2497032600
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
> @@ -16,16 +15,16 @@
> [...]
>  buildPythonPackage rec {
>    pname = "willow";
> -  version = "1.11.0";
> +  version = "1.12.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";
> +  disabled = pythonOlder "3.10";

```suggestion
```
since we don't have anything older anyway
