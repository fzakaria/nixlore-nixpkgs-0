From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: make cpp_extension work without a compiler or ninja in PATH
Date: Thu, 05 Nov 2026 19:25:59 +0000
Message-ID: <583580.c6667179180@nixpkgs.nixlore.dev>
In-Reply-To: <583580@nixpkgs.nixlore.dev>
References: <583580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583580#issuecomment-6667179180
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583580 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.torch --package python3Packages.torch.tests`
Commit: `bceec53fd144feac07189e47f796aec841d64eef`

---
### `x86_64-linux`

  ✅ 9 tests built:

- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.cpp-extension
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.torchaudio

  ✅ 1 package built:

- python313Packages.torch
