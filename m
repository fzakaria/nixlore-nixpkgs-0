From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:16:32 +0000
Message-ID: <437723.rc2402899582@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.29ce05361722@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.29ce05361722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402899582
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

Remove `with` and switch to `teams`.
