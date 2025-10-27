From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Mon, 27 Oct 2025 15:26:25 +0000
Message-ID: <437723.rc2466110439@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2463129402@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2463129402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2466110439
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.sh b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/helper.sh
> @@ -0,0 +1,130 @@
> +#!/usr/bin/env bash
> +
> +# Requires nix and jq

Applied in latest
