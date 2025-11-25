From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages.tensorrt: 10.9.0 -> 10.14.1 (for non-Jetson and Thor)
Date: Tue, 25 Nov 2025 15:01:04 +0000
Message-ID: <464947.c3576087865@nixpkgs.nixlore.dev>
In-Reply-To: <464947@nixpkgs.nixlore.dev>
References: <464947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464947#issuecomment-3576087865
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464947 --extra-nixpkgs-config '{
  allowUnfreePredicate = (import <nixpkgs> { })._cuda.lib.allowUnfreeCudaPredicate;
  cudaCapabilities = [ "8.9" ];
  cudaForwardCompat = false;
  cudaSupport = true;
}' --checkout commit`
Commit: `36fada3a6716c948ce7a5ace4d8b6f7021b01296`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- cudaPackages.tensorrt
- cudaPackages.tensorrt.bin
- cudaPackages.tensorrt.dev
- cudaPackages.tensorrt.include
- cudaPackages.tensorrt.lib
- cudaPackages.tensorrt.static
- katago (katagoWithCuda)
- katagoCPU
- katagoTensorRT
- nixpkgs-manual
- python312Packages.tensorrt
- python312Packages.tensorrt.dist
- python313Packages.tensorrt
- python313Packages.tensorrt.dist
