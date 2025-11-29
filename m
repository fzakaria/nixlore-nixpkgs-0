From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf: disable tests that fail on Darwin, adopt
Date: Sat, 29 Nov 2025 15:58:50 +0000
Message-ID: <466035.c3591770130@nixpkgs.nixlore.dev>
In-Reply-To: <466035@nixpkgs.nixlore.dev>
References: <466035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466035#issuecomment-3591770130
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466035`
Commit: [`6b588c20457a6e5729be124ec2dd62ee97620fcb`](https://github.com/NixOS/nixpkgs/commit/6b588c20457a6e5729be124ec2dd62ee97620fcb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b588c20457a6e5729be124ec2dd62ee97620fcb..pull/466035/head))
Merge: [`1e5ff62a620e8a87fc365a775d448b58f7c3d591`](https://github.com/NixOS/nixpkgs/commit/1e5ff62a620e8a87fc365a775d448b58f7c3d591)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19785749694

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist

  :white_check_mark: 54 packages built:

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
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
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
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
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
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist

  :white_check_mark: 54 packages built:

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
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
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
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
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
