From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: build with nvshmem support
Date: Thu, 09 Apr 2026 23:06:15 +0000
Message-ID: <508278.c4218339311@nixpkgs.nixlore.dev>
In-Reply-To: <508278@nixpkgs.nixlore.dev>
References: <508278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508278#issuecomment-4218339311
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508278 --extra-nixpkgs-config '{ rocmSupport = true; }' --package python3Packages.torch.tests --package python314Packages.torch`
Commit: `74760a863c0f32e70ae33f8eafe751bb10c958a9`

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- python314Packages.torch
- python314Packages.torch.cxxdev (python314Packages.torch.cxxdev.cxxdev, python314Packages.torch.cxxdev.dev, python314Packages.torch.cxxdev.dist, python314Packages.torch.cxxdev.lib)
- python314Packages.torch.dev (python314Packages.torch.dev.cxxdev, python314Packages.torch.dev.dev, python314Packages.torch.dev.dist, python314Packages.torch.dev.lib)
- python314Packages.torch.dist (python314Packages.torch.dist.cxxdev, python314Packages.torch.dist.dev, python314Packages.torch.dist.dist, python314Packages.torch.dist.lib)
- python314Packages.torch.lib (python314Packages.torch.lib.cxxdev, python314Packages.torch.lib.dev, python314Packages.torch.lib.dist, python314Packages.torch.lib.lib)
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.tester-compileRocm
- python3Packages.torch.tests.tester-rocmAvailable
- python3Packages.torch.tests.torchaudio
- python3Packages.torch.tests.torchaudio.dist (python3Packages.torch.tests.torchaudio.dist.dist)
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.torchcodec.dist (python3Packages.torch.tests.torchcodec.dist.dist)
- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.torchvision.dist (python3Packages.torch.tests.torchvision.dist.dist)
