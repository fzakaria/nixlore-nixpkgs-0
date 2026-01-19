From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchao: 0.14.1 -> 0.15.0
Date: Mon, 19 Jan 2026 18:08:01 +0000
Message-ID: <481663.c3769590652@nixpkgs.nixlore.dev>
In-Reply-To: <481663@nixpkgs.nixlore.dev>
References: <481663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481663#issuecomment-3769590652
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481663`
Commit: `96d31f64dbaf6101d212e1dfbc9a1ac2ed109a50`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

---

Error logs: `aarch64-darwin`

python313Packages.torchao
<pre>
To execute this test, run the following from the base repo dir:
    python test/dtypes/test_affine_quantized_float.py TestAffineQuantizedFloat8Compile.test_dequantize_affine_float8_float8_e5m2_float32_block_size2

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/dtypes/test_affine_quantized_float.py::TestAffineQuantizedFloat8Compile::test_dequantize_affine_float8_float8_e5m2_float32_block_size3 - TypeError: Trying to convert Float8_e5m2 to the MPS backend but it does not have support for that dtype.

To execute this test, run the following from the base repo dir:
    python test/dtypes/test_affine_quantized_float.py TestAffineQuantizedFloat8Compile.test_dequantize_affine_float8_float8_e5m2_float32_block_size3

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/dtypes/test_affine_quantized_float.py::TestAffineQuantizedFloat8Compile::test_dequantize_affine_float8_scale_broadcasting - TypeError: Trying to convert Float8_e4m3fn to the MPS backend but it does not have support for that dtype.

To execute this test, run the following from the base repo dir:
    python test/dtypes/test_affine_quantized_float.py TestAffineQuantizedFloat8Compile.test_dequantize_affine_float8_scale_broadcasting

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
FAILED test/dtypes/test_affine_quantized.py::TestAffineQuantized::test_copy__mismatch_metadata_apply_quant4
FAILED test/dtypes/test_affine_quantized.py::TestAffineQuantized::test_tensor_core_layout_transpose
=== 59 failed, 3110 passed, 6697 skipped, 3778 warnings in 262.10s (0:04:22) ===</pre>
