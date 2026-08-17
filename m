From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport 26.05] tesseract: 5.5.2 -> 5.5.3
Date: Mon, 17 Aug 2026 18:22:50 +0000
Message-ID: <552705.c5318583079@nixpkgs.nixlore.dev>
In-Reply-To: <552705@nixpkgs.nixlore.dev>
References: <552705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552705#issuecomment-5318583079
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552705`
Commit: [`a787de6c9df670497ddc7f43973709f1724303ae`](https://github.com/NixOS/nixpkgs/commit/a787de6c9df670497ddc7f43973709f1724303ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a787de6c9df670497ddc7f43973709f1724303ae..pull/552705/head))
Merge: [`c47d4a3aec57506150fe12e5b2d45cd1b6f69a15`](https://github.com/NixOS/nixpkgs/commit/c47d4a3aec57506150fe12e5b2d45cd1b6f69a15)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/32029659486/attempts/1

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- ccextractor
- gscan2pdf
- python313Packages.tesserocr
- python314Packages.tesserocr
- scantpaper
- tdarr
- tdarr-node
- tdarr-server
- weblate

  :white_check_mark: 82 packages built:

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
- python314Packages.unstructured-inference
- python314Packages.videocr
- rlama
- spamassassin
- termpdfpy
- tesseract (tesseract5)
- textsnatcher
- tika
- typ2docx
- unstructured-api
- xarcan
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- almanah
- ccextractor
- evolution
- evolution-ews
- evolutionWithPlugins
- gscan2pdf
- paperless-ngx
- python313Packages.tesserocr
- scantpaper
- spamassassin
- tdarr
- tdarr-node
- tdarr-server
- weblate

  :white_check_mark: 68 packages built:

- apvlv
- arcan
- arcan-all-wrapped
- arcan-wrapped
- browsr
- cardimpose (python313Packages.cardimpose)
- cat9-wrapped
- censor
- cosmic-reader
- crow-translate
- durden-wrapped
- gimagereader
- gimagereader-qt
- gnome-frog
- gradia
- invoice2data
- kcc
- kdePackages.skanpage
- kdePackages.spectacle
- libretranslate (python313Packages.libretranslate)
- liteparse
- lue
- manga-cli
- mcomix
- newelle
- ocrmypdf (python313Packages.ocrmypdf)
- ocrodjvu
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
- python313Packages.pdf2docx
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- python313Packages.pytesseract
- python313Packages.pytikz-allefeld
- python313Packages.svgdigitizer
- python313Packages.videocr
- python314Packages.cardimpose
- python314Packages.layoutparser
- python314Packages.llm-pdf-to-images
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytesseract
- python314Packages.pytikz-allefeld
- python314Packages.svgdigitizer
- python314Packages.tesserocr
- python314Packages.videocr
- rlama
- termpdfpy
- tesseract (tesseract5)
- textsnatcher
- tika
- typ2docx
- xarcan
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- ccextractor
- censor
- manga-cli
- tdarr
- tdarr-node
- tdarr-server
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

  :white_check_mark: 36 packages built:

- cardimpose (python313Packages.cardimpose)
- invoice2data
- liteparse
- lue
- mcomix
- ocrmypdf (python313Packages.ocrmypdf)
- paperless-ngx
- pgsrip
- plakativ
- python313Packages.llm-pdf-to-images
- python313Packages.ocrmypdf_16
- python313Packages.opencv4Full
- python313Packages.pdf2docx
- python313Packages.pymupdf
- python313Packages.pymupdf4llm
- python313Packages.pytesseract
- python313Packages.pytikz-allefeld
- python313Packages.tesserocr
- python313Packages.videocr
- python314Packages.cardimpose
- python314Packages.llm-pdf-to-images
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- python314Packages.opencv4Full
- python314Packages.pdf2docx
- python314Packages.pymupdf
- python314Packages.pymupdf4llm
- python314Packages.pytesseract
- python314Packages.pytikz-allefeld
- python314Packages.tesserocr
- python314Packages.videocr
- spamassassin
- termpdfpy
- tesseract (tesseract5)
- tika
- typ2docx

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- ccextractor
- censor
- manga-cli
- tdarr
- tdarr-node
- tdarr-server
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

  :white_check_mark: 48 packages built:

- browsr
- cardimpose (python313Packages.cardimpose)
- invoice2data
- libretranslate (python313Packages.libretranslate)
- liteparse
- lue
- mcomix
- ocrmypdf (python313Packages.ocrmypdf)
- paperless-ngx
- pgsrip
- plakativ
- python313Packages.argos-translate-files
- python313Packages.layoutparser
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.llm-pdf-to-images
- python313Packages.ocrmypdf_16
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
- spamassassin
- termpdfpy
- tesseract (tesseract5)
- tika
- typ2docx
- unstructured-api
