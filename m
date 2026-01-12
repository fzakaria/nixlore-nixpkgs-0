From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: refactor python 3 packages
Date: Mon, 12 Jan 2026 22:25:06 +0000
Message-ID: <479056.rc2684112356@nixpkgs.nixlore.dev>
In-Reply-To: <479056.patch.2368fb78b1b0@nixpkgs.nixlore.dev>
References: <479056@nixpkgs.nixlore.dev> <479056.patch.2368fb78b1b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479056#discussion_r2684112356
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcat/package.nix b/pkgs/by-name/xc/xcat/package.nix
> @@ -1,27 +1,27 @@
> [...]
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "xcat";
>    version = "1.2.0";
> -  disabled = python3.pythonOlder "3.7";
> -  format = "pyproject";
> +  disabled = python3Packages.pythonOlder "3.7";

Can be removed.

```suggestion
```
