From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.27.2 -> 1.28.4
Date: Fri, 10 Jul 2026 21:29:54 +0000
Message-ID: <537034.c4939687396@nixpkgs.nixlore.dev>
In-Reply-To: <537034@nixpkgs.nixlore.dev>
References: <537034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537034#issuecomment-4939687396
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537034 --checkout commit`
Commit: `d4487e7c05643df467b95b181741c3c806ad9376`

---
### `aarch64-darwin`

  :x: 32 packages failed to build:

- advi
- browsr
- cardimpose (python313Packages.cardimpose)
- censor
- git-sim
- libretranslate (python313Packages.libretranslate)
- lue
- manga-cli
- manim-slides
- mcomix
- plakativ
- python313Packages.argos-translate-files
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.llm-pdf-to-images
- python313Packages.paddleocr
- python313Packages.pdf2docx
- python313Packages.pymupdf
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
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

  :white_check_mark: 41 packages built:

- auto-multiple-choice
- beamerpresenter (beamerpresenter-mupdf)
- bluespec
- gcs
- haskellPackages.reanimate
- img2pdf (python313Packages.img2pdf)
- libcupsfilters
- librum
- llpp
- manim (python313Packages.manim)
- mmixware
- mupdf
- mupdf-headless
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- paperless-ngx
- pdf-cli
- pdfarranger
- perlPackages.NetCUPS (perl5Packages.NetCUPS)
- python313Packages.manimgl
- python313Packages.ocrmypdf_16
- python314Packages.img2pdf
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- sioyek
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
- yosys-bluespec

---

python313Packages.pymupdf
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
=========== 5 failed, 301 passed, 81 deselected in 60.55s (0:01:00) ============</pre>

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
=========== 5 failed, 301 passed, 81 deselected in 64.70s (0:01:04) ============</pre>
