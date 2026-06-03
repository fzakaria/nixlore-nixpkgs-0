From: "pretentiousUsername" <pretentiousUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] supercollider: 3.13.1 -> 3.14.1
Date: Wed, 03 Jun 2026 18:30:17 +0000
Message-ID: <527684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527684
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated SuperCollider from version 3.13.1 to version 3.14.1, and updated the SC community plugins to version 3.14.0 as well. With this update, I had to remove some of the patches used for 3.13.1, including the patch to change `SC_DATA_DIR` and `SC_PLUGIN_DIR`, and applied [a patch](https://github.com/supercollider/supercollider/pull/7290/changes) to let SC compile with Qt 6.11. (Thanks to dscheiber on the SC forums for [pointing this out](https://scsynth.org/t/building-supercollider-3-14-1-in-nixos/13344) to me.)

The goal now is to get SC to compile with `QtWebEngine`, which was disabled a few months ago.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/527684
base-commit: ee7c17dbafce8a6a1697a8848eae94cb0cd959f6
