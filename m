From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchao: 0.14.1 -> 0.15.0
Date: Mon, 19 Jan 2026 18:10:02 +0000
Message-ID: <481663.r3679181471@nixpkgs.nixlore.dev>
In-Reply-To: <481663@nixpkgs.nixlore.dev>
References: <481663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481663#pullrequestreview-3679181471
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you! 

I see two test failures on aarch64-darwin:
> FAILED test/dtypes/test_affine_quantized.py::TestAffineQuantized::test_copy__mismatch_metadata_apply_quant4
> FAILED test/dtypes/test_affine_quantized.py::TestAffineQuantized::test_tensor_core_layout_transpose
