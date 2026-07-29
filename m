From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwchem: 7.2.3 -> 7.3.1
Date: Wed, 29 Jul 2026 09:55:52 +0000
Message-ID: <546593.rc3673032460@nixpkgs.nixlore.dev>
In-Reply-To: <546593.patch.39733f7dc1e8@nixpkgs.nixlore.dev>
References: <546593@nixpkgs.nixlore.dev> <546593.patch.39733f7dc1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546593#discussion_r3673032460
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwchem/package.nix b/pkgs/by-name/nw/nwchem/package.nix
> @@ -76,9 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper
>      gfortran
>      which
> -    mpich
>      python3
>      openssh
> +    (lib.getDev mpi)

```suggestion
    mpi
```
that works fine with openmpi.
