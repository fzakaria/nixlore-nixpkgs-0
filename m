From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:14:59 +0000
Message-ID: <437723.rc2402895733@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402895733
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ConnorBaker";
> +    repo = "cudnn-frontend";
> +    # NOTE: This rev includes https://github.com/NVIDIA/cudnn-frontend/pull/125.
> +    rev = "f02c52023d0242079e22d7073dee0aeb1970e3f9";
> +    hash = "sha256-Zdx07ZVD10o2E0wXz6ldRns1UOKBI1un+tr9fkXKfEs=";
> +  };

What are the changes? Can they be upstreamed?
