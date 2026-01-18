From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.exllamav2: init at 0.3.2; python3Packages.exllamav3: init at 0.0.20
Date: Sun, 18 Jan 2026 00:15:36 +0000
Message-ID: <481121.rc2701882901@nixpkgs.nixlore.dev>
In-Reply-To: <481121.rc2701829571@nixpkgs.nixlore.dev>
References: <481121@nixpkgs.nixlore.dev> <481121.rc2701829571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481121#discussion_r2701882901
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    CUDA_HOME = symlinkJoin {
> +      name = "cuda-redist";
> +      paths = with cudaPackages; [
> +        cuda_cudart # cuda_runtime.h
> +        cuda_nvcc
> +      ];
> +    };
> +    TORCH_CUDA_ARCH_LIST = "8.9+PTX;8.9";

Ok, maybe leave a comment then. This will help future readers.
