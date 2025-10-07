From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Encourage use of python3Packages rather than python3.pkgs
Date: Tue, 07 Oct 2025 23:46:55 +0000
Message-ID: <439689.rc2412181313@nixpkgs.nixlore.dev>
In-Reply-To: <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
References: <439689@nixpkgs.nixlore.dev> <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439689#discussion_r2412181313
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -230,34 +230,28 @@ because their behaviour is different:
>  The `buildPythonPackage` function has a `overridePythonAttrs` method that can be
>  used to override the package. In the following example we create an environment
>  where we have the `blaze` package using an older version of `pandas`. We
> -override first the Python interpreter and pass `packageOverrides` which contains
> -the overrides for packages in the package set.
> +override first the Python package set, then instance an interpreter with

```suggestion
override first the Python package set, then instantiate an interpreter with
```
