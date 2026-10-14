From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 07:18:54 +0000
Message-ID: <573917.rc4267855226@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4267855226
X-GitHub-Login: ethancedwards8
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

Is there a world where we're interested in some conditional logic in buildRedist for things like this?
