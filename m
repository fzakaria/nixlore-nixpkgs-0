From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 07:24:02 +0000
Message-ID: <573917.rc4267895830@nixpkgs.nixlore.dev>
In-Reply-To: <573917.rc4267855226@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.rc4267855226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4267895830
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
> @@ -10,6 +10,7 @@
>    cuda_nvcc,
>    cudaAtLeast,
>    lib,
> +  pkgConfigCheckHook,
>  }:
>  buildRedist (finalAttrs: {

I'll let @ConnorBaker answer that one.
