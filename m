From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.add-trailing-comma: 3.2.0 -> 4.0.0
Date: Wed, 15 Oct 2025 20:06:20 +0000
Message-ID: <452071.rc2433794540@nixpkgs.nixlore.dev>
In-Reply-To: <452071.patch.3d3a1726def1@nixpkgs.nixlore.dev>
References: <452071@nixpkgs.nixlore.dev> <452071.patch.3d3a1726def1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452071#discussion_r2433794540
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/add-trailing-comma/default.nix b/pkgs/development/python-modules/add-trailing-comma/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "add-trailing-comma";
> -  version = "3.2.0";
> +  version = "4.0.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.10";
```
