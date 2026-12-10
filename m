From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot: Add info output + add myself as maintainer
Date: Thu, 10 Dec 2026 11:33:46 +0000
Message-ID: <487343.rc4871621163@nixpkgs.nixlore.dev>
In-Reply-To: <487343.patch.3aff3fac2d6f@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev> <487343.patch.3aff3fac2d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343#discussion_r4871621163
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210113346.Et5UvtmUI6z-b-CnVRXB9zMtfMajFkz03snKvYJipRQ@z>

> diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
> @@ -44,10 +45,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "info"
> +  ];
> +
>    nativeBuildInputs = [
>      makeWrapper
>      pkg-config
>      texinfo
> +    emacs

It is recommended to use `emacs-nox`, as the GUI-related dependencies are unnecessary; this project only utilizes the Emacs Lisp component.
