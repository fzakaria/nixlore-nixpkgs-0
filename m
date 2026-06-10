From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uefi-firmware-parser: add setuptools-scm to build dependencies
Date: Wed, 10 Jun 2026 19:27:41 +0000
Message-ID: <530407.rc3390968378@nixpkgs.nixlore.dev>
In-Reply-To: <530407.patch.b6415185d25b@nixpkgs.nixlore.dev>
References: <530407@nixpkgs.nixlore.dev> <530407.patch.b6415185d25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530407#discussion_r3390968378
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uefi-firmware-parser/default.nix b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
> @@ -21,6 +22,7 @@ buildPythonPackage (finalAttrs: {
>  
>    build-system = [
>      setuptools
> +    setuptools-scm
>      wheel

```suggestion
```
