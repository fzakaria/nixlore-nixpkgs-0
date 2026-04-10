From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-25.11] python3Packages.pymupdf: 1.26.7 -> 1.27.2
Date: Fri, 10 Apr 2026 18:36:56 +0000
Message-ID: <508692.c4225929885@nixpkgs.nixlore.dev>
In-Reply-To: <508692@nixpkgs.nixlore.dev>
References: <508692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508692#issuecomment-4225929885
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508692`
Commit: `2855a63cb12498328157b425f33c41d1d283ab07`

---
### `aarch64-darwin`

  :x: 24 packages failed to build:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist

  :white_check_mark: 38 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- lue
- lue.dist
- mcomix
- mcomix.dist
- plakativ
- plakativ.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- termpdfpy
- termpdfpy.dist

---

### Failing builds

* python312Packages.accelerate
* python312Packages.imageio-ffmpeg (in `postCheck` version matching with `ffmpeg`)
* python313Packages.accelerate
* python313Packages.imageio-ffmpeg (in `postCheck` version matching with `ffmpeg`)

These trigger the remaining failures.
