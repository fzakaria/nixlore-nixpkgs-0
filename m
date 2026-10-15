From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 06:20:06 +0000
Message-ID: <573885.rc4279732281@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.c68c63994746@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.c68c63994746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4279732281
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -188,6 +188,25 @@
> [...]
> +
> +  `rocmPackages.rocmlir` now builds from `ROCm/rocmlirTriton`, the rocMLIR
> +  fork that AMDMIGraphX 10.1 pins, instead of `ROCm/rocMLIR`.
> +
> +  `rocmPackages.rocm-bandwidth-test` has been removed; upstream retired it.
> +
> +  `composable_kernel`, the `miopen` CK solvers, and `vllm` no longer support
> +  `gfx900`/`gfx906` (Vega / MI25 / MI50 / Radeon VII) on ROCm 10.

This and the rocmlir are good reasons to go via rocmPackage_10 rather than a breaking change on master.
