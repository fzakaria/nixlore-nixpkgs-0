From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: 4.5.3 -> 4.5.4, use release config
Date: Sun, 09 Nov 2025 15:20:29 +0000
Message-ID: <459773.rc2508117438@nixpkgs.nixlore.dev>
In-Reply-To: <459773.rc2507681238@nixpkgs.nixlore.dev>
References: <459773@nixpkgs.nixlore.dev> <459773.rc2507681238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459773#discussion_r2508117438
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -146,43 +146,34 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
>      "-DPYTHON_VERSION=${python3.pythonVersion}"
> -    "-DWITH_ALEMBIC=ON"
> -    "-DWITH_ASSERT_ABORT=OFF"
>      "-DWITH_BUILDINFO=OFF"
> -    "-DWITH_CODEC_FFMPEG=ON"
> -    "-DWITH_CODEC_SNDFILE=ON"
>      "-DWITH_CPU_CHECK=OFF"
> +    "-DWITH_CYCLES_CUDA_BINARIES=${if cudaSupport then "ON" else "OFF"}"

Yea…been putting it off for too long. Pushed additional commit.
