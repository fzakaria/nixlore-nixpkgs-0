From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: add missing runtime dependencies
Date: Sun, 28 Dec 2025 16:51:54 +0000
Message-ID: <474676.rc2649809966@nixpkgs.nixlore.dev>
In-Reply-To: <474676.patch.31ceb42c573a@nixpkgs.nixlore.dev>
References: <474676@nixpkgs.nixlore.dev> <474676.patch.31ceb42c573a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474676#discussion_r2649809966
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/bin.nix b/pkgs/development/libraries/science/math/libtorch/bin.nix
> @@ -12,6 +12,7 @@
>    fixDarwinDylibNames,
>  
>    cudaSupport ? config.cudaSupport,
> +  cudaPackages_13,

Why not using the `cudaPackages` alias?
