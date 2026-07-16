From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coverage: 7.14.1 -> 7.15.2
Date: Thu, 16 Jul 2026 18:59:03 +0000
Message-ID: <542455.c4995549896@nixpkgs.nixlore.dev>
In-Reply-To: <542455@nixpkgs.nixlore.dev>
References: <542455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542455#issuecomment-4995549896
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542455`
Commit: `7e9e7179fb90c6ed0d109900f42fd1338269e947`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- py-wacz (python314Packages.wacz)
- python313Packages.astroquery
- python313Packages.deform
- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python313Packages.plopp
- python313Packages.pyvo
- python313Packages.scanpy
- python313Packages.scippneutron
- python313Packages.txtai
- python313Packages.wacz
- python314Packages.astroquery
- python314Packages.deform
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr
- python314Packages.plopp
- python314Packages.python-otcextensions
- python314Packages.pyvo
- python314Packages.scanpy
- python314Packages.scippneutron
- python314Packages.txtai
- scantpaper
- snowflake-cli
- tuir

  :white_check_mark: 114 packages built:

- asn1editor
- docstrfmt
- dput-ng
- fastcov
- gcp-scanner
- inventree
- inventree-part-import
- joycond-cemuhook
- passExtensions.pass-audit
- python313Packages.aplpy
- python313Packages.asyncpraw
- python313Packages.colcon-coveragepy-result
- python313Packages.coverage
- python313Packages.coveralls
- python313Packages.django-registration
- python313Packages.django-rich
- python313Packages.fastapi-mcp
- python313Packages.green
- python313Packages.guidance
- python313Packages.guidance-stitch
- python313Packages.inventree
- python313Packages.ipydatawidgets
- python313Packages.ipympl
- python313Packages.itkwasm
- python313Packages.itkwasm-downsample
- python313Packages.itkwasm-downsample-emscripten
- python313Packages.itkwasm-downsample-wasi
- python313Packages.itkwasm-image-io
- python313Packages.itkwasm-image-io-emscripten
- python313Packages.itkwasm-image-io-wasi
- python313Packages.kbcstorage
- python313Packages.miss-hit
- python313Packages.miss-hit-core
- python313Packages.mpltoolbox
- python313Packages.nbval
- python313Packages.neurokit2
- python313Packages.plyara
- python313Packages.pvextractor
- python313Packages.pyghmi
- python313Packages.pyprecice
- python313Packages.pyquerylist
- python313Packages.pyregion
- python313Packages.pytest-astropy
- python313Packages.pytest-cov
- python313Packages.pytest-testmon
- python313Packages.python-novaclient
- python313Packages.python-otcextensions
- python313Packages.pythreejs
- python313Packages.radio-beam
- python313Packages.reproject
- python313Packages.sanic-ext
- python313Packages.schemdraw
- python313Packages.scverse-misc
- python313Packages.session-info2
- python313Packages.setuptools-git-versioning
- python313Packages.spectral-cube
- python313Packages.sphinx-gallery
- python313Packages.sunpy
- python313Packages.wasmtime
- python313Packages.ziafont
- python313Packages.ziamath
- python314Packages.aplpy
- python314Packages.asyncpraw
- python314Packages.colcon-coveragepy-result
- python314Packages.coverage
- python314Packages.coveralls
- python314Packages.django-registration
- python314Packages.django-rich
- python314Packages.fastapi-mcp
- python314Packages.green
- python314Packages.guidance
- python314Packages.guidance-stitch
- python314Packages.inventree
- python314Packages.ipydatawidgets
- python314Packages.ipympl
- python314Packages.itkwasm
- python314Packages.itkwasm-downsample
- python314Packages.itkwasm-downsample-emscripten
- python314Packages.itkwasm-downsample-wasi
- python314Packages.itkwasm-image-io
- python314Packages.itkwasm-image-io-emscripten
- python314Packages.itkwasm-image-io-wasi
- python314Packages.kbcstorage
- python314Packages.miss-hit
- python314Packages.miss-hit-core
- python314Packages.mpltoolbox
- python314Packages.nbval
- python314Packages.neurokit2
- python314Packages.plyara
- python314Packages.pvextractor
- python314Packages.pyghmi
- python314Packages.pyprecice
- python314Packages.pyquerylist
- python314Packages.pyregion
- python314Packages.pytest-astropy
- python314Packages.pytest-cov
- python314Packages.pytest-testmon
- python314Packages.python-novaclient
- python314Packages.pythreejs
- python314Packages.radio-beam
- python314Packages.reproject
- python314Packages.sanic-ext
- python314Packages.schemdraw
- python314Packages.scverse-misc
- python314Packages.session-info2
- python314Packages.setuptools-git-versioning
- python314Packages.spectral-cube
- sphinx-gallery (python314Packages.sphinx-gallery)
- python314Packages.sunpy
- python314Packages.wasmtime
- python314Packages.ziafont
- python314Packages.ziamath
- scriv
- sphinx-lint

---

Error logs: `x86_64-linux`

python313Packages.deform
<pre>    from . import field
deform/field.py:20: in &lt;module&gt;
    from . import template
deform/template.py:6: in &lt;module&gt;
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
=========================== short test summary info ============================
ERROR deform/tests/test_api.py
ERROR deform/tests/test_decorator.py
ERROR deform/tests/test_exception.py
ERROR deform/tests/test_field.py
ERROR deform/tests/test_form.py
ERROR deform/tests/test_functional.py
ERROR deform/tests/test_interfaces.py
ERROR deform/tests/test_renderer.py
ERROR deform/tests/test_schema.py
ERROR deform/tests/test_template.py
ERROR deform/tests/test_widget.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.42s ==============================</pre>

python313Packages.pyvo
<pre>    from .sia import search as imagesearch
  File &quot;/build/pyvo-1.8.1/pyvo/dal/sia.py&quot;, line 40, in &lt;module&gt;
    from .query import DALResults, DALQuery, DALService, Record
  File &quot;/build/pyvo-1.8.1/pyvo/dal/query.py&quot;, line 46, in &lt;module&gt;
    from .. import samp
  File &quot;/build/pyvo-1.8.1/pyvo/samp.py&quot;, line 9, in &lt;module&gt;
    from astropy.samp import SAMPIntegratedClient
  File &quot;/nix/store/m6jkrp4d54qvxmwamxfzzyssqxkd0kic-python3.13-astropy-8.0.0/lib/python3.13/site-packages/astropy/samp/__init__.py&quot;, line 29, in &lt;module&gt;
    warnings.warn(
    ~~~~~~~~~~~~~^
        &quot;astropy.samp was deprecated in version 8.0 &quot;
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        AstropyDeprecationWarning,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
astropy.utils.exceptions.AstropyDeprecationWarning: astropy.samp was deprecated in version 8.0 and will be removed in a future version; please use pyvo.samp instead.

</pre>

python314Packages.deform
<pre>    from . import field
deform/field.py:20: in &lt;module&gt;
    from . import template
deform/template.py:6: in &lt;module&gt;
    from pkg_resources import resource_filename
E   ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
=========================== short test summary info ============================
ERROR deform/tests/test_api.py
ERROR deform/tests/test_decorator.py
ERROR deform/tests/test_exception.py
ERROR deform/tests/test_field.py
ERROR deform/tests/test_form.py
ERROR deform/tests/test_functional.py
ERROR deform/tests/test_interfaces.py
ERROR deform/tests/test_renderer.py
ERROR deform/tests/test_schema.py
ERROR deform/tests/test_template.py
ERROR deform/tests/test_widget.py
!!!!!!!!!!!!!!!!!!! Interrupted: 11 errors during collection !!!!!!!!!!!!!!!!!!!
============================== 11 errors in 0.91s ==============================</pre>

python314Packages.python-otcextensions
<pre>======
Ran: 2349 tests in 31.4416 sec.
 - Passed: 2348
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 136.1878 sec.

==============
Worker Balance
==============
 - Worker 0 (294 tests) =&gt; 0:00:17.384671
 - Worker 1 (294 tests) =&gt; 0:00:11.779311
 - Worker 2 (294 tests) =&gt; 0:00:16.408229
 - Worker 3 (294 tests) =&gt; 0:00:21.783129
 - Worker 4 (294 tests) =&gt; 0:00:17.101253
 - Worker 5 (293 tests) =&gt; 0:00:23.260400
 - Worker 6 (293 tests) =&gt; 0:00:11.182124
 - Worker 7 (293 tests) =&gt; 0:00:23.739146</pre>

python314Packages.pyvo
<pre>    from .sia import search as imagesearch
  File &quot;/build/pyvo-1.8.1/pyvo/dal/sia.py&quot;, line 40, in &lt;module&gt;
    from .query import DALResults, DALQuery, DALService, Record
  File &quot;/build/pyvo-1.8.1/pyvo/dal/query.py&quot;, line 46, in &lt;module&gt;
    from .. import samp
  File &quot;/build/pyvo-1.8.1/pyvo/samp.py&quot;, line 9, in &lt;module&gt;
    from astropy.samp import SAMPIntegratedClient
  File &quot;/nix/store/rs1zcvxn7cv432jpjbjr6f8dghvr8njr-python3.14-astropy-8.0.0/lib/python3.14/site-packages/astropy/samp/__init__.py&quot;, line 29, in &lt;module&gt;
    warnings.warn(
    ~~~~~~~~~~~~~^
        &quot;astropy.samp was deprecated in version 8.0 &quot;
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        AstropyDeprecationWarning,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
astropy.utils.exceptions.AstropyDeprecationWarning: astropy.samp was deprecated in version 8.0 and will be removed in a future version; please use pyvo.samp instead.

</pre>

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.6-final-0 ________________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.89%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_1111_save_pdf.py::test_save_pdf_with_hocr - subprocess.CalledProcessError: Command &#x27;[&#x27;pdftotext&#x27;, &#x27;/build/tmpege6y13h.p...
FAILED scantpaper/tests/test_411_tesseract.py::test_tesseract_in_thread - AssertionError: Tesseract returned &quot;The&quot;
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 859 warnings in 379.81s (0:06:19) =</pre>

tuir
<pre>
tests/test_terminal.py::test_terminal_open_editor[True]
tests/test_terminal.py::test_terminal_open_editor[False]
  /build/source/tests/test_terminal.py:302: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with codecs.open(data[&#x27;filename&#x27;], &#x27;r+&#x27;, &#x27;utf-8&#x27;) as fp:

tests/test_terminal.py::test_terminal_open_editor[True]
tests/test_terminal.py::test_terminal_open_editor[False]
tests/test_terminal.py::test_terminal_open_editor_error
tests/test_terminal.py::test_terminal_open_editor_error
tests/test_terminal.py::test_terminal_open_editor_error
tests/test_terminal.py::test_terminal_open_editor_error
  /build/source/tuir/terminal.py:768: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with codecs.open(filepath, &#x27;r&#x27;, &#x27;utf-8&#x27;) as fp:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_objects.py::test_patch_webbrowser - AssertionError: assert False
FAILED tests/test_terminal.py::test_terminal_open_browser_display - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Terminal.open_br...
===== 2 failed, 330 passed, 2 skipped, 1 xfailed, 12399 warnings in 47.77s =====</pre>
