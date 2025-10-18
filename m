From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-cosmos: 4.9.0 -> 4.14.2
Date: Sat, 18 Oct 2025 03:14:37 +0000
Message-ID: <453104.rc2441546365@nixpkgs.nixlore.dev>
In-Reply-To: <453104.patch.e13a54cfc38e@nixpkgs.nixlore.dev>
References: <453104@nixpkgs.nixlore.dev> <453104.patch.e13a54cfc38e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453104#discussion_r2441546365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-cosmos/default.nix b/pkgs/development/python-modules/azure-cosmos/default.nix
> @@ -10,15 +10,15 @@
>  
>  buildPythonPackage rec {
>    pname = "azure-cosmos";
> -  version = "4.9.0";
> +  version = "4.14.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
