From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] poppler: 26.06.0 -> 26.09.0
Date: Sat, 01 Aug 2026 21:35:40 +0000
Message-ID: <548228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548228
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.freedesktop.org/poppler/poppler/-/raw/e661b7b61a1b1feeb3193e5eced6274cc03e0ffa/NEWS
diff: https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-26.06.0...e661b7b61a1b1feeb3193e5eced6274cc03e0ffa

Closes: #564871 (except [CVE-2026-93311](https://nvd.nist.gov/vuln/detail/CVE-2026-93311)?)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
  - [x] `kdePackages.calligra` (with #548178)
  - [x] `kdePackages.poppler`
  - [x] `libreoffice-collabora`
  - [x] `libreoffice-stable`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/548228
base-commit: 10a679b628b776d84a68105a464127176e37a37a
