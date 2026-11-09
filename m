From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] xtb/Grimme updates
Date: Mon, 09 Nov 2026 15:33:52 +0000
Message-ID: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the packages in the quantum chemistry tight binding ecosystem to their latest releases. Notably this includes

* mctc-lib: 0.5.1 -> 0.7.0
  * https://github.com/grimme-lab/mctc-lib/releases/tag/v0.5.2
  * https://github.com/grimme-lab/mctc-lib/releases/tag/v0.6.0
  * https://github.com/grimme-lab/mctc-lib/releases/tag/v0.6.1
  * https://github.com/grimme-lab/mctc-lib/releases/tag/v0.7.0
* multicharge: 0.5.0 -> 0.6.0
  * https://github.com/grimme-lab/multicharge/releases/tag/v0.6.0
* dftd4: 4.2.0 -> 4.3.1
  * https://github.com/dftd4/dftd4/releases/tag/v4.3.0
  * https://github.com/dftd4/dftd4/releases/tag/v4.3.1
* ddx: init at 1.0.2
  * https://github.com/ddsolvation/ddX
* tblite: 0.6.0 -> 0.8.0, addition of trexio, hdf5 and mpi support
  *  https://github.com/tblite/tblite/releases/tag/v0.7.0
  * https://github.com/tblite/tblite/releases/tag/v0.8.0
* xtb: 6.7.1 -> 6.8.0
  * https://github.com/grimme-lab/xtb/releases/tag/v6.8.0
* cp2k: 2026.2 -> 2026.2-unstable-2026-11-05 to support the new tblite API, addition of MLIPs via Torch added
* libxc: 7.0.0 -> 7.1.2
  * https://gitlab.com/libxc/libxc/-/releases/7.1.0
  * https://gitlab.com/libxc/libxc/-/releases/7.1.1
  * https://gitlab.com/libxc/libxc/-/releases/7.1.2

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585531
base-commit: 9faf70c0d33d3263c90588daac78c8a58beaea83
