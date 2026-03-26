From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.libnvshmem: 3.4.5-0 -> 3.6.5-0
Date: Thu, 26 Mar 2026 21:56:58 +0000
Message-ID: <503855.c4138558822@nixpkgs.nixlore.dev>
In-Reply-To: <503855@nixpkgs.nixlore.dev>
References: <503855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503855#issuecomment-4138558822
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503855 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `02e32e37db8585cbc70020c83872e77fcb2a0d21`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python313Packages.torch-bin
- python313Packages.torch-bin.dist
- python313Packages.torchaudio-bin
- python313Packages.torchaudio-bin.dist
- python313Packages.torchvision-bin
- python313Packages.torchvision-bin.dist
- python314Packages.torch-bin
- python314Packages.torch-bin.dist
- python314Packages.torchaudio-bin
- python314Packages.torchaudio-bin.dist
- python314Packages.torchvision-bin
- python314Packages.torchvision-bin.dist

  :white_check_mark: 6 packages built:

- cudaPackages.libcublasmp
- cudaPackages.libcublasmp.dev
- cudaPackages.libcublasmp.include
- cudaPackages.libcublasmp.lib
- cudaPackages.libnvshmem
- nixpkgs-manual

---

Error logs: `x86_64-linux`

python313Packages.torch-bin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torch-2.10.0-cp313-cp313-linux_x86_64.whl
  - fsspec not installed
  - cuda-bindings==12.9.4 not satisfied by version 12.8.0
  - nvidia-cuda-nvrtc-cu12 not installed
  - nvidia-cuda-runtime-cu12 not installed
  - nvidia-cuda-cupti-cu12 not installed
  - nvidia-cudnn-cu12 not installed
  - nvidia-cublas-cu12 not installed
  - nvidia-cufft-cu12 not installed
  - nvidia-curand-cu12 not installed
  - nvidia-cusolver-cu12 not installed
  - nvidia-cusparse-cu12 not installed
  - nvidia-cusparselt-cu12 not installed
  - nvidia-nccl-cu12 not installed
  - nvidia-nvshmem-cu12 not installed
  - nvidia-nvtx-cu12 not installed
  - nvidia-nvjitlink-cu12 not installed
  - nvidia-cufile-cu12 not installed</pre>

python314Packages.torch-bin
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torch-2.10.0-cp314-cp314-linux_x86_64.whl
  - fsspec not installed
  - cuda-bindings==12.9.4 not satisfied by version 12.8.0
  - nvidia-cuda-nvrtc-cu12 not installed
  - nvidia-cuda-runtime-cu12 not installed
  - nvidia-cuda-cupti-cu12 not installed
  - nvidia-cudnn-cu12 not installed
  - nvidia-cublas-cu12 not installed
  - nvidia-cufft-cu12 not installed
  - nvidia-curand-cu12 not installed
  - nvidia-cusolver-cu12 not installed
  - nvidia-cusparse-cu12 not installed
  - nvidia-cusparselt-cu12 not installed
  - nvidia-nccl-cu12 not installed
  - nvidia-nvshmem-cu12 not installed
  - nvidia-nvtx-cu12 not installed
  - nvidia-nvjitlink-cu12 not installed
  - nvidia-cufile-cu12 not installed</pre>
