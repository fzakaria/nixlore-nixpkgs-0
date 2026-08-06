From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vpkedit: 4.4.2 -> 5.0.0-beta.4
Date: Thu, 06 Aug 2026 03:22:36 +0000
Message-ID: <549738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549738
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates VPKEdit to the latest version ([v5.0.0-beta.4](https://github.com/craftablescience/VPKEdit/releases/tag/v5.0.0.4)).

I used the open [vpkedit: 4.4.2 -> 5.0.0-beta.1](https://github.com/NixOS/nixpkgs/pull/445121) PR as a base, updated it to 5.0.0.4 and did various cleanup.

For generating the dependencies list the package is now using a modified version of the currently unmerged [fetchcontent2flatpak.py](https://github.com/underscorejoser/MareTF/blob/4968d457674bcda3c6f92c54b0b1c70a33829dd8/.build-aux/fetchcontent2flatpak.py) by underscorejoser for [MareTF](https://github.com/craftablescience/MareTF).

To solve an issue with the GUI on certain configurations involving NVIDIA and Wayland, it is now wrapped using a modified version of the [wrapper](https://github.com/underscorejoser/VPKEdit/blob/a80172e6be76ba269980610c67d5326768c13441/install/linux/wrapper.in) proposed by underscorejoser.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `b0ee7257b7d298e6dc025b1ab08cc9525d41dcba`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vpkedit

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549738
base-commit: a7a799449d205c4f37311a493da91fbab5ca54e7
