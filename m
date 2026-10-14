From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mupdf, python3Packages.pymupdf: update to 1.28.x
Date: Wed, 14 Oct 2026 22:20:45 +0000
Message-ID: <573327.c6179786418@nixpkgs.nixlore.dev>
In-Reply-To: <573327@nixpkgs.nixlore.dev>
References: <573327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573327#issuecomment-6179786418
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573327 --checkout commit`
Commit: `e02a7fab6754b2637beab910433063e97a3c7c63`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- python313Packages.paddleocr

  ❌ 2 packages failed to build:

- apostrophe
- tests.texlive.binaries

  ✅ 123 packages built:

- advi
- cardimpose
- cat9-wrapped
- cbconvert
- cbconvert-gui
- censor
- beamerpresenter (beamerpresenter-mupdf)
- cups-browsed
- cups-filters
- apvlv
- avrdude
- fastcap
- fancy-cat
- foomatic-db
- foomatic-db-ppds
- gcs
- durden-wrapped
- auto-multiple-choice
- arcan-wrapped
- doujinshi-dl
- k2pdfopt
- arcan
- img2pdf
- foomatic-db-ppds-withNonfreeDb
- libcupsfilters
- libppd
- arcan-all-wrapped
- kcc
- llpp
- librum
- lue
- browsr
- manga-cli
- mcomix
- git-sim
- mupdf
- mupdf-headless
- avrdudess
- manim
- go-away
- manim-slides
- ocsinventory-agent
- ocrmypdf
- klipper-firmware
- pdf-cli
- klipper-flash
- ne
- pdfarranger
- perlPackages.NetCUPS (perl5Packages.NetCUPS)
- mmixware
- plakativ
- prio-wrapped
- ptouch-driver
- pdfalyzer
- pipeworld-wrapped
- babeldoc
- nuweb
- python313Packages.cardimpose
- python313Packages.img2pdf
- opentx
- pdf-mcp
- bluespec
- python313Packages.manim
- python313Packages.pdf2docx
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- python313Packages.llm-pdf-to-images
- convertx
- python313Packages.pytikz-allefeld
- python314Packages.cardimpose
- python314Packages.img2pdf
- python313Packages.llama-index-readers-file
- libretranslate
- python314Packages.llama-index-readers-s3
- python314Packages.llm-pdf-to-images
- python314Packages.argos-translate-files
- python313Packages.ocrmypdf
- python314Packages.ocrmypdf
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python313Packages.manimgl
- python314Packages.pytikz-allefeld
- python314Packages.manimgl
- ravedude
- qmk
- python314Packages.manim
- scantpaper
- splix
- rayforge
- sioyek
- termpdfpy
- system-config-printer
- python314Packages.svgdigitizer
- python313Packages.svgdigitizer
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- python314Packages.llama-index-readers-file
- newelle
- haskellPackages.reanimate
- tests.texlive.shebangs
- python313Packages.llama-index-readers-s3
- texpresso
- tinygo
- typ2docx
- python313Packages.libretranslate
- xarcan
- xyce
- python314Packages.libretranslate
- xyce-parallel
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf
- python313Packages.argos-translate-files
- zettlr
- paperless-ngx
- texliveMedium
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.hyphen-base
- texliveFull
- yosys-bluespec
- texliveFullWithDocs

---

tests.texlive.binaries
<pre>failed &#x27;latexminted --version&#x27; (exit code: 1)
  &gt; Traceback (most recent call last):
  &gt;   File &quot;/nix/store/dhk25sw18ij357nrarrly0cym1b1wgbp-texlive-binaries/bin/latexminted&quot;, line 373, in &lt;module&gt;
  &gt;     main()
  &gt;     ~~~~^^
  &gt;   File &quot;/nix/store/1h4g9gk2dywwigh2rdchjm3mpdlzm27q-minted-3.7.0-tex/scripts/minted/latexminted-0.6.0-py3-none-any.whl/latexminted/cmdline.py&quot;, line 148, in main
  &gt;     parser.add_command(&#x27;batch&#x27;, help=&#x27;Batch process highlight, styledef, and clean&#x27;, func=batch)
  &gt;     ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  &gt;   File &quot;/nix/store/1h4g9gk2dywwigh2rdchjm3mpdlzm27q-minted-3.7.0-tex/scripts/minted/latexminted-0.6.0-py3-none-any.whl/latexminted/cmdline.py&quot;, line 41, in add_command
  &gt;     parser = self._command_subparsers.add_parser(name, help=help)
  &gt;   File &quot;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/argparse.py&quot;, line 1272, in add_parser
  &gt;     parser = self._parser_class(**kwargs)
  &gt; TypeError: ArgParser.__init__() got an unexpected keyword argument &#x27;color&#x27;
tested 463 binaries: 19 ignored, 2 broken, 1 failed</pre>
