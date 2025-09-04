From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netgen: 6.2.2504 -> 6.2.2505
Date: Thu, 04 Sep 2025 17:45:25 +0000
Message-ID: <439375.rc2322959886@nixpkgs.nixlore.dev>
In-Reply-To: <439375.patch.c22962c6ef63@nixpkgs.nixlore.dev>
References: <439375@nixpkgs.nixlore.dev> <439375.patch.c22962c6ef63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439375#discussion_r2322959886
X-GitHub-Login: khaneliman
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

What's the reason for this change?
