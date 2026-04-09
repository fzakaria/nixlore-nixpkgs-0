From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: build with nvshmem support
Date: Thu, 09 Apr 2026 21:16:36 +0000
Message-ID: <508278.c4217562135@nixpkgs.nixlore.dev>
In-Reply-To: <508278@nixpkgs.nixlore.dev>
References: <508278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508278#issuecomment-4217562135
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508278 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.torch.tests.tester-compileCuda.gpuCheck --package python313Packages.torch.tests.tester-cudaAvailable.gpuCheck --package python314Packages.torchaudio.gpuCheck --package python314Packages.torch.tests.tester-cudaAvailable.gpuCheck --package python313Packages.torch.tests.tester-compileCpu.gpuCheck --package python3Packages.torchaudio.gpuCheck --package python314Packages.torch.tests.tester-compileCpu.gpuCheck --package python314Packages.torch.tests.tester-compileCuda.gpuCheck`
Commit: `74760a863c0f32e70ae33f8eafe751bb10c958a9`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.torch.tests.tester-compileCpu.gpuCheck
- python313Packages.torch.tests.tester-compileCuda.gpuCheck
- python313Packages.torch.tests.tester-cudaAvailable.gpuCheck
- python314Packages.torchaudio.gpuCheck
- python314Packages.torchaudio.gpuCheck.dist (python314Packages.torchaudio.gpuCheck.dist.dist)
- python3Packages.torchaudio.gpuCheck
- python3Packages.torchaudio.gpuCheck.dist (python3Packages.torchaudio.gpuCheck.dist.dist)
