From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf: fix build for swig 4.5
Date: Mon, 23 Nov 2026 23:32:45 +0000
Message-ID: <592243.c7117084204@nixpkgs.nixlore.dev>
In-Reply-To: <592243@nixpkgs.nixlore.dev>
References: <592243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592243#issuecomment-7117084204
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592243`
Commit: `be9a5fc07e38c44a893a42e3118928a88f74b880`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 1 package failed to build:

- rayforge

  ✅ 36 packages built:

- cardimpose
- censor
- browsr
- mcomix
- lue
- kcc
- plakativ
- python313Packages.cardimpose
- libretranslate
- pdf-mcp
- newelle
- python313Packages.argos-translate-files
- python313Packages.llm-pdf-to-images
- python313Packages.libretranslate
- python313Packages.llama-index-readers-file
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- python313Packages.pdf2docx
- python313Packages.llama-index-readers-s3
- python314Packages.cardimpose
- python313Packages.llm-fragments-pdf
- python313Packages.svgdigitizer
- python314Packages.llama-index-readers-file
- python314Packages.llm-fragments-pdf
- python314Packages.llm-pdf-to-images
- python313Packages.pytikz-allefeld
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pdf2docx
- python314Packages.pytikz-allefeld
- python314Packages.llama-index-readers-s3
- termpdfpy
- python314Packages.argos-translate-files
- python314Packages.svgdigitizer
- python314Packages.libretranslate
- typ2docx

---

rayforge
<pre>        scan_state = ops.state(flipped_scan_idx)
        assert scan_state is not None
        assert scan_state.power == pytest.approx(0.66)
        assert scan_state.feed_rate == pytest.approx(2000)

        # Verify the geometry and power values were flipped correctly
&gt;       assert ops.endpoint(move_idx) == pytest.approx(end_pt_overscan)
E       assert (35.0, 10.0, 0.0) == approx((15.0 ....0 ± 1.0e-12))
E
E         comparison failed. Mismatched elements: 1 / 3:
E         Max absolute difference: 20.0
E         Max relative difference: 0.5714285714285714
E         Index | Obtained | Expected
E         0     | 35.0     | 15.0 ± 1.5e-05

rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py:750: AssertionError
=========================== short test summary info ============================
FAILED rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py::test_run_optimization_with_unsplit_scanline - assert 10.0 == 0.0 ± 1.0e-12
FAILED rayforge/builtin_addons/rayforge-addon-post/tests/transformers/test_optimize_transformer.py::test_run_optimization_with_overscan_and_flip_preserves_state - assert (35.0, 10.0, 0.0) == approx((15.0 ....0 ± 1.0e-12))
========== 2 failed, 6699 passed, 877 deselected in 332.23s (0:05:32) ==========</pre>
