From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add CUDA changes to 25.11 release notes
Date: Wed, 29 Oct 2025 20:00:39 +0000
Message-ID: <456510.rc2475195519@nixpkgs.nixlore.dev>
In-Reply-To: <456510.rc2474357216@nixpkgs.nixlore.dev>
References: <456510@nixpkgs.nixlore.dev> <456510.rc2474357216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456510#discussion_r2475195519
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -16,6 +16,16 @@
> [...]
> +- A great number of changes to CUDA packaging:
> +  - CUDA 13 is now available.
> +  - Creation of CUDA package sets has been rewritten to remove module system evaluation.
> +  - More packages provided by NVIDIA as binary archives (also called redistributables) are now available.
> +  - Packages which fail to evaluate and depend on CUDA packages can produce helpful diagnostic messages during evaluation when `--show-trace --trace-verbose` are used.
> +  - Package expressions are being updated to support building against older releases (where appropriate) to support out-of-tree consumers like [cuda-legacy](https://github.com/nixos-cuda/cuda-legacy).
> +  - `_cuda.lib.licenses` was created to introduce several NVIDIA licenses new to Nixpkgs and used almost entirely within the CUDA package set.
> +  - `_cuda.lib.getRedistSystem` had an API change to accommodate a new dependency on CUDA version.

I don't see the disclaimers in the manual either, and I'd like to see them here as well anyway
