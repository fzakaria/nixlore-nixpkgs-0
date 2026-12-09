From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: remove obsolete USE_FBGEMM_GENAI
Date: Wed, 09 Dec 2026 20:35:42 +0000
Message-ID: <599462.c7565000195@nixpkgs.nixlore.dev>
In-Reply-To: <599462@nixpkgs.nixlore.dev>
References: <599462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599462#issuecomment-7565000195
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599462 --extra-nixpkgs-config '{ rocmSupport = true; }' --package python3Packages.torch --package python3Packages.torch.tests`
Commit: `e1704ef945ea8b5d7019c37472ff3b47c5ae3d14`

---
### `x86_64-linux`

  ✅ 9 tests built:

- python3Packages.torch.tests.torchvision
- python3Packages.torch.tests.torchcodec
- python3Packages.torch.tests.tester-compileCpu
- python3Packages.torch.tests.compileCpu
- python3Packages.torch.tests.cpp-extension
- python3Packages.torch.tests.tester-rocmAvailable
- python3Packages.torch.tests.tester-compileRocm
- python3Packages.torch.tests.mnist-example
- python3Packages.torch.tests.torchaudio

  ✅ 1 package built:

- python3Packages.torch
