From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Sun, 05 Apr 2026 21:12:56 +0000
Message-ID: <482818.rc3037362351@nixpkgs.nixlore.dev>
In-Reply-To: <482818.patch.7a9f57176d2c@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev> <482818.patch.7a9f57176d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#discussion_r3037362351
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
> +    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" true)
> +    (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" true)
> +    (lib.cmakeBool "HDF5_ENABLE_SZIP_ENCODING" true)
> +    (lib.cmakeBool "HDF5_BUILD_WITH_INSTALL_NAME" stdenv.hostPlatform.isDarwin)
> +    (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
> +    (lib.cmakeBool "HDF5_ENABLE_FORTRAN" fortranSupport)

```suggestion
    (lib.cmakeBool "HDF5_BUILD_FORTRAN" fortranSupport)
```
