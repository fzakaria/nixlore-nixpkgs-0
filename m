From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyupgrade: 3.21.0 -> 3.21.2
Date: Thu, 13 Nov 2025 20:15:59 +0000
Message-ID: <460973.rc2524812935@nixpkgs.nixlore.dev>
In-Reply-To: <460973.patch.94c13cdba6d4@nixpkgs.nixlore.dev>
References: <460973@nixpkgs.nixlore.dev> <460973.patch.94c13cdba6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460973#discussion_r2524812935
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyupgrade/default.nix b/pkgs/development/python-modules/pyupgrade/default.nix
> @@ -9,7 +9,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pyupgrade";
> -  version = "3.21.0";
> +  version = "3.21.1";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.10";
```
