From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitransforms: 24.1.2 -> 25.0.0
Date: Wed, 23 Jul 2025 20:46:56 +0000
Message-ID: <427636.rc2226656511@nixpkgs.nixlore.dev>
In-Reply-To: <427636.patch.83ab2934b025@nixpkgs.nixlore.dev>
References: <427636@nixpkgs.nixlore.dev> <427636.patch.83ab2934b025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427636#discussion_r2226656511
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nitransforms/default.nix b/pkgs/development/python-modules/nitransforms/default.nix
> @@ -13,14 +13,14 @@
>  
>  buildPythonPackage rec {
>    pname = "nitransforms";
> -  version = "24.1.2";
> +  version = "25.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.10";
```
