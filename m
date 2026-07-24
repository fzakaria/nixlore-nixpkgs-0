From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2enc: 0.31 -> 0.32
Date: Fri, 24 Jul 2026 11:37:53 +0000
Message-ID: <533417.c5069407569@nixpkgs.nixlore.dev>
In-Reply-To: <533417@nixpkgs.nixlore.dev>
References: <533417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533417#issuecomment-5069407569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533417 --skip-package update-python-libraries --skip-package-regex ^tests\.pkg-config\.defaultPkgConfigPackages\..*`
Commit: `b791b85ec13f762eb8e4467618b9c08821962ab4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- scantpaper

  :white_check_mark: 7 packages built:

- jbig2enc
- ocrmypdf
- paperless-ngx
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf_16
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16

---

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
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_1611_import_tiff.py::test_import_multipage_tiff - AssertionError: imported 2 pages
FAILED scantpaper/tests/test_1611_import_tiff.py::test_import_multiple_tiffs_with_corrupt - AssertionError: imported 9 pages
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 841 warnings in 337.53s (0:05:37) =</pre>
