From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pymupdf: 1.26.4 -> 1.26.6
Date: Sat, 15 Nov 2025 12:43:29 +0000
Message-ID: <461885.c3536455528@nixpkgs.nixlore.dev>
In-Reply-To: <461885@nixpkgs.nixlore.dev>
References: <461885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461885#issuecomment-3536455528
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- darwin failures are due to pyarrow
  - #461396
- pdf2docx failure would be fixed with pymupdf 1.26.6, maybe if I find the time I can give that a shot as well
  - https://github.com/ArtifexSoftware/pdf2docx/issues/360
- svgdigitizer failure seems unrelated

## `nixpkgs-review` result for [#461885](https://github.com/NixOS/nixpkgs/pull/461885)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461885`
Commit: [`c3a15518328caa7431a2bf52ffe0ad523dce2355`](https://github.com/NixOS/nixpkgs/commit/c3a15518328caa7431a2bf52ffe0ad523dce2355) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3a15518328caa7431a2bf52ffe0ad523dce2355..pull/461885/head))
Merge: [`a055da3683ebc70fa187f5433263bf1b03313be4`](https://github.com/NixOS/nixpkgs/commit/a055da3683ebc70fa187f5433263bf1b03313be4)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/19389258639

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python312Packages.llama-index
- python312Packages.llama-index.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.llama-index
- python313Packages.llama-index.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist

  :white_check_mark: 49 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- lue
- lue.dist
- mcomix
- mcomix.dist
- newelle
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `x86_64-linux`

python312Packages.pdf2docx
<pre>FAILED test/test.py::TestConversion::test_image_color_space - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_floating - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_rotation - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_overlap - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_bottom - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_format - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_stream_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_shading - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_shading_highlight - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_table_invoice - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_cell - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_border_style - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_align_borders - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_nested_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_path_transformation - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_extracting_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_multi_pages - AssertionError: assert False
============ 27 failed, 1 passed, 1 deselected, 5 warnings in 5.85s ============
sys:1: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python312Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/svgplot.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/__init__.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/cv.py&#x27;
adding &#x27;svgdigitizer/test/__init__.py&#x27;
adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built svgdigitizer-0.13.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.13.0-py3-none-any.whl
  - pillow&lt;12,&gt;=9 not satisfied by version 12.0.0</pre>

python313Packages.pdf2docx
<pre>FAILED test/test.py::TestConversion::test_image_color_space - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_floating - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_rotation - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_overlap - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_bottom - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_format - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_stream_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_shading - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_shading_highlight - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_table_invoice - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_cell - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_border_style - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_align_borders - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_nested_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_path_transformation - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_extracting_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_multi_pages - AssertionError: assert False
============ 27 failed, 1 passed, 1 deselected, 5 warnings in 6.13s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python312Packages.llama-index
- python312Packages.llama-index.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.llama-index
- python313Packages.llama-index.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist

  :white_check_mark: 49 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- lue
- lue.dist
- mcomix
- mcomix.dist
- newelle
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `aarch64-linux`

python312Packages.pdf2docx
<pre>FAILED test/test.py::TestConversion::test_image_color_space - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_floating - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_rotation - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_overlap - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_bottom - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_format - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_stream_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_shading - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_shading_highlight - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_table_invoice - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_cell - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_border_style - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_align_borders - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_nested_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_path_transformation - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_extracting_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_multi_pages - AssertionError: assert False
============ 27 failed, 1 passed, 1 deselected, 5 warnings in 3.73s ============
sys:1: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python312Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/svgplot.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/__init__.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/cv.py&#x27;
adding &#x27;svgdigitizer/test/__init__.py&#x27;
adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.13.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built svgdigitizer-0.13.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.13.0-py3-none-any.whl
  - pillow&lt;12,&gt;=9 not satisfied by version 12.0.0</pre>

python313Packages.pdf2docx
<pre>FAILED test/test.py::TestConversion::test_image_color_space - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_floating - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_rotation - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_image_overlap - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_bottom - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_format - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_stream_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_shading - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_shading_highlight - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_table_invoice - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_lattice_cell - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_border_style - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_table_align_borders - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_nested_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_path_transformation - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_extracting_table - AttributeError: &#x27;Rect&#x27; object has no attribute &#x27;get_area&#x27;
FAILED test/test.py::TestConversion::test_multi_pages - AssertionError: assert False
============ 27 failed, 1 passed, 1 deselected, 5 warnings in 3.11s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 62 packages failed to build:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- lue
- lue.dist
- mcomix
- mcomix.dist
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `x86_64-darwin`

python312Packages.pymupdf
<pre>  File &quot;/nix/store/4fy5vc9c6qmigbld4bsar93pqrgd96ck-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/4fy5vc9c6qmigbld4bsar93pqrgd96ck-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/mfa7s2wn4qhiim627156s3hgrwgs7zhw-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/4fy5vc9c6qmigbld4bsar93pqrgd96ck-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/4fy5vc9c6qmigbld4bsar93pqrgd96ck-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/4fy5vc9c6qmigbld4bsar93pqrgd96ck-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/mfa7s2wn4qhiim627156s3hgrwgs7zhw-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/mfa7s2wn4qhiim627156s3hgrwgs7zhw-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/mfa7s2wn4qhiim627156s3hgrwgs7zhw-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/4fy5vc9c6qmigbld4bsar93pqrgd96ck-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/4fy5vc9c6qmigbld4bsar93pqrgd96ck-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/4fy5vc9c6qmigbld4bsar93pqrgd96ck-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/mfa7s2wn4qhiim627156s3hgrwgs7zhw-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/mfa7s2wn4qhiim627156s3hgrwgs7zhw-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/mfa7s2wn4qhiim627156s3hgrwgs7zhw-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: pymupdf._extra, mupdf._mupdf (total: 2)
/nix/store/v0dkafis2hg9y1z5kq2xq8kkyd75xgfp-pytest-check-hook/nix-support/setup-hook: line 23: 21059 Illegal instruction: 4     /nix/store/y8z1v4rppi8z436xr3jlpyv8izba0yp5-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.pymupdf
<pre>  File &quot;/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/d49wi17lmfcvnm88w1bhmbcd9lid5v30-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/pxfkqys47cbx5xiqxvgir4nd1lhx5yji-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: pymupdf._extra, mupdf._mupdf (total: 2)
/nix/store/xn62r9vdp3vsbc1mnbdyyzbq7hrbb399-pytest-check-hook/nix-support/setup-hook: line 23: 31620 Illegal instruction: 4     /nix/store/a8qf8fapk2k3b5v26fic1h5h6h88vjhq-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 62 packages failed to build:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- lue
- lue.dist
- mcomix
- mcomix.dist
- plakativ
- plakativ.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `aarch64-darwin`

python312Packages.pymupdf
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --deselect=tests/test_tables.py::test_markdown -k not\ \(test_codespell\)\ and\ not\ \(test_pylint\)\ and\ not\ \(test_flake8\)\ and\ not\ \(test_color_count\)\ and\ not\ \(test_3050\)\ and\ not\ \(test_textbox3\)\ and\ not\ \(test_3493\)\ and\ not\ \(test_4180\)\ and\ not\ \(test_4457\)\ and\ not\ \(test_4445\)\ and\ not\ \(test_4533\)\ and\ not\ \(test_4702\)\ and\ not\ \(test_open2\)
============================= test session starts ==============================
platform darwin -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/build/nix-18725-460276930/source
configfile: pytest.ini
collecting ...
collecting 189 items
collecting 290 items
collected 388 items / 14 deselected / 374 selected

tests/test_2548.py .                                                     [  0%]
tests/test_2634.py .                                                     [  0%]
tests/test_2904.py .                                                     [  0%]
tests/test_2907.py .                                                     [  1%]
tests/test_4141.py .                                                     [  1%]
tests/test_4503.py .                                                     [  1%]
tests/test_4505.py /nix/store/xfqmwgbdz0xf002cbgmiyidyfx7mv519-pytest-check-hook/nix-support/setup-hook: line 23: 25186 Trace/BPT trap: 5          /nix/store/9m8pfvyz8v5nxck085b1mix0rcpnrm4s-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.pymupdf
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --deselect=tests/test_tables.py::test_markdown -k not\ \(test_codespell\)\ and\ not\ \(test_pylint\)\ and\ not\ \(test_flake8\)\ and\ not\ \(test_color_count\)\ and\ not\ \(test_3050\)\ and\ not\ \(test_textbox3\)\ and\ not\ \(test_3493\)\ and\ not\ \(test_4180\)\ and\ not\ \(test_4457\)\ and\ not\ \(test_4445\)\ and\ not\ \(test_4533\)\ and\ not\ \(test_4702\)\ and\ not\ \(test_open2\)
============================= test session starts ==============================
platform darwin -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/build/nix-18725-460276933/source
configfile: pytest.ini
collecting ...
collecting 189 items
collecting 290 items
collected 388 items / 14 deselected / 374 selected

tests/test_2548.py .                                                     [  0%]
tests/test_2634.py .                                                     [  0%]
tests/test_2904.py .                                                     [  0%]
tests/test_2907.py .                                                     [  1%]
tests/test_4141.py .                                                     [  1%]
tests/test_4503.py .                                                     [  1%]
tests/test_4505.py /nix/store/x25rw31nagwsq6h9bmb9m9zxncfa2a1l-pytest-check-hook/nix-support/setup-hook: line 23: 38125 Trace/BPT trap: 5          /nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
