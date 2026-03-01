From: "sauricat" <sauricat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pebl: init at 2.3.0
Date: Sun, 01 Mar 2026 02:25:45 +0000
Message-ID: <495398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495398
X-GitHub-Login: sauricat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[PEBL](https://pebl.sourceforge.net/), or "Psychology Experiment Building Language" in its full form, is a free programming language and execution environment designed specifically for creating psychology experiments. It provides both AppImage and build-from-[source](https://github.com/stmueller/pebl), the latter of which I packaged in this submission, more suitable for our distro.

I don't know why the author chose to invent a DSL to write psychology tests, and it's pretty glitchy. However, concerning its niche, irreplaceable significance in conducting psychological tests, I still would like to submit it as a new package for NixOS, and act as its maintainer.

Run after build/shell:
```bash
pebl2 $(dirname $(which pebl2))/../pebl2/battery/affectgrid/affectgrid.pbl
```
This sample demonstrates its capability of launching specific `pbl` scripts. Only the basic function of this binary.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/495398
base-commit: c41b02578316fac7dadfa99740c465a13214c02b
