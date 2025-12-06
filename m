From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.coloraide: 5.1 -> 6.1
Date: Sat, 06 Dec 2025 20:41:35 +0000
Message-ID: <468520.rc2595433996@nixpkgs.nixlore.dev>
In-Reply-To: <468520.patch.6d48522bc743@nixpkgs.nixlore.dev>
References: <468520@nixpkgs.nixlore.dev> <468520.patch.6d48522bc743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468520#discussion_r2595433996
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
> @@ -30,12 +41,21 @@ buildPythonPackage {
> [...]
> +    pytest-cov
> +    pytestCheckHook
> +  ];
> +
>    meta = {
> -    description = "Color library for Python";
> -    homepage = "https://pypi.org/project/coloraide/";
> +    description = "A library to aid in using colors";

```suggestion
    description = "Library to aid in using colors";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
