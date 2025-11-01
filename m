From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pypdfium2: 4.30.1 -> 5.0.0
Date: Sat, 01 Nov 2025 06:13:09 +0000
Message-ID: <436330.rc2483146072@nixpkgs.nixlore.dev>
In-Reply-To: <436330.patch.fbf2b41342f1@nixpkgs.nixlore.dev>
References: <436330@nixpkgs.nixlore.dev> <436330.patch.fbf2b41342f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436330#discussion_r2483146072
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -133,6 +87,10 @@ buildPythonPackage rec {
>      "pypdfium2"
>    ];
>  
> +  passthru.tests = {
> +    cross = pkgsCross.aarch64-multiplatform.python3.pkgs.pypdfium2;

```suggestion
    cross = pkgsCross.aarch64-multiplatform.python3Packages.pypdfium2;
```
