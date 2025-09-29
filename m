From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Mon, 29 Sep 2025 10:55:01 +0000
Message-ID: <446322.rc2387520678@nixpkgs.nixlore.dev>
In-Reply-To: <446322.rc2386270887@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev> <446322.rc2386270887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#discussion_r2387520678
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -1,15 +1,17 @@
> [...]
> +  gfortran,
> +  bison,
> +  flex,
> +  bzip2,
>    xz,
> +  zlib,
> +  mpi,
> +  withPtScotch ? false,

Thanks for fix me on static/musl terminology.
Still, i hold me view to keep the default either true or false: i think it's more important to keep scotch consistent with pkgsMusl.scotch than keep scotch consistent over time.
