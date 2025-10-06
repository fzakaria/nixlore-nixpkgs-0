From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OWNERS: add `rocm` team to rocm-modules
Date: Mon, 06 Oct 2025 16:11:34 +0000
Message-ID: <444734.rc2407246198@nixpkgs.nixlore.dev>
In-Reply-To: <444734.rc2404634722@nixpkgs.nixlore.dev>
References: <444734@nixpkgs.nixlore.dev> <444734.rc2404634722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444734#discussion_r2407246198
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -190,6 +190,9 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
>  /pkgs/top-level/release-cuda.nix              @NixOS/cuda-maintainers
>  /pkgs/development/cuda-modules                @NixOS/cuda-maintainers
>  
> +# ROCm
> +/pkgs/development/rocm-modules                @NixOS/rocm-maintainers

Right, sorry my bad then. We have two options here:
- stick with the current rcom-maintainers name,
- switch to rocm

We currently have one relevant PR and 9 issues open. Everyone on the team... has already been pinged because of the ping. So I'm not sure whether a dangling reference is a problem. If it is, these 10 instances *could* be manually fixed instead.

I'll defer to @philiptaron who initially asked for the shorter names.
