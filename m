From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyixapi: 0.2.6 -> 0.2.7
Date: Fri, 05 Dec 2025 22:13:32 +0000
Message-ID: <468196.rc2594118621@nixpkgs.nixlore.dev>
In-Reply-To: <468196.patch.a1875a968d4e@nixpkgs.nixlore.dev>
References: <468196@nixpkgs.nixlore.dev> <468196.patch.a1875a968d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468196#discussion_r2594118621
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyixapi/default.nix b/pkgs/development/python-modules/pyixapi/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pyixapi";
> -  version = "0.2.6";
> +  version = "0.2.7";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
