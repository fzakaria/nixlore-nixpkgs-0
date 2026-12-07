From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5.out: remove reference to gcc wrapper
Date: Mon, 07 Dec 2026 08:46:49 +0000
Message-ID: <598639.rc4822824573@nixpkgs.nixlore.dev>
In-Reply-To: <598639.patch.e94f1ad84ef3@nixpkgs.nixlore.dev>
References: <598639@nixpkgs.nixlore.dev> <598639.patch.e94f1ad84ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598639#discussion_r4822824573
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
> @@ -194,12 +196,23 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "HDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16" (
>        with stdenv.hostPlatform; !(isDarwin && isx86_64)
>      ))
> +

Empty line for no good reason.
