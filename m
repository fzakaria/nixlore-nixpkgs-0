From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.triton: 3.5.1 -> 3.6.0; python3Packages.torch: 2.9.1 -> 2.10.0
Date: Tue, 24 Feb 2026 23:08:38 +0000
Message-ID: <484881.c3955237613@nixpkgs.nixlore.dev>
In-Reply-To: <484881@nixpkgs.nixlore.dev>
References: <484881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484881#issuecomment-3955237613
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484881 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.torch.tests.tester-cudaAvailable.gpuCheck --package python313Packages.torch.tests.tester-cudaAvailable.gpuCheck --package python314Packages.torch.tests.tester-compileCpu.gpuCheck --package python313Packages.torch.tests.tester-compileCpu.gpuCheck --package python313Packages.torch.tests.tester-compileCuda.gpuCheck --package python314Packages.torch.tests.tester-compileCuda.gpuCheck`
Commit: `e5e4404a1bd588ee36bc9112b71f745fe71259e0`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.torch.tests.tester-compileCpu.gpuCheck
- python313Packages.torch.tests.tester-compileCuda.gpuCheck
- python313Packages.torch.tests.tester-cudaAvailable.gpuCheck
