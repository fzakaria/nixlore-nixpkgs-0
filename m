From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxscript: disable flaky cuda tests
Date: Wed, 28 Jan 2026 18:32:58 +0000
Message-ID: <484764.c3813095958@nixpkgs.nixlore.dev>
In-Reply-To: <484764@nixpkgs.nixlore.dev>
References: <484764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484764#issuecomment-3813095958
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484764 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python313Packages.onnxscript.gpuCheck --package python314Packages.onnxscript.gpuCheck`
Commit: `b5ba7a3a95c49f5506605efa47bdf4fcb191fd72`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.onnxscript.gpuCheck
- python313Packages.onnxscript.gpuCheck.dist (python313Packages.onnxscript.gpuCheck.dist.dist)
- python314Packages.onnxscript.gpuCheck
- python314Packages.onnxscript.gpuCheck.dist (python314Packages.onnxscript.gpuCheck.dist.dist)
