From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.pygame-ce: 2.5.6 -> 2.5.7, & more fixes
Date: Tue, 28 Apr 2026 14:41:34 +0000
Message-ID: <514437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514437
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.pygame-ce: 2.5.6 -> 2.5.7**
  - Diff: https://github.com/pygame-community/pygame-ce/compare/2.5.6...2.5.7
  - Changelog: https://github.com/pygame-community/pygame-ce/releases/tag/2.5.7
- **python3Packages.pettingzoo: 1.25.0 -> 1.26.1**
  - Diff: https://github.com/Farama-Foundation/PettingZoo/compare/1.25.0...1.26.1
  - Changelog: https://github.com/Farama-Foundation/PettingZoo/releases/tag/1.26.1
- **python3Packages.pygame-gui: cleanup, fix**
- **python3Packages.pysdl2: 0.9.17-unstable-2025-04-03 -> 0.9.17-unstable-2025-11-18**
- **python3Packages.pytmx: cleanup**

---

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514437
base-commit: ea4c20b1d2b03b6eaf189013cdeed44c1bedfe93
