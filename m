From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: provide TensorRT support
Date: Tue, 14 Apr 2026 15:03:54 +0000
Message-ID: <509976.r4107014546@nixpkgs.nixlore.dev>
In-Reply-To: <509976@nixpkgs.nixlore.dev>
References: <509976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509976#pullrequestreview-4107014546
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for the contribution!
I’ve not built or tested but the changes look good in principle (it’s what I would have done outside packaging onnx-tensorrt). My only concern is seeing the TensorRT home CMake variable being set to the out output, but I don’t recall how that’s actually used.
@GaetanLepage would you mind trying it out if you have the bandwidth?

Reviewed-by: ConnorBaker <ConnorBaker@users.noreply.github.com>
