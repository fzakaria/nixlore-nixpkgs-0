From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rpm-ostree: 2024.8 -> 2026.1
Date: Mon, 04 May 2026 14:03:08 +0000
Message-ID: <516518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516518
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this broken build on https://zh.fail/failed/by-maintainer/_.html (see also: [the ZHF campaign](https://github.com/NixOS/nixpkgs/issues/516381)), thought it would be nice to get fixed before the release.

Changelogs:
- https://github.com/coreos/rpm-ostree/releases/tag/v2024.9
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.1
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.2
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.3
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.4
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.5
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.6
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.7
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.8
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.9
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.10
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.11
- https://github.com/coreos/rpm-ostree/releases/tag/v2025.12
- https://github.com/coreos/rpm-ostree/releases/tag/v2026.1

Hydra job: https://hydra.nixos.org/build/326900030

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/516518
base-commit: b8b8208c95fa8ec83bd3b82e0529def22f94ff7e
