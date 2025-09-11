From: "albertlarsan68" <albertlarsan68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig-cuda{,-mo}: init at 6.22.1{,-mo1}
Date: Thu, 11 Sep 2025 08:19:28 +0000
Message-ID: <441494.rc2339376028@nixpkgs.nixlore.dev>
In-Reply-To: <441494.rc2338765857@nixpkgs.nixlore.dev>
References: <441494@nixpkgs.nixlore.dev> <441494.rc2338765857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441494#discussion_r2339376028
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmrig-cuda/package.nix b/pkgs/by-name/xm/xmrig-cuda/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    cudaPackages.cuda_nvcc
> +    cudaPackages.cuda_cudart
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    ls -la

Oops, leftover from creating the package :)
