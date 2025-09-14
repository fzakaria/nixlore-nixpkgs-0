From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvisa-py: 0.8.0 -> 0.8.1
Date: Sun, 14 Sep 2025 16:35:49 +0000
Message-ID: <442937.rc2347428084@nixpkgs.nixlore.dev>
In-Reply-To: <442937.patch.d063a7bc2012@nixpkgs.nixlore.dev>
References: <442937@nixpkgs.nixlore.dev> <442937.patch.d063a7bc2012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442937#discussion_r2347428084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvisa-py/default.nix b/pkgs/development/python-modules/pyvisa-py/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pyvisa-py";
> -  version = "0.8.0";
> +  version = "0.8.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
or remove
