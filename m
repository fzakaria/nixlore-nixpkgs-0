From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Sun, 25 Jan 2026 06:59:27 +0000
Message-ID: <482818.rc2725007913@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#discussion_r2725007913
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5_2_0/package.nix b/pkgs/by-name/hd/hdf5_2_0/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +  mpiSupport ? false,
> +  mpi,
> +  enableShared ? !stdenv.hostPlatform.isStatic,
> +  enableStatic ? stdenv.hostPlatform.isStatic,
> +  javaSupport ? false,
> +  jdk,
> +  usev110Api ? false,
> +  usev114Api ? false,

if we set DEFAULT_API_VERSION=v114, will this hdf5 be compatible with most downstream packages as hdf5_1_14? so we don't need to split the recipie, just different variant with different DEFAULT_API_VERSION?
