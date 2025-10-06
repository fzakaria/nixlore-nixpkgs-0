From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OWNERS: add `rocm` team to rocm-modules
Date: Mon, 06 Oct 2025 01:03:52 +0000
Message-ID: <444734.rc2404764571@nixpkgs.nixlore.dev>
In-Reply-To: <444734.rc2404634722@nixpkgs.nixlore.dev>
References: <444734@nixpkgs.nixlore.dev> <444734.rc2404634722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444734#discussion_r2404764571
X-GitHub-Login: mschwaig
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

Happy to make the change. Looks like I am able to do it. The UI warns me that this will break mentions with the old team name on GitHub.

@wolfgangwalther @LunNova is that really what we want? The team has existed since 2022, it's now new:
https://github.com/NixOS/nixpkgs/commit/5cb74a90292cc3c4c5e764f498791dd61253312c
