From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ImageExifTool: 13.25 -> 13.39
Date: Sat, 25 Oct 2025 22:42:05 +0000
Message-ID: <455075.c3447837132@nixpkgs.nixlore.dev>
In-Reply-To: <455075@nixpkgs.nixlore.dev>
References: <455075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455075#issuecomment-3447837132
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455075`
Commit: `b58cb912e388f596db97536b8acf17b1747a0110`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- gotenberg
- gotenberg.hyphen
- opentx
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

  :white_check_mark: 89 packages built:

- advi
- ansel
- apostrophe
- art
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- digikam
- exiftool (perl540Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fastcap
- fastcap.doc
- fgallery
- fzf-preview
- gcstar
- geeqie
- go-away
- hugin
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- immich
- klipper-firmware
- klipper-flash
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- megapixels
- metadata-cleaner
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- phockup
- photofield
- photoprism
- pict-rs
- plakativ
- plakativ.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.mat2
- python312Packages.mat2.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- python312Packages.recoll
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
- qmk
- qmk.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- ravedude
- recoll-nox
- shutter
- styx
- styx.lib
- styx.themes
- superfile
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker
- tinygo
- yosys-bluespec
- zettlr

---

Error logs: `x86_64-linux`

opentx
<pre>-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:15 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
