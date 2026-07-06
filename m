From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.27.2 -> 1.28.4
Date: Mon, 06 Jul 2026 05:33:54 +0000
Message-ID: <537034.c4889417361@nixpkgs.nixlore.dev>
In-Reply-To: <537034@nixpkgs.nixlore.dev>
References: <537034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537034#issuecomment-4889417361
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537034 --additional-package mupdf.tests`
Commit: `d4487e7c05643df467b95b181741c3c806ad9376`

---
### `x86_64-linux`

  :x: 31 packages failed to build:

- babeldoc
- browsr
- cardimpose (python313Packages.cardimpose)
- cbconvert
- cbconvert-gui
- censor
- kcc
- libretranslate (python313Packages.libretranslate)
- lue
- mcomix
- mupdf.tests.pymupdf (python313Packages.pymupdf)
- newelle
- plakativ
- python313Packages.argos-translate-files
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.llm-pdf-to-images
- python313Packages.paddleocr
- python313Packages.pdf2docx
- python313Packages.pymupdf4llm
- python313Packages.pytikz-allefeld
- python313Packages.svgdigitizer
- python314Packages.cardimpose
- python314Packages.llm-pdf-to-images
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytikz-allefeld
- python314Packages.svgdigitizer
- termpdfpy
- typ2docx

  :white_check_mark: 85 packages built:

- advi
- apostrophe
- apvlv
- arcan
- arcan-all-wrapped
- arcan-wrapped
- auto-multiple-choice
- avrdude
- avrdudess
- beamerpresenter (beamerpresenter-mupdf)
- bluespec
- cat9-wrapped
- convertx
- cups-browsed
- cups-filters (mupdf.tests.cups-filters)
- durden-wrapped
- fastcap
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- gcs
- git-sim
- go-away
- haskellPackages.reanimate
- img2pdf (python313Packages.img2pdf)
- k2pdfopt
- klipper-firmware
- klipper-flash
- libcupsfilters
- libppd
- librum
- llpp
- manga-cli
- manim (python313Packages.manim)
- manim-slides
- mmixware
- mupdf
- mupdf-headless
- mupdf.tests.mupdf-all
- mupdf.tests.pikepdf
- zathura (mupdf.tests.zathura, zathuraPkgs.zathuraWrapper)
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocsinventory-agent
- opentx
- paperless-ngx
- pdf-cli
- pdfarranger
- perlPackages.NetCUPS (perl5Packages.NetCUPS)
- pipeworld-wrapped
- prio-wrapped
- ptouch-driver
- python313Packages.manimgl
- python313Packages.ocrmypdf_16
- python314Packages.img2pdf
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- qmk
- ravedude
- scantpaper
- sioyek
- splix
- system-config-printer
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFullWithDocs
- texliveMedium
- texpresso
- tinygo
- xarcan
- xyce
- xyce-parallel
- yosys-bluespec
- zathuraPkgs.zathura_pdf_mupdf
- zettlr

---

Error logs: `x86_64-linux`

cbconvert
<pre>Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/a0gph1qalvrfani4q9dmbjl8s2x1vlja-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
# github.com/gen2brain/go-fitz
vendor/github.com/gen2brain/go-fitz/fitz_cgo.go:543:103: cannot use _Ctype_int(len(buf)) (value of int32 type _Ctype_int) as _Ctype_size_t value in variable declaration</pre>

mupdf.tests.pymupdf
<pre>     市场部:
    88570009
    88577019
    88572702
     操作部:
    88570008
    88570004
     文件部:
    88570003

    Notify Party(complete name and address,
text=&#x27;JOB No.: \n \nS/O No. 托运单号码   \nSINORICH TRANSPORT LIMITED \nSHIPPING ORDER \n托运单 \n 市场部: \n88570009 \n88577019 \n88572702 \n 操作部: \n88570008 \n88570004 \n 文件部: \n88570003\n \nNotify Party(complete name and address, &#x27;
text.encode()=b&#x27;JOB No.: \n \nS/O No. \xe6\x89\x98\xe8\xbf\x90\xe5\x8d\x95\xe5\x8f\xb7\xe7\xa0\x81   \nSINORICH TRANSPORT LIMITED \nSHIPPING ORDER \n\xe6\x89\x98\xe8\xbf\x90\xe5\x8d\x95 \n \xe5\xb8\x82\xe5\x9c\xba\xe9\x83\xa8: \n88570009 \n88577019 \n88572702 \n \xe6\x93\x8d\xe4\xbd\x9c\xe9\x83\xa8: \n88570008 \n88570004 \n \xe6\x96\x87\xe4\xbb\xb6\xe9\x83\xa8: \n88570003\n \nNotify Party(complete name and address, &#x27;
=========================== short test summary info ============================
FAILED tests/test_font.py::test_2608 - AssertionError: assert &#x27;The XRT summ...nabsorbed).\n&#x27; == &#x27;No significa...ne...
FAILED tests/test_pixmap.py::test_4423 - AssertionError: assert &#x27;&#x27; == &#x27;format error...xref (68 0 R)&#x27;
FAILED tests/test_textextract.py::test_3594 - AssertionError: assert &#x27;ActualText w...ed 2 times...&#x27; == &#x27;Actualtext w...ed...
FAILED tests/test_textextract.py::test_4026 - AssertionError: assert 8 == 5
FAILED tests/test_textextract.py::test_4546 - AssertionError: assert &#x27;ActualText w... 120 times...&#x27; == &#x27;Actualtext w... 1...
=========== 5 failed, 382 passed, 16 deselected in 137.74s (0:02:17) ===========</pre>

python314Packages.pymupdf
<pre>     市场部:
    88570009
    88577019
    88572702
     操作部:
    88570008
    88570004
     文件部:
    88570003

    Notify Party(complete name and address,
text=&#x27;JOB No.: \n \nS/O No. 托运单号码   \nSINORICH TRANSPORT LIMITED \nSHIPPING ORDER \n托运单 \n 市场部: \n88570009 \n88577019 \n88572702 \n 操作部: \n88570008 \n88570004 \n 文件部: \n88570003\n \nNotify Party(complete name and address, &#x27;
text.encode()=b&#x27;JOB No.: \n \nS/O No. \xe6\x89\x98\xe8\xbf\x90\xe5\x8d\x95\xe5\x8f\xb7\xe7\xa0\x81   \nSINORICH TRANSPORT LIMITED \nSHIPPING ORDER \n\xe6\x89\x98\xe8\xbf\x90\xe5\x8d\x95 \n \xe5\xb8\x82\xe5\x9c\xba\xe9\x83\xa8: \n88570009 \n88577019 \n88572702 \n \xe6\x93\x8d\xe4\xbd\x9c\xe9\x83\xa8: \n88570008 \n88570004 \n \xe6\x96\x87\xe4\xbb\xb6\xe9\x83\xa8: \n88570003\n \nNotify Party(complete name and address, &#x27;
=========================== short test summary info ============================
FAILED tests/test_font.py::test_2608 - AssertionError: assert &#x27;The XRT summ...nabsorbed).\n&#x27; == &#x27;No significa...ne...
FAILED tests/test_pixmap.py::test_4423 - AssertionError: assert &#x27;&#x27; == &#x27;format error...xref (68 0 R)&#x27;
FAILED tests/test_textextract.py::test_3594 - AssertionError: assert &#x27;ActualText w...ed 2 times...&#x27; == &#x27;Actualtext w...ed...
FAILED tests/test_textextract.py::test_4026 - AssertionError: assert 8 == 5
FAILED tests/test_textextract.py::test_4546 - AssertionError: assert &#x27;ActualText w... 120 times...&#x27; == &#x27;Actualtext w... 1...
=========== 5 failed, 382 passed, 16 deselected in 142.22s (0:02:22) ===========</pre>
