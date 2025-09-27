From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Sat, 27 Sep 2025 17:08:28 +0000
Message-ID: <446322.rc2384249499@nixpkgs.nixlore.dev>
In-Reply-To: <446322.rc2384216622@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev> <446322.rc2384216622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#discussion_r2384249499
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -1,15 +1,17 @@
> [...]
> +  bison,
> +  flex,
> +  bzip2,
>    xz,
> +  zlib,
> +  mpi,
> +  withPtScotch ? false,
> +  testers,

The order is by their appearance in recipe, ordered by nativeBuildInputs buildInputs, propagatedBuildinputs, nativeCheckInputs, custom options, things used in passthru.
