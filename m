From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [staging-26.05] poppler: 26.06.0 -> 26.10.0
Date: Fri, 02 Oct 2026 17:59:01 +0000
Message-ID: <569531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569531
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [26.07.0](https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-26.06.0...poppler-26.07.0)
- [26.08.0](https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-26.07.0...poppler-26.08.0)
- [26.09.0](https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-26.08.0...poppler-26.09.0)
- [26.10.0](https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-26.09.0...poppler-26.10.0)

Gdal needs some manual patching since master is already on `3.13+`.

Backports: #546126
Backports: #548228

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
    - [x] `cups-filters`
    - [x] `inkscape`
    - [x] `scribus`
    - [x] `gegl`
    - [x] `vips`
    - [x] `gdal`
    - [x] `python-poppler-qt5`
    - [x] `pkg-config`
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Successfully built the following dependencies:
  - [x] `atril`
  - [x] `diffpdf`
  - [x] `enlightenment.efl`
  - [x] `gimp`
  - [x] `kdePackages.calligra`
  - [x] `kdePackages.poppler`
  - [x] `libreoffice-collabora`
  - [x] `libreoffice-fresh`
  - [x]  `libreoffice-still`
  - [x] `miktex`
  - [x] `qpdfview`
  - [x] `python3Packages.python-poppler`
  - [x] `tumbler`
  - [x] `zathuraPkgs.zathura_pdf_poppler`
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569531
base-commit: f275619679c0870e89923b04bc60947fccb1e16b
