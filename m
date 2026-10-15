From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: 10.0-unstable-2025-12-11 -> 10.0.0-rc1
Date: Thu, 15 Oct 2026 17:02:42 +0000
Message-ID: <574517.c6197696931@nixpkgs.nixlore.dev>
In-Reply-To: <574517@nixpkgs.nixlore.dev>
References: <574517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574517#issuecomment-6197696931
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574517 --checkout commit`
Commit: `f86f6045e66a3c95a5d7972637318f414b8f0cae`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.pyotb
- python313Packages.pyotb

  ✅ 1 package built:

- otb

---

python314Packages.pyotb
<pre>                       ^^^^^^^^^^^^^^^^^^^^^
tests/test_pipeline.py:96: in make_pipelines_list
    pipe = generate_pipeline(inp, block)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_pipeline.py:43: in generate_pipeline
    new_app = app(new_app_inp)
              ^^^^^^^^^^^^^^^^
tests/test_pipeline.py:15: in &lt;lambda&gt;
    lambda inp: pyotb.BandMathX({&quot;il&quot;: [inp], &quot;exp&quot;: &quot;im1&quot;}),
                ^^^^^^^^^^^^^^^
E   AttributeError: module &#x27;pyotb&#x27; has no attribute &#x27;BandMathX&#x27;
------------------------------- Captured stdout --------------------------------
2026-10-15 16:44:22 (INFO): Loading metadata from official product
2026-10-15 16:44:22 (INFO): Loading metadata from official product
2026-10-15 16:44:22 (INFO) Mosaic: Temporary files prefix is:
2026-10-15 16:44:22 (INFO) Mosaic: No feathering
=========================== short test summary info ============================
ERROR tests/test_pipeline.py - AttributeError: module &#x27;pyotb&#x27; has no attribute &#x27;BandMathX&#x27;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 5 deselected, 1 error in 1.22s ========================</pre>

python313Packages.pyotb
<pre>tests/test_pipeline.py:43: in generate_pipeline
    new_app = app(new_app_inp)
              ^^^^^^^^^^^^^^^^
tests/test_pipeline.py:15: in &lt;lambda&gt;
    lambda inp: pyotb.BandMathX({&quot;il&quot;: [inp], &quot;exp&quot;: &quot;im1&quot;}),
                ^^^^^^^^^^^^^^^
E   AttributeError: module &#x27;pyotb&#x27; has no attribute &#x27;BandMathX&#x27;
------------------------------- Captured stdout --------------------------------
2026-10-15 16:52:47 (INFO): Loading metadata from official product
2026-10-15 16:52:47 (INFO): Default RAM limit for OTB is 256 MB
2026-10-15 16:52:47 (INFO): GDAL maximum cache size is 6323 MB
2026-10-15 16:52:47 (INFO): OTB will use at most 32 threads
2026-10-15 16:52:47 (INFO): Estimated memory for full processing: 5.66895MB (avail.: 256 MB), optimal image partitioning: 1 blocks
2026-10-15 16:52:47 (INFO): Estimation will be performed in 1 blocks of 251x304 pixels
Computing shrink Image for min/max estimation...: 100% [**************************************************] (0s)
2026-10-15 16:52:47 (INFO): Loading metadata from official product
=========================== short test summary info ============================
ERROR tests/test_pipeline.py - AttributeError: module &#x27;pyotb&#x27; has no attribute &#x27;BandMathX&#x27;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 5 deselected, 1 error in 1.18s ========================</pre>
