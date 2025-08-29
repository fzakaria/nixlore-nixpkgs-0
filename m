From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer: 0.2.14 -> 0.3.1
Date: Fri, 29 Aug 2025 15:42:39 +0000
Message-ID: <438056.rc2310503824@nixpkgs.nixlore.dev>
In-Reply-To: <438056.rc2308687916@nixpkgs.nixlore.dev>
References: <438056@nixpkgs.nixlore.dev> <438056.rc2308687916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438056#discussion_r2310503824
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
> @@ -70,14 +70,18 @@ buildPythonPackage rec {
>  
>    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
>  
> +  pythonRemoveDeps = [
> +    "cuda-python"

I have no idea. The package itself installs without error, but I did not test `vllm` yet.
