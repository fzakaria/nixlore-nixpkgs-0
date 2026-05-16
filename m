From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: parametrize cpu features
Date: Sat, 16 May 2026 21:02:47 +0000
Message-ID: <521031.rc3253481438@nixpkgs.nixlore.dev>
In-Reply-To: <521031.patch.5fd9b32603dc@nixpkgs.nixlore.dev>
References: <521031@nixpkgs.nixlore.dev> <521031.patch.5fd9b32603dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521031#discussion_r3253481438
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
> @@ -11,6 +11,11 @@
>    lz4,
>    zlib,
>    zstd,
> +  stdenv,
> +  sse2Support ? stdenv.hostPlatform.avx2Support,
> +  sse3Support ? stdenv.hostPlatform.sse3Support,

```suggestion
  ssse3Support ? stdenv.hostPlatform.ssse3Support,
```
