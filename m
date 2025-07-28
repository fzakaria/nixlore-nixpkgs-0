From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycasbin: 2.0.0 -> 2.1.0
Date: Mon, 28 Jul 2025 20:08:58 +0000
Message-ID: <428919.rc2237763510@nixpkgs.nixlore.dev>
In-Reply-To: <428919.patch.05b76438c58b@nixpkgs.nixlore.dev>
References: <428919@nixpkgs.nixlore.dev> <428919.patch.05b76438c58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428919#discussion_r2237763510
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycasbin/default.nix b/pkgs/development/python-modules/pycasbin/default.nix
> @@ -11,7 +11,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pycasbin";
> -  version = "1.45.0";
> +  version = "1.47.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

```suggestion
  disabled = pythonOlder "3.8";
```
