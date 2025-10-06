From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mupdf: fix build with enableCxx against Clang >= 20
Date: Mon, 06 Oct 2025 15:56:37 +0000
Message-ID: <449180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449180
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also fix `python3Packages.pymupdf` by disabling a test requiring network access

## `nixpkgs-review` result

build failures are due to unrelated failures in dependencies

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `a6dae01d158ffadfcec8f1c35420ee8a83f56dc9`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- khoj
- khoj.dist

  :x: 11 packages failed to build:

- kcc
- kcc.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- newelle
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist

  :white_check_mark: 53 packages built:

- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- librum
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

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449180
base-commit: 90fa540f071e8dec3cf7ce5fcf1692e1126ffe8a
