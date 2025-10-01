From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] rocmPackages: clean up, reduce closure sizes
Date: Wed, 01 Oct 2025 09:03:09 +0000
Message-ID: <444860.rc2393915949@nixpkgs.nixlore.dev>
In-Reply-To: <444860.patch.d0194e29e9d7@nixpkgs.nixlore.dev>
References: <444860@nixpkgs.nixlore.dev> <444860.patch.d0194e29e9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860#discussion_r2393915949
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
> @@ -13,7 +13,7 @@
>    rocmlir,
>    rocrand,
>    rocm-runtime,
> -  rocm-merged-llvm,
> +  llvm,

This seems unused
