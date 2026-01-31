From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] zathura: 0.5.14 -> 2026.02.09
Date: Sat, 31 Jan 2026 08:29:54 +0000
Message-ID: <485577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485577
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- girara: 0.4.5 -> 2026.02.04
https://github.com/pwmt/girara/compare/0.4.5...2026.02.04
- zathuraPackages.zathura_core: 0.5.14 -> 2026.02.09
https://github.com/pwmt/zathura/compare/0.5.14...2026.02.09
- zathuraPkgs.zathura_cb: 0.1.12 -> 2026.02.03
https://github.com/pwmt/zathura-cb/compare/0.1.12...2026.02.03
- zathuraPkgs.zathura_djvu: 0.2.11 -> 2026.02.03
https://github.com/pwmt/zathura-djvu/compare/0.2.11...2026.02.03
- zathuraPkgs.zathura_pdf_poppler: 0.3.4 -> 2026.02.03
https://github.com/pwmt/zathura-pdf-poppler/compare/0.3.4...2026.02.03
- zathuraPkgs.zathura_pdf_mupdf: 0.4.6 -> 2026.02.03
https://github.com/pwmt/zathura-pdf-mupdf/compare/0.4.6...2026.02.03
- zathuraPkgs.zathura_ps: 0.2.9 -> 2026.02.03
https://github.com/pwmt/zathura-ps/compare/0.2.9...2026.02.03

Also adds `passthru.updateScript` to all of these packages that didn't already have it.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/485577
base-commit: 525e7938fed892ff2f51c18971843a00730c7970
