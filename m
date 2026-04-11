From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mupdf: 1.27.0 -> 1.27.2
Date: Sat, 11 Apr 2026 11:06:09 +0000
Message-ID: <508937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508937
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MuPDF 1.27.2 Release (2026-02-20)

Add ImageMask operation in image rewriter.
SText vector merging, and 'fuzzy-vectors' option.
SText corruption fixes.
SText Depth First Search iterator fixes.

MuPDF 1.27.1 Release (2026-02-05)

Several optimizations, tweaks, and fixes to the structured text device text extraction.
Improve table-hunting code in structured text device.
Import image-rafting code from layout project to the structured text device.
Fix bug causing FitR link destination rectangles to remain untransformed.
Fix bug causing xps rendering to enter eternal loop.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508937
base-commit: 205b13add2e6479dfabb3ad5fc8c296c69aa6159
