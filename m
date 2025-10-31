From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.python-bsblan: 2.2.5 -> 3.0.0
Date: Fri, 31 Oct 2025 16:09:57 +0000
Message-ID: <442121.rc2481957027@nixpkgs.nixlore.dev>
In-Reply-To: <442121.patch.c42dc87aa33b@nixpkgs.nixlore.dev>
References: <442121@nixpkgs.nixlore.dev> <442121.patch.c42dc87aa33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442121#discussion_r2481957027
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-bsblan/default.nix b/pkgs/development/python-modules/python-bsblan/default.nix
> @@ -20,7 +20,7 @@
>  
>  buildPythonPackage rec {
>    pname = "python-bsblan";
> -  version = "2.2.5";
> +  version = "3.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.12";

```suggestion
  disabled = pythonOlder "3.11";
```
or remove
