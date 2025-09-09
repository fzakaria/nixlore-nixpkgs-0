From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.safetensors: add fsspec
Date: Tue, 09 Sep 2025 17:02:54 +0000
Message-ID: <441390.c3271562397@nixpkgs.nixlore.dev>
In-Reply-To: <441390@nixpkgs.nixlore.dev>
References: <441390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441390#issuecomment-3271562397
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The main motivation for using `torch-bin` is to avoid lengthy compiles of magma with cuda.
> 
> The [nix-community cache](https://wiki.nixos.org/wiki/CUDA#Setting_up_CUDA_Binary_Cache) is supposed to serve this kind of packages with `cudaSupport` enabled. However, I had several cache misses lately.

Ah, thanks for the pointer! I tried [cuda-maintainers](https://app.cachix.org/cache/cuda-maintainers) ([nixpkgs-cuda-ci](https://github.com/SomeoneSerge/nixpkgs-cuda-ci/)) at some point, but couldn't get any cache hits.
