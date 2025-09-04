From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netgen: 6.2.2504 -> 6.2.2505
Date: Thu, 04 Sep 2025 18:08:27 +0000
Message-ID: <439375.rc2323032317@nixpkgs.nixlore.dev>
In-Reply-To: <439375.rc2322959886@nixpkgs.nixlore.dev>
References: <439375@nixpkgs.nixlore.dev> <439375.rc2322959886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439375#discussion_r2323032317
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
> @@ -114,11 +114,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ffmpeg
>      mpi
> +    python3Packages.pybind11
>    ];
>  
>    propagatedBuildInputs = with python3Packages; [
>      packaging
> -    pybind11

Maybe reduce closure size of netgen, pybind11 is indeed a buildInput for python binding.
