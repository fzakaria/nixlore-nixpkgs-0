From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 13.59 -> 13.60
Date: Sun, 08 Nov 2026 14:55:23 +0000
Message-ID: <580410.c6722999340@nixpkgs.nixlore.dev>
In-Reply-To: <580410@nixpkgs.nixlore.dev>
References: <580410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580410#issuecomment-6722999340
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580410`
Commit: `75ae21fc9803f2d58d66fa311e14258da2c55114`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- avrdudess

  ❌ 2 packages failed to build:

- photoview
- scantpaper

  ✅ 87 packages built:

- art
- cropgui
- darwin.graphics_cmds
- cgtcalc
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- f2
- ansel
- age-plugin-se
- digikam
- gcstar
- fgallery
- geeqie
- fzf-preview
- gotenberg
- hugin
- img2pdf
- advi
- fastcap
- avrdude
- klipper-flash
- immich
- klipper-firmware
- megapixels
- go-away
- ne
- nuweb
- mat2
- opentx
- metadata-cleaner
- pdfarranger
- phockup
- photofield
- mmixware
- pict-rs
- manga-cli
- plakativ
- ocrmypdf
- protoc-gen-swift
- python313Packages.img2pdf
- python313Packages.pyexiftool
- python313Packages.mat2
- python314Packages.img2pdf
- python314Packages.mat2
- python314Packages.ocrmypdf
- python314Packages.pyexiftool
- photoprism
- qmk
- apostrophe
- python313Packages.ocrmypdf
- ravedude
- recoll (python314Packages.recoll)
- recoll-kio
- recoll-nox
- recoll-krunner
- python313Packages.recoll
- rapid-photo-downloader
- superfile
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swiftPackages.swift-build
- styx
- swift-format (swiftPackages.swift-format)
- swiftPackages.swiftly
- swiftpm (swiftPackages.swiftpm)
- swiftformat
- swiftPackages.swift-docc
- shutter
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- paperless-ngx
- tests.texlive.shebangs
- texliveFull
- tests.texlive.allLanguages.etex
- texliveMedium
- timelapse-deflicker
- tinygo
- tests.texlive.allLanguages.latex
- bluespec
- unxip
- tests.texlive.binaries
- tests.texlive.allLanguages.luatex
- tests.texlive.hyphen-base
- yosys-bluespec
- xyce
- xyce-parallel
- haskellPackages.reanimate
- zettlr
- texliveFullWithDocs

---

photoview
<pre>vendor/github.com/strukturag/libheif/go/heif/heif.go:640:78: cannot use uint32(chroma) (value of type uint32) as C.heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:53: cannot use uint32(colorspace) (value of type uint32) as C.heif_colorspace value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:73: cannot use uint32(chroma) (value of type uint32) as C.heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:684:45: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:690:46: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:696:54: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:702:60: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: too many errors
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/mattn/go-sqlite3
sqlite3-binding.c: In function &#x27;sqlite3ShadowTableName&#x27;:
sqlite3-binding.c:123133:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
123133 |   zTail = strrchr(zName, &#x27;_&#x27;);
       |         ^
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set</pre>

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
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.93%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 853 warnings in 353.89s (0:05:53) =</pre>
