From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: update to qt6, make qt optional
Date: Sun, 10 Aug 2025 02:34:47 +0000
Message-ID: <432411.rc2265087538@nixpkgs.nixlore.dev>
In-Reply-To: <432411.patch.01227a902cb5@nixpkgs.nixlore.dev>
References: <432411@nixpkgs.nixlore.dev> <432411.patch.01227a902cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432411#discussion_r2265087538
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -31,14 +34,12 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
>          External/drm-headers \
>          External/jemalloc \
>          External/jemalloc_glibc \
>          External/robin-map \
>          External/vixl \
> -        Source/Common/cpp-optparse \
> -        External/Catch2
> +        Source/Common/cpp-optparse

The rest of these remaining dependencies are forks
