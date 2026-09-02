From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.triton: 3.7.0 -> 3.7.1; python3Packages.torch: 2.12.0 -> 2.13.0
Date: Wed, 02 Sep 2026 16:16:54 +0000
Message-ID: <533426.c5512701662@nixpkgs.nixlore.dev>
In-Reply-To: <533426@nixpkgs.nixlore.dev>
References: <533426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533426#issuecomment-5512701662
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533426 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.torch --package python3Packages.torch.tests`
Commit: `3ec30466f6985d7e4975437a735b66a3e9690fc9`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- python314Packages.torch
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.torchaudio
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.torchvision
