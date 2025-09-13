From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.questionary: 2.1.0 -> 2.1.1
Date: Sat, 13 Sep 2025 18:53:57 +0000
Message-ID: <438375.rc2346897006@nixpkgs.nixlore.dev>
In-Reply-To: <438375.patch.60acdc429f3f@nixpkgs.nixlore.dev>
References: <438375@nixpkgs.nixlore.dev> <438375.patch.60acdc429f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438375#discussion_r2346897006
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/questionary/default.nix b/pkgs/development/python-modules/questionary/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "questionary";
> -  version = "2.1.0";
> +  version = "2.1.1";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
or remove
