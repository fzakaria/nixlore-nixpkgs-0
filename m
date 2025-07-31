From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix cuda-aware mpi support
Date: Thu, 31 Jul 2025 08:54:11 +0000
Message-ID: <429641.rc2244776006@nixpkgs.nixlore.dev>
In-Reply-To: <429641.rc2243793583@nixpkgs.nixlore.dev>
References: <429641@nixpkgs.nixlore.dev> <429641.rc2243793583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429641#discussion_r2244776006
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -145,6 +146,16 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals fabricSupport [ "--with-ofi-libdir=${lib.getLib libfabric}/lib" ];
>  
> +  env.NIX_CFLAGS_COMPILE =

 Sorry, i did not make it clear, i mean fetch a patch upstream from the merged pull request https://github.com/open-mpi/ompi/pull/12934
