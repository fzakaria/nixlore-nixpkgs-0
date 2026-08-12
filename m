From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.flashinfer-python: 0.6.4 -> 0.6.16.post3; python3Packages.flashinfer-jit-cache: init at 0.6.16.post3
Date: Wed, 12 Aug 2026 15:28:42 +0000
Message-ID: <551189.rc3767826867@nixpkgs.nixlore.dev>
In-Reply-To: <551189.patch.4b00fc3909d3@nixpkgs.nixlore.dev>
References: <551189@nixpkgs.nixlore.dev> <551189.patch.4b00fc3909d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551189#discussion_r3767826867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
> @@ -31,67 +38,69 @@
> [...]
> +    TORCH_NVCC_FLAGS = "--maxrregcount=64";
> +    FLASHINFER_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
> +  };
>  
>    pythonRemoveDeps = [
> -    "nvidia-cudnn-frontend"
> -    "nvidia-cutlass-dsl"
> +    # `cuda-python` (github:NVIDIA/cuda-python) is a repository of

```suggestion
    # `cuda-python` (https://github.com/NVIDIA/cuda-python) is a repository of
```
