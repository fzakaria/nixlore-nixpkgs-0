From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneMath: init at 0.9
Date: Fri, 29 May 2026 22:48:57 +0000
Message-ID: <514640.rc3327280945@nixpkgs.nixlore.dev>
In-Reply-To: <514640.patch.a27bda6f6212@nixpkgs.nixlore.dev>
References: <514640@nixpkgs.nixlore.dev> <514640.patch.a27bda6f6212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514640#discussion_r3327280945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneMath/package.nix b/pkgs/by-name/on/oneMath/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +  rocmPackages,
> +  autoAddDriverRunpath,
> +  cudaSupport ? config.cudaSupport,
> +  rocmSupport ? config.rocmSupport,
> +  # Currently this package only allows building for one AMD arch.
> +  # gfx1030 is picked as arbitrary default, override this to your GPUs arch.
> +  rocmGpuTarget ? "gfx1030",
> +  cudaGpuArch ? "sm_60",

```suggestion
```
seems unused
