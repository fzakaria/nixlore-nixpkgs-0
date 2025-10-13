From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Encourage use of python3Packages rather than python3.pkgs
Date: Mon, 13 Oct 2025 21:53:43 +0000
Message-ID: <439689.rc2427391808@nixpkgs.nixlore.dev>
In-Reply-To: <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
References: <439689@nixpkgs.nixlore.dev> <439689.patch.f37a177e1f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439689#discussion_r2427391808
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -579,14 +574,6 @@ In the Nixpkgs tree Python applications can be found throughout, depending on
> [...]
>  
> -The interpreters have several common attributes. One of these attributes is
> -`pkgs`, which is a package set of Python libraries for this specific
> -interpreter. E.g., the `toolz` package corresponding to the default interpreter
> -is `python3.pkgs.toolz`, and the CPython 3.13 version is `python313.pkgs.toolz`.
> -The main package set contains aliases to these package sets, e.g.
> -`pythonPackages` refers to `python.pkgs` and `python313Packages` to
> -`python313.pkgs`.

I think this is still important information, though we could add that using `python3Packages` is preferred over `python3.pkgs`.
