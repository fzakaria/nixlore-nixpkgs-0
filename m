From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aioecowitt: 2025.9.1 -> 2025.9.2
Date: Wed, 01 Oct 2025 11:06:05 +0000
Message-ID: <447658.rc2394201766@nixpkgs.nixlore.dev>
In-Reply-To: <447658.patch.6ab98e87374d@nixpkgs.nixlore.dev>
References: <447658@nixpkgs.nixlore.dev> <447658.patch.6ab98e87374d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447658#discussion_r2394201766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioecowitt/default.nix b/pkgs/development/python-modules/aioecowitt/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aioecowitt";
> -  version = "2025.9.1";
> +  version = "2025.9.2";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.13";
```
