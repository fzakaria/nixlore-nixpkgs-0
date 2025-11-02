From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flake8-deprecated: 2.2.1 -> 2.3.0
Date: Sun, 02 Nov 2025 01:22:47 +0000
Message-ID: <457669.rc2484056247@nixpkgs.nixlore.dev>
In-Reply-To: <457669.patch.d3cf03bb19e1@nixpkgs.nixlore.dev>
References: <457669@nixpkgs.nixlore.dev> <457669.patch.d3cf03bb19e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457669#discussion_r2484056247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flake8-deprecated/default.nix b/pkgs/development/python-modules/flake8-deprecated/default.nix
> @@ -10,15 +10,15 @@
>  
>  buildPythonPackage rec {
>    pname = "flake8-deprecated";
> -  version = "2.2.1";
> +  version = "2.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
```
