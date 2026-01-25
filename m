From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Encourage use of python3Packages rather than python3.pkgs
Date: Sun, 25 Jan 2026 01:43:10 +0000
Message-ID: <439689.rc2724765782@nixpkgs.nixlore.dev>
In-Reply-To: <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
References: <439689@nixpkgs.nixlore.dev> <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439689#discussion_r2724765782
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -580,14 +573,6 @@ In the Nixpkgs tree Python applications can be found throughout, depending on
> [...]
>  however, are in separate sets, with one set per interpreter version.
>  
> -The interpreters have several common attributes. One of these attributes is
> -`pkgs`, which is a package set of Python libraries for this specific
> -interpreter. E.g., the `toolz` package corresponding to the default interpreter
> -is `python3.pkgs.toolz`, and the CPython 3.13 version is `python313.pkgs.toolz`.
> -The main package set contains aliases to these package sets, e.g.
> -`pythonPackages` refers to `python.pkgs` and `python313Packages` to

> Using the python3.pkgs attribute should not be promoted due to the bad splicing it does.

Even if it shouldn't be *promoted*, it (and the issues it causes) should be *documented*, I think. Something of the form "`python.pkgs` exists, you might see it, here's the problem with it, don't use it".
