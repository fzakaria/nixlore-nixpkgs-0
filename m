From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xattr: 1.2.0 -> 1.3.0
Date: Wed, 15 Oct 2025 20:20:43 +0000
Message-ID: <452166.rc2433829720@nixpkgs.nixlore.dev>
In-Reply-To: <452166.patch.55343892aa9d@nixpkgs.nixlore.dev>
References: <452166@nixpkgs.nixlore.dev> <452166.patch.55343892aa9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452166#discussion_r2433829720
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xattr/default.nix b/pkgs/development/python-modules/xattr/default.nix
> @@ -10,14 +10,14 @@
>  
>  buildPythonPackage rec {
>    pname = "xattr";
> -  version = "1.2.0";
> +  version = "1.3.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
