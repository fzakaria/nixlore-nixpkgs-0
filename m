From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch: link NCCL dynamically by default
Date: Wed, 04 Nov 2026 15:09:00 +0000
Message-ID: <582897.c6634187064@nixpkgs.nixlore.dev>
In-Reply-To: <582897@nixpkgs.nixlore.dev>
References: <582897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582897#issuecomment-6634187064
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582897 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.torch --package python3Packages.torch.tests`
Commit: `6704f674b3df7a2763d5cd5e868280e9fcde9419`

---
### `x86_64-linux`

  ✅ 8 tests built:

- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.tester-compileCuda
- python3Packages.torch.tests.torchaudio
- python3Packages.torch.tests.tester-cudaAvailable
- python3Packages.torch.tests.mnist-example

  ✅ 1 package built:

- python313Packages.torch
