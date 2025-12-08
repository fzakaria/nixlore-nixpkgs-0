From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysigma-backend-opensearch: 1.0.4 -> 2.0.0
Date: Mon, 08 Dec 2025 21:38:17 +0000
Message-ID: <468724.rc2600223893@nixpkgs.nixlore.dev>
In-Reply-To: <468724.patch.45a13b5c020b@nixpkgs.nixlore.dev>
References: <468724@nixpkgs.nixlore.dev> <468724.patch.45a13b5c020b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468724#discussion_r2600223893
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix b/pkgs/development/python-modules/pysigma-backend-opensearch/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pysigma-backend-opensearch";
> -  version = "1.0.4";
> +  version = "2.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
