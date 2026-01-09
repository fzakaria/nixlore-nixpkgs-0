From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: 5.5.1 -> 5.5.2
Date: Fri, 09 Jan 2026 13:04:38 +0000
Message-ID: <474729.c3728837324@nixpkgs.nixlore.dev>
In-Reply-To: <474729@nixpkgs.nixlore.dev>
References: <474729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474729#issuecomment-3728837324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474729`
Commit: `eafb253225522d772798b18704620ff366a93148`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- gscan2pdf
- gscan2pdf.man
- paperless-ngx
- paperless-ngx.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.pdf2docx
- python314Packages.pdf2docx.dist
- termpdfpy
- termpdfpy.dist

  :white_check_mark: 119 packages built:

- almanah
- apvlv
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- babeldoc
- babeldoc.dist
- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- cat9-wrapped
- ccextractor
- censor
- cosmic-reader
- crow-translate
- durden-wrapped
- evolution
- evolution-ews
- evolution.man
- evolutionWithPlugins
- gImageReader
- gImageReader-qt
- gnome-frog
- gradia
- invoice2data
- invoice2data.dist
- kcc
- kcc.dist
- kdePackages.skanpage
- kdePackages.skanpage.debug
- kdePackages.skanpage.dev
- kdePackages.skanpage.devtools
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- lue
- lue.dist
- manga-cli
- mcomix
- mcomix.dist
- newelle
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- ocrodjvu
- ocrodjvu.dist
- pdfsandwich
- perlPackages.ImageOCRTesseract (perl5Packages.ImageOCRTesseract)
- perlPackages.ImageOCRTesseract.devdoc (perl5Packages.ImageOCRTesseract.devdoc)
- pgsrip
- pgsrip.dist
- pipeworld-wrapped
- plakativ
- plakativ.dist
- prio-wrapped
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.opencv4Full
- python313Packages.opencv4Full.cxxdev
- python313Packages.opencv4Full.package_tests
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytesseract
- python313Packages.pytesseract.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.videocr
- python313Packages.videocr.dist
- python314Packages.argos-translate-files
- python314Packages.argos-translate-files.dist
- python314Packages.cardimpose
- python314Packages.cardimpose.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.llm-pdf-to-images
- python314Packages.llm-pdf-to-images.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.opencv4Full
- python314Packages.opencv4Full.cxxdev
- python314Packages.opencv4Full.package_tests
- python314Packages.pymupdf
- python314Packages.pymupdf.dist
- python314Packages.pymupdf4llm
- python314Packages.pymupdf4llm.dist
- python314Packages.pytesseract
- python314Packages.pytesseract.dist
- python314Packages.pytikz-allefeld
- python314Packages.pytikz-allefeld.dist
- python314Packages.videocr
- python314Packages.videocr.dist
- rlama
- spamassassin
- spamassassin.devdoc
- tesseract (tesseract5)
- textsnatcher
- tika
- unstructured-api
- xarcan
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

---

Error logs: `x86_64-linux`

gscan2pdf
<pre>t/7_Canvas.t .................................. 1/36 Gscan2pdf::Canvas::Bbox-Message: 12:34:54.969: deleted box brown at 214, 14
t/7_Canvas.t .................................. 17/36 Gscan2pdf::Canvas::Bbox-Message: 12:34:55.090: deleted box quick at 92, 14
Gscan2pdf::Canvas::Bbox-Message: 12:34:55.090: deleted box The at 1, 14
Gscan2pdf::Canvas::Bbox-Message: 12:34:55.090: deleted box fox at 1, 80
Gscan2pdf::Canvas::Bbox-Message: 12:34:55.091: deleted box brown at 1, 159
t/7_Canvas.t .................................. ok
t/8_Config.t .................................. ok
t/90_MANIFEST.t ............................... skipped: Need the git repository to compare the MANIFEST.
t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
t/99_pod.t .................................... ok

Test Summary Report
-------------------
t/380_cancel_user_defined_with_pids.t       (Wstat: 65280 (exited 255) Tests: 2 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 3 tests but ran 2.
Files=245, Tests=1178, 793 wallclock secs ( 1.02 usr  0.38 sys + 292.97 cusr 107.05 csys = 401.42 CPU)
Result: FAIL
Failed 1/245 test programs. 0/1178 subtests failed.
make: *** [Makefile:944: test_dynamic] Error 255</pre>
