From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Encourage use of python3Packages rather than python3.pkgs
Date: Tue, 12 May 2026 16:14:19 +0000
Message-ID: <439689.rc3228025948@nixpkgs.nixlore.dev>
In-Reply-To: <439689.rc2724765782@nixpkgs.nixlore.dev>
References: <439689@nixpkgs.nixlore.dev> <439689.rc2724765782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439689#discussion_r3228025948
X-GitHub-Login: RossSmyth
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

Added
