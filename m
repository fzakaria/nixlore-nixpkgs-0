From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 13.52 -> 13.58
Date: Sun, 10 May 2026 19:36:08 +0000
Message-ID: <515897.r4259812198@nixpkgs.nixlore.dev>
In-Reply-To: <515897@nixpkgs.nixlore.dev>
References: <515897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515897#pullrequestreview-4259812198
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515897`
Commit: `d6bd52239b607904feb26ffa35abaa8529fe042b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.mat2
- python314Packages.mat2.dist

  :white_check_mark: 100 packages built:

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
- cropgui
- digikam
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl5Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fastcap
- fastcap.doc
- fgallery
- fzf-preview
- gcstar
- geeqie
- go-away
- gotenberg
- gotenberg.hyphen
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
- mmixware
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- opentx
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- phockup
- photofield
- photoprism
- photoview
- pict-rs
- plakativ
- plakativ.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pyexiftool
- python314Packages.pyexiftool.dist
- python314Packages.recoll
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
- tests.config-nix-unit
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
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc
- yosys-bluespec
- zettlr

---

Error logs: `x86_64-linux`

python314Packages.mat2
<pre>
tests/test_climat2.py:22: AssertionError
_____________________________ TestHelp.test_no_arg _____________________________

self = &lt;tests.test_climat2.TestHelp testMethod=test_no_arg&gt;

    def test_no_arg(self):
        proc = subprocess.Popen(mat2_binary, stdout=subprocess.PIPE)
        stdout, _ = proc.communicate()
        self.assertIn(b&#x27;mat2 [-h] [-V]&#x27;, stdout)
        self.assertIn(b&#x27;[--unknown-members policy]&#x27;, stdout)
        self.assertIn(b&#x27;[--inplace]&#x27;, stdout)
&gt;       self.assertIn(b&#x27; [-v]&#x27;, stdout)
E       AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-members policy] [--inplace] [--no-sandbox]\n            [-L | -s]\n            [-v | -l | --check-dependencies | f;

tests/test_climat2.py:33: AssertionError
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestHelp::test_help - AssertionError: b&#x27; [-v] [-l]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unkno...
FAILED tests/test_climat2.py::TestHelp::test_no_arg - AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-me...
=================== 2 failed, 122 passed in 64.18s (0:01:04) ===================</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
