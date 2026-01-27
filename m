From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: use upstream patch to fix the nvcc compiler bug
Date: Tue, 27 Jan 2026 20:39:14 +0000
Message-ID: <484483.c3807426347@nixpkgs.nixlore.dev>
In-Reply-To: <484483@nixpkgs.nixlore.dev>
References: <484483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484483#issuecomment-3807426347
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484483 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package onnxruntime`
Commit: `38fce41935b9f59ce7f9e1497183c9d4bc032d7c`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- onnxruntime
- onnxruntime.debug (onnxruntime.debug.debug, onnxruntime.debug.dev, onnxruntime.debug.dist)
- onnxruntime.dev (onnxruntime.dev.debug, onnxruntime.dev.dev, onnxruntime.dev.dist)
- onnxruntime.dist (onnxruntime.dist.debug, onnxruntime.dist.dev, onnxruntime.dist.dist)
