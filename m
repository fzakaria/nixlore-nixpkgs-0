From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cupy: 14.0.1 -> 14.1.1
Date: Tue, 11 Aug 2026 15:49:45 +0000
Message-ID: <551032.rc3759508320@nixpkgs.nixlore.dev>
In-Reply-To: <551032.rc3759282568@nixpkgs.nixlore.dev>
References: <551032@nixpkgs.nixlore.dev> <551032.rc3759282568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551032#discussion_r3759508320
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
> @@ -2,60 +2,106 @@
> [...]
>    tqdm,
> -  nix-update-script,
> -  cudaPackages,
> -  symlinkJoin,
> +  # cuda-only:
> +  nvidia-ml-py,
> +  # cupy,
> +  # cutlass,

Removed, they are not really dependencies. Good catch!
