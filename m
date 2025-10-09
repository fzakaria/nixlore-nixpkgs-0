From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 09 Oct 2025 20:18:47 +0000
Message-ID: <437723.rc2417864028@nixpkgs.nixlore.dev>
In-Reply-To: <437723.rc2402899582@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.rc2402899582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2417864028
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn.nix b/pkgs/development/cuda-modules/packages/cudnn.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +    license = _cuda.lib.licenses.cudnn;
> +
> +    maintainers = with lib.maintainers; [
> +      mdaiter
> +      samuela
> +      connorbaker
> +    ];

Already has the `teams` attribute added by `buildRedist`
