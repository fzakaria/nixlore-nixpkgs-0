From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulnix: 1.12.0 -> 1.12.1
Date: Sun, 26 Oct 2025 00:15:09 +0000
Message-ID: <439167.rc2463135797@nixpkgs.nixlore.dev>
In-Reply-To: <439167.patch.908db2883d65@nixpkgs.nixlore.dev>
References: <439167@nixpkgs.nixlore.dev> <439167.patch.908db2883d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439167#discussion_r2463135797
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
> @@ -8,14 +8,14 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "vulnix";
> -  version = "1.12.0";
> +  version = "1.12.1";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
and use `build-system`
