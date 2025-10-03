From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:19:14 +0000
Message-ID: <437723.rc2402908946@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.29ce05361722@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.29ce05361722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402908946
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/imex.nix b/pkgs/development/cuda-modules/packages/imex.nix
> @@ -0,0 +1,16 @@
> +{ buildRedist, zlib }:
> +buildRedist {
> +  redistName = "cuda";
> +  pname = "imex";
> +
> +  outputs = [ "out" ];
> +
> +  allowFHSReferences = true;

What's keeping them around?
