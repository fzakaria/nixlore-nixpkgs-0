From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Encourage use of python3Packages rather than python3.pkgs
Date: Tue, 07 Oct 2025 23:49:13 +0000
Message-ID: <439689.rc2412183555@nixpkgs.nixlore.dev>
In-Reply-To: <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
References: <439689@nixpkgs.nixlore.dev> <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439689#discussion_r2412183555
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1652,26 +1639,23 @@ should also be done when packaging `A`.
>  
>  ### How to override a Python package? {#how-to-override-a-python-package}
>  
> -We can override the interpreter and pass `packageOverrides`. In the following
> -example we rename the `pandas` package and build it.
> +We can override the python package set, then instance an interpreter with it.

```suggestion
We can override the python package set, then instantiate an interpreter with it.
```
