From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OWNERS: add `rocm` team to rocm-modules
Date: Sun, 05 Oct 2025 19:43:18 +0000
Message-ID: <444734.rc2404635692@nixpkgs.nixlore.dev>
In-Reply-To: <444734.rc2404634722@nixpkgs.nixlore.dev>
References: <444734@nixpkgs.nixlore.dev> <444734.rc2404634722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444734#discussion_r2404635692
X-GitHub-Login: LunNova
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

What steps should I take to address this? Separate PR to rename in team-list.nix? Commit in this PR? and then finding someone to update the name in github?
