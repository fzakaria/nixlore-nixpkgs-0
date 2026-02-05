From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] magma: fix cuda 13 compatibility
Date: Thu, 05 Feb 2026 11:21:33 +0000
Message-ID: <487182.c3852972331@nixpkgs.nixlore.dev>
In-Reply-To: <487182@nixpkgs.nixlore.dev>
References: <487182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487182#issuecomment-3852972331
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487182 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.torch`
Commit: `bb86aab84ef4242dce1e96e177f0ae21c470120c`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python3Packages.torch
- python3Packages.torch.cxxdev (python3Packages.torch.cxxdev.cxxdev, python3Packages.torch.cxxdev.dev, python3Packages.torch.cxxdev.dist, python3Packages.torch.cxxdev.lib)
- python3Packages.torch.dev (python3Packages.torch.dev.cxxdev, python3Packages.torch.dev.dev, python3Packages.torch.dev.dist, python3Packages.torch.dev.lib)
- python3Packages.torch.dist (python3Packages.torch.dist.cxxdev, python3Packages.torch.dist.dev, python3Packages.torch.dist.dist, python3Packages.torch.dist.lib)
- python3Packages.torch.lib (python3Packages.torch.lib.cxxdev, python3Packages.torch.lib.dev, python3Packages.torch.lib.dist, python3Packages.torch.lib.lib)
