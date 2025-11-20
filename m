From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytaglib: 3.0.1 -> 3.1.0
Date: Thu, 20 Nov 2025 20:49:56 +0000
Message-ID: <463204.rc2547632636@nixpkgs.nixlore.dev>
In-Reply-To: <463204.patch.9a311d38920e@nixpkgs.nixlore.dev>
References: <463204@nixpkgs.nixlore.dev> <463204.patch.9a311d38920e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463204#discussion_r2547632636
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytaglib/default.nix b/pkgs/development/python-modules/pytaglib/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pytaglib";
> -  version = "3.0.1";
> +  version = "3.1.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.9";
```
