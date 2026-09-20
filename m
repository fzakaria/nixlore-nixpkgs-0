From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: 2.31.2-1 -> 2.32.3-1
Date: Sun, 20 Sep 2026 09:27:04 +0000
Message-ID: <564344.c5748946359@nixpkgs.nixlore.dev>
In-Reply-To: <564344@nixpkgs.nixlore.dev>
References: <564344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564344#issuecomment-5748946359
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564344 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.torch.tests --package python314Packages.torch`
Commit: `95a22ffe2384ae94c7d75e0c02fcc279ca8bf379`

---
### `x86_64-linux`

  ✅ 8 tests built:

- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.torchaudio

  ✅ 1 package built:

- python314Packages.torch
