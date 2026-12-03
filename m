From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casa packages: update and fix build
Date: Thu, 03 Dec 2026 21:29:10 +0000
Message-ID: <596804.rc4791780127@nixpkgs.nixlore.dev>
In-Reply-To: <596804.patch.12ad1df1c522@nixpkgs.nixlore.dev>
References: <596804@nixpkgs.nixlore.dev> <596804.patch.12ad1df1c522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596804#discussion_r4791780127
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/casatools/default.nix b/pkgs/development/python-modules/casatools/default.nix
> @@ -49,9 +55,12 @@ buildPythonPackage (finalAttrs: {
>      gfortran
>      jdk
>      grpc
> +  ];
> +
> +  build-system = [
>      setuptools
>      wheel

```suggestion
```
