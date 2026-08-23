From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport 26.05] tesseract: 5.5.2 -> 5.5.3
Date: Sun, 23 Aug 2026 11:32:51 +0000
Message-ID: <552705.c5385773428@nixpkgs.nixlore.dev>
In-Reply-To: <552705@nixpkgs.nixlore.dev>
References: <552705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552705#issuecomment-5385773428
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552705`
Commit: `a787de6c9df670497ddc7f43973709f1724303ae`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- ccextractor
- gscan2pdf
- tdarr
- tdarr-node
- tdarr-server

  :white_check_mark: 86 packages built:

- almanah
- apvlv
- arcan
- arcan-all-wrapped
- arcan-wrapped
- babeldoc
- browsr
- cardimpose (python313Packages.cardimpose)
- cat9-wrapped
- censor
- cosmic-reader
- crow-translate
- durden-wrapped
- evolution
- evolution-ews
- evolutionWithPlugins
- gimagereader
- gimagereader-qt
- gnome-frog
- gradia
- howdy
- invoice2data
- kcc
- kdePackages.skanpage
- kdePackages.spectacle
- libretranslate (python313Packages.libretranslate)
- linux-enable-ir-emitter
- liteparse
- lue
- manga-cli
- mcomix
- newelle
- ocrmypdf (python313Packages.ocrmypdf)
- ocrodjvu
- paperless-ngx
- pdfsandwich
- perlPackages.ImageOCRTesseract (perl5Packages.ImageOCRTesseract)
- pgsrip
- pipeworld-wrapped
- plakativ
- prio-wrapped
- python313Packages.argos-translate-files
- python313Packages.layoutparser
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.llm-pdf-to-images
- python313Packages.ocrmypdf_16
- python313Packages.opencv4Full
- python313Packages.paddleocr
- python313Packages.pdf2docx
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- python313Packages.pytesseract
- python313Packages.pytikz-allefeld
- python313Packages.svgdigitizer
- python313Packages.tesserocr
- python313Packages.unstructured-inference
- python313Packages.videocr
- python314Packages.cardimpose
- python314Packages.layoutparser
- python314Packages.llm-pdf-to-images
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- python314Packages.opencv4Full
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytesseract
- python314Packages.pytikz-allefeld
- python314Packages.svgdigitizer
- python314Packages.tesserocr
- python314Packages.unstructured-inference
- python314Packages.videocr
- rlama
- scantpaper
- spamassassin
- termpdfpy
- tesseract (tesseract5)
- textsnatcher
- tika
- typ2docx
- unstructured-api
- weblate
- xarcan
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

---

ccextractor
<pre> 1062 |                         int ret = process_non_multiprogram_general_loop(ctx,
      |                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1063 |                                                                         &amp;datalist,
      |                                                                         ~~~~~~~~~~
 1064 |                                                                         &amp;data_node,
      |                                                                         ~~~~~~~~~~~
 1065 |                                                                         &amp;dec_ctx,
      |                                                                         ~~~~~~~~~
 1066 |                                                                         &amp;enc_ctx,
      |                                                                         ~~~~~~~~~
 1067 |                                                                         &amp;min_pts,
      |                                                                         ~~~~~~~~~
 1068 |                                                                         ret,
      |                                                                         ~~~~
 1069 |                                                                         &amp;caps);
      |                                                                         ~~~~~~
/build/source/src/lib_ccx/general_loop.c:1062:29: note: &#x27;ret&#x27; was declared here
 1062 |                         int ret = process_non_multiprogram_general_loop(ctx,
      |                             ^~~
ninja: build stopped: subcommand failed.</pre>

gscan2pdf
<pre>t/90_MANIFEST.t ...............................

t/90_MANIFEST.t ............................... skipped: Need the git repository to compare the MANIFEST.
t/91_critic.t .................................

t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
t/99_pod.t ....................................
t/99_pod.t .................................... 1/29

t/99_pod.t .................................... ok

Test Summary Report
-------------------
t/380_cancel_user_defined_with_pids.t       (Wstat: 65280 (exited 255) Tests: 2 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 3 tests but ran 2.
Files=244, Tests=1175, 749 wallclock secs ( 0.95 usr  0.29 sys + 232.18 cusr 52.88 csys = 286.30 CPU)
Result: FAIL
Failed 1/244 test programs. 0/1175 subtests failed.
make: *** [Makefile:944: test_dynamic] Error 255</pre>
