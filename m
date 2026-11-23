From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.executorch: 1.5.1 -> 1.6.0
Date: Mon, 23 Nov 2026 21:13:44 +0000
Message-ID: <590387.c7114177846@nixpkgs.nixlore.dev>
In-Reply-To: <590387@nixpkgs.nixlore.dev>
References: <590387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590387#issuecomment-7114177846
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FAILED backends/xnnpack/test/ops/test_conv2d.py::TestConv2d::test_fp32_conv2d_bn - AssertionError: Output 0 does not match reference output.
> FAILED backends/xnnpack/test/passes/test_activation_fusion.py::TestActivationFusion::test_activation_fusion_conv_transpose_relu - RuntimeError: torch.histc: range of [-nan, -nan] is not finite
> FAILED backends/xnnpack/test/passes/test_batch_norm_fusion.py::TestBatchNormFusion::test_q8_conv_batch_norm_fusion - AssertionError: Output 0 does not match reference output.
> FAILED backends/xnnpack/test/ops/test_conv2d.py::TestConv2d::test_fp32_conv2d_bn - AssertionError: Output 0 does not match reference output.
