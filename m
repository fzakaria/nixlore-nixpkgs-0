From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "protobuf: 32.1 -> 33.0"
Date: Sun, 23 Nov 2025 15:14:30 +0000
Message-ID: <462737.c3568063222@nixpkgs.nixlore.dev>
In-Reply-To: <462737@nixpkgs.nixlore.dev>
References: <462737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462737#issuecomment-3568063222
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks the use of e.g onnxruntime and tensorflow in the same Python
process

As for `onnx`, I thought that it was a bit different case which I got guarded since PR https://github.com/NixOS/nixpkgs/pull/459696
At least on Hydra it keeps this build green:
https://hydra.nixos.org/job/nixpkgs/staging-next/python313Packages.onnx.x86_64-linux
