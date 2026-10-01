From: "nandedamana" <nandedamana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vara: init at 0.1.260926
Date: Thu, 01 Oct 2026 14:31:38 +0000
Message-ID: <569047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569047
X-GitHub-Login: nandedamana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minimalist digital painting application.

Vara is not an image editor, unlike GIMP or Photoshop. It probably isn't a kindergarten drawing program either, unlike TuxPaint. It belongs to the group of drawing applications like Krita and MyPaint, but with a limited number of features.

It is already available on Flathub and Snap Store. Been in active development and maintenance since 2023.

Home page and tarball/binball downloads: https://nandakumar.co.in/software/vara/

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Notes

- I built the package on Debian 13 using ` nix-build -A vara` inside the repo root. The application works as expected when invoked directly from `/nix/store/`, except a missing icon in the About Dialog.
- Suppressing a C compiler warning for non-const format strings, because they are false alarms as far as this source tarball is concerned.
- Vara is developed without any LLM assistance. `package.nix` was originally started by copying from pluma.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569047
base-commit: 0b5a4da9beb841a94b502a21b75d9225deb9dd99
