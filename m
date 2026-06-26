From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qwt: fix generated pkg-config file
Date: Fri, 26 Jun 2026 04:14:49 +0000
Message-ID: <535472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535472
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply a patch to fix the generated Qt6Qwt6.pc when qwt is built against Qt6. The file otherwise contains requires: for Qt5 libraries.

I didn't find a way to fetchpatch from sourceforge, so I extracted the patch from the git repo.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `d03bfa9cc2bfc0c2549e0a8275efec58ad8f6ef3`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- sonic-pi

  :white_check_mark: 23 packages built:

- elmerfem
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- gplates
- gr-dect2
- guglielmo
- kdePackages.qwt
- libsForQt5.qwt
- opl3bankeditor
- opn2bankeditor
- qctools
- qgis
- qgis-ltr
- qradiolink
- qstopmotion
- smuview
- testdisk-qt
- trunk-recorder

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535472
base-commit: 473400af6a3186f93d9de1787056486c29e7e75f
