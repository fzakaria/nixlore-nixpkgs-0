From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.usbrelay-py: migrate to pyproject
Date: Sat, 01 Aug 2026 05:39:50 +0000
Message-ID: <542078.rc3694726026@nixpkgs.nixlore.dev>
In-Reply-To: <542078.patch.51b9dbb26cac@nixpkgs.nixlore.dev>
References: <542078@nixpkgs.nixlore.dev> <542078.patch.51b9dbb26cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542078#discussion_r3694726026
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbrelay/python.nix b/pkgs/os-specific/linux/usbrelay/python.nix
> @@ -1,10 +1,16 @@
> [...]
> +  buildPythonPackage,
> +  setuptools,
> +  usbrelay,
> +}:
>  
>  buildPythonPackage {
> -  format = "setuptools";
>    pname = "usbrelay_py";

```suggestion
  pname = "usbrelay-py";
```
