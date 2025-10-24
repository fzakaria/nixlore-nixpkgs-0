From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymupdf: 1.26.4 -> 1.26.5
Date: Fri, 24 Oct 2025 13:04:51 +0000
Message-ID: <454901.c3443063258@nixpkgs.nixlore.dev>
In-Reply-To: <454901@nixpkgs.nixlore.dev>
References: <454901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454901#issuecomment-3443063258
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454901`
Commit: [`0a198ad869ead0a36616cec482e365cf83ac0105`](https://github.com/NixOS/nixpkgs/commit/0a198ad869ead0a36616cec482e365cf83ac0105) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a198ad869ead0a36616cec482e365cf83ac0105..pull/454901/head))
Merge: [`6868b4ca0471264184f0b482035c4b416af27c38`](https://github.com/NixOS/nixpkgs/commit/6868b4ca0471264184f0b482035c4b416af27c38)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18779019328

---
### `x86_64-linux`

  :x: 63 packages failed to build:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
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

Error logs: `x86_64-linux`

python312Packages.pymupdf
<pre>  File &quot;/build/source/pipcl.py&quot;, line 2816, in run_if
    run( command, caller=caller+1)
  File &quot;/build/source/pipcl.py&quot;, line 2385, in run
    cp = subprocess.run(
         ^^^^^^^^^^^^^^^
  File &quot;/nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG \
    -MD -MF /build/source/src/build/_extra.so.d \
    -o /build/source/src/build/_extra.so \
     /build/source/src/build/extra.i.cpp.o \
    -L/nix/store/5m2mqcyzih24s6ss62iq4m2layhscgb9-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -L/nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/lib  -ldl -L/nix/store/rzcr0x771wci7h5yqbmd2zvb8fkik3da-libxcrypt-4.4.38/lib -lm \
    -Wl,-rpath,&#x27;$ORIGIN&#x27;,-z,origin \
    -DPy_LIMITED_API=0x030c0000&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.pymupdf
<pre>    cp = subprocess.run(
            command2,
    ...&lt;6 lines&gt;...
            timeout=timeout,
            )
  File &quot;/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG \
    -MD -MF /build/source/src/build/_extra.cpython-313-x86_64-linux-gnu.so.d \
    -o /build/source/src/build/_extra.cpython-313-x86_64-linux-gnu.so \
     /build/source/src/build/extra.i.cpp.o \
    -L/nix/store/88z1p2ibpi96hl9njr9x1vhqmrib6x8s-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -L/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib  -ldl  -lm \
    -Wl,-rpath,&#x27;$ORIGIN&#x27;,-z,origin&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 59 packages failed to build:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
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
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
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

Error logs: `aarch64-linux`

python312Packages.pymupdf
<pre>  File &quot;/build/source/pipcl.py&quot;, line 2816, in run_if
    run( command, caller=caller+1)
  File &quot;/build/source/pipcl.py&quot;, line 2385, in run
    cp = subprocess.run(
         ^^^^^^^^^^^^^^^
  File &quot;/nix/store/01b2c1sr1f59iccr966p1y9672qrq32x-python3-3.12.11/lib/python3.12/subprocess.py&quot;, line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG \
    -MD -MF /build/source/src/build/_extra.so.d \
    -o /build/source/src/build/_extra.so \
     /build/source/src/build/extra.i.cpp.o \
    -L/nix/store/2p267f42h37a9d1n9xr2mwas14fpx8m3-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -L/nix/store/01b2c1sr1f59iccr966p1y9672qrq32x-python3-3.12.11/lib  -ldl -L/nix/store/3vx4bz3x26xl2j2c7lxq8v5hlx02v5ix-libxcrypt-4.4.38/lib -lm \
    -Wl,-rpath,&#x27;$ORIGIN&#x27;,-z,origin \
    -DPy_LIMITED_API=0x030c0000&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.pymupdf
<pre>    cp = subprocess.run(
            command2,
    ...&lt;6 lines&gt;...
            timeout=timeout,
            )
  File &quot;/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;$LD \
    -shared \
    -O2 -DNDEBUG \
    -MD -MF /build/source/src/build/_extra.cpython-313-aarch64-linux-gnu.so.d \
    -o /build/source/src/build/_extra.cpython-313-aarch64-linux-gnu.so \
     /build/source/src/build/extra.i.cpp.o \
    -L/nix/store/dadwg78y86f42hyj2i9n5qflzp2xa421-mupdf-1.26.8/lib \
    -lmupdf -lmupdfcpp \
    -L/nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/lib  -ldl  -lm \
    -Wl,-rpath,&#x27;$ORIGIN&#x27;,-z,origin&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist

  :white_check_mark: 40 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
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
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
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
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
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
=========== 27 failed, 1 passed, 1 deselected, 5 warnings in 40.48s ============
sys:1: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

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
=========== 27 failed, 1 passed, 1 deselected, 5 warnings in 23.34s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist

  :white_check_mark: 40 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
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
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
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
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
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
=========== 27 failed, 1 passed, 1 deselected, 5 warnings in 12.17s ============
sys:1: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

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
============ 27 failed, 1 passed, 1 deselected, 5 warnings in 6.73s ============
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
