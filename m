From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triton-llvm: Set LLVM_TOOL_LLVM_DRIVER_BUILD=ON to use a single symlinked binary
Date: Fri, 20 Mar 2026 00:07:26 +0000
Message-ID: <501365.c4094512940@nixpkgs.nixlore.dev>
In-Reply-To: <501365@nixpkgs.nixlore.dev>
References: <501365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501365#issuecomment-4094512940
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501365 --extra-nixpkgs-config '{ allowUnfree = true;}' --package python3Packages.torchvision --package pkgsCuda.python3Packages.torchaudio --package pkgsCuda.python3Packages.keras --package pkgsRocm.python3Packages.xformers --package pkgsRocm.mistral-vibe --package python3Packages.torch --package pkgsCuda.python3Packages.torchvision --package pkgsRocm.python3Packages.torchaudio --package pkgsRocm.python3Packages.keras --package pkgsRocm.python3Packages.einops --package pkgsRocm.python3Packages.torchvision --package pkgsCuda.python3Packages.xformers --package python3Packages.xformers --package pkgsCuda.vllm --package pkgsCuda.mistral-vibe --package python3Packages.einops --package python3Packages.keras --package pkgsCuda.python3Packages.einops --package pkgsCuda.python3Packages.torch --package pkgsRocm.python3Packages.torch --package pkgsRocm.vllm --package python3Packages.torchaudio`
Commit: `a06cb20963de1d282830260e2dc2df0de4aed5a3`

---
### `x86_64-linux`

  :white_check_mark: 51 packages built:

- pkgsCuda.mistral-vibe
- pkgsCuda.mistral-vibe.dist (pkgsCuda.mistral-vibe.dist.dist)
- pkgsCuda.python3Packages.einops
- pkgsCuda.python3Packages.einops.dist (pkgsCuda.python3Packages.einops.dist.dist)
- pkgsCuda.python3Packages.keras
- pkgsCuda.python3Packages.keras.dist (pkgsCuda.python3Packages.keras.dist.dist)
- pkgsCuda.python3Packages.torch
- pkgsCuda.python3Packages.torch.cxxdev (pkgsCuda.python3Packages.torch.cxxdev.cxxdev, pkgsCuda.python3Packages.torch.cxxdev.dev, pkgsCuda.python3Packages.torch.cxxdev.dist, pkgsCuda.python3Packages.torch.cxxdev.lib)
- pkgsCuda.python3Packages.torch.dev (pkgsCuda.python3Packages.torch.dev.cxxdev, pkgsCuda.python3Packages.torch.dev.dev, pkgsCuda.python3Packages.torch.dev.dist, pkgsCuda.python3Packages.torch.dev.lib)
- pkgsCuda.python3Packages.torch.dist (pkgsCuda.python3Packages.torch.dist.cxxdev, pkgsCuda.python3Packages.torch.dist.dev, pkgsCuda.python3Packages.torch.dist.dist, pkgsCuda.python3Packages.torch.dist.lib)
- pkgsCuda.python3Packages.torch.lib (pkgsCuda.python3Packages.torch.lib.cxxdev, pkgsCuda.python3Packages.torch.lib.dev, pkgsCuda.python3Packages.torch.lib.dist, pkgsCuda.python3Packages.torch.lib.lib)
- pkgsCuda.python3Packages.torchaudio
- pkgsCuda.python3Packages.torchaudio.dist (pkgsCuda.python3Packages.torchaudio.dist.dist)
- pkgsCuda.python3Packages.torchvision
- pkgsCuda.python3Packages.torchvision.dist (pkgsCuda.python3Packages.torchvision.dist.dist)
- pkgsCuda.python3Packages.xformers
- pkgsCuda.python3Packages.xformers.dist (pkgsCuda.python3Packages.xformers.dist.dist)
- pkgsCuda.vllm
- pkgsCuda.vllm.dist (pkgsCuda.vllm.dist.dist)
- pkgsRocm.python3Packages.einops
- pkgsRocm.python3Packages.einops.dist (pkgsRocm.python3Packages.einops.dist.dist)
- pkgsRocm.python3Packages.keras
- pkgsRocm.python3Packages.keras.dist (pkgsRocm.python3Packages.keras.dist.dist)
- pkgsRocm.python3Packages.torch
- pkgsRocm.python3Packages.torch.cxxdev (pkgsRocm.python3Packages.torch.cxxdev.cxxdev, pkgsRocm.python3Packages.torch.cxxdev.dev, pkgsRocm.python3Packages.torch.cxxdev.dist, pkgsRocm.python3Packages.torch.cxxdev.lib)
- pkgsRocm.python3Packages.torch.dev (pkgsRocm.python3Packages.torch.dev.cxxdev, pkgsRocm.python3Packages.torch.dev.dev, pkgsRocm.python3Packages.torch.dev.dist, pkgsRocm.python3Packages.torch.dev.lib)
- pkgsRocm.python3Packages.torch.dist (pkgsRocm.python3Packages.torch.dist.cxxdev, pkgsRocm.python3Packages.torch.dist.dev, pkgsRocm.python3Packages.torch.dist.dist, pkgsRocm.python3Packages.torch.dist.lib)
- pkgsRocm.python3Packages.torch.lib (pkgsRocm.python3Packages.torch.lib.cxxdev, pkgsRocm.python3Packages.torch.lib.dev, pkgsRocm.python3Packages.torch.lib.dist, pkgsRocm.python3Packages.torch.lib.lib)
- pkgsRocm.python3Packages.torchaudio
- pkgsRocm.python3Packages.torchaudio.dist (pkgsRocm.python3Packages.torchaudio.dist.dist)
- pkgsRocm.python3Packages.torchvision
- pkgsRocm.python3Packages.torchvision.dist (pkgsRocm.python3Packages.torchvision.dist.dist)
- pkgsRocm.python3Packages.xformers
- pkgsRocm.python3Packages.xformers.dist (pkgsRocm.python3Packages.xformers.dist.dist)
- pkgsRocm.vllm
- pkgsRocm.vllm.dist (pkgsRocm.vllm.dist.dist)
- python3Packages.einops
- python3Packages.einops.dist (python3Packages.einops.dist.dist)
- python3Packages.keras
- python3Packages.keras.dist (python3Packages.keras.dist.dist)
- python3Packages.torch
- python3Packages.torch.cxxdev (python3Packages.torch.cxxdev.cxxdev, python3Packages.torch.cxxdev.dev, python3Packages.torch.cxxdev.dist, python3Packages.torch.cxxdev.lib)
- python3Packages.torch.dev (python3Packages.torch.dev.cxxdev, python3Packages.torch.dev.dev, python3Packages.torch.dev.dist, python3Packages.torch.dev.lib)
- python3Packages.torch.dist (python3Packages.torch.dist.cxxdev, python3Packages.torch.dist.dev, python3Packages.torch.dist.dist, python3Packages.torch.dist.lib)
- python3Packages.torch.lib (python3Packages.torch.lib.cxxdev, python3Packages.torch.lib.dev, python3Packages.torch.lib.dist, python3Packages.torch.lib.lib)
- python3Packages.torchaudio
- python3Packages.torchaudio.dist (python3Packages.torchaudio.dist.dist)
- python3Packages.torchvision
- python3Packages.torchvision.dist (python3Packages.torchvision.dist.dist)
- python3Packages.xformers
- python3Packages.xformers.dist (python3Packages.xformers.dist.dist)
