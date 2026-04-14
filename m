From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Tue, 14 Apr 2026 09:46:34 +0000
Message-ID: <482818.rc3078565246@nixpkgs.nixlore.dev>
In-Reply-To: <482818.patch.7a9f57176d2c@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev> <482818.patch.7a9f57176d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#discussion_r3078565246
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  zlib,
> +  cppSupport ? true,
> +  fortranSupport ? false,
> +  gfortran,
> +  mpiSupport ? false,
> +  mpi,
> +  enableShared ? !stdenv.hostPlatform.isStatic,
> +  enableStatic ? stdenv.hostPlatform.isStatic,

Why did you enable to modify these? Maybe hard-coding it below to `stdenv.hostPlatform.is*` flags will be better?
