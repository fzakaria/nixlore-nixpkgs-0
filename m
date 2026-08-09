From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Sun, 09 Aug 2026 19:32:14 +0000
Message-ID: <548582.rc3744977786@nixpkgs.nixlore.dev>
In-Reply-To: <548582.patch.d837703765d5@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.patch.d837703765d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3744977786
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
> @@ -43,28 +43,16 @@ buildPythonPackage rec {
> [...]
> -  env.LC_ALL = "en_US.UTF-8";
> -
>    patches = [
>      # backport Cython 3.0 trashcan support (https://github.com/cython/cython/pull/2842) to 0.X series.
>      # it does not affect Python code unless the code explicitly uses the feature.
>      # trashcan support is needed to avoid stack overflows during object deallocation in sage (https://trac.sagemath.org/ticket/27267)
>      ./trashcan.patch
> +

Let's not make random white space changes.
