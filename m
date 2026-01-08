From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rapidocr-onnxruntime: disable tests when cudaSupport is enabled
Date: Thu, 08 Jan 2026 10:45:45 +0000
Message-ID: <478028.c3723283537@nixpkgs.nixlore.dev>
In-Reply-To: <478028@nixpkgs.nixlore.dev>
References: <478028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478028#issuecomment-3723283537
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478028 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python3Packages.rapidocr-onnxruntime.gpuCheck --package python314Packages.rapidocr-onnxruntime.gpuCheck`
Commit: `c95f2a0436a90b14b81d03ba2de3a98b41183586`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.rapidocr-onnxruntime.gpuCheck
- python314Packages.rapidocr-onnxruntime.gpuCheck.dist (python314Packages.rapidocr-onnxruntime.gpuCheck.dist.dist)
- python3Packages.rapidocr-onnxruntime.gpuCheck
- python3Packages.rapidocr-onnxruntime.gpuCheck.dist (python3Packages.rapidocr-onnxruntime.gpuCheck.dist.dist)
