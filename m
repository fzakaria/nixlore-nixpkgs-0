From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OWNERS: add `rocm` team to rocm-modules
Date: Sun, 05 Oct 2025 19:40:43 +0000
Message-ID: <444734.rc2404634722@nixpkgs.nixlore.dev>
In-Reply-To: <444734.patch.329438685d87@nixpkgs.nixlore.dev>
References: <444734@nixpkgs.nixlore.dev> <444734.patch.329438685d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444734#discussion_r2404634722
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

```suggestion
/pkgs/development/rocm-modules                @NixOS/rocm
```

Since this is a new team, we should rename it before merging, to make sure it adheres to our new [guidelines](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#maintainer-teams):

> The team name should be as short as possible; because it is nested under the maintainers group, no -maintainers suffix is needed.
