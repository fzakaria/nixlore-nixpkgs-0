From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mediawiki: 1.46.2 -> 1.46.3
Date: Thu, 19 Nov 2026 22:10:52 +0000
Message-ID: <590630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590630
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.wikimedia.org/hyperkitty/list/mediawiki-announce@lists.wikimedia.org/thread/LHSEHQXIZ6RE63D7NIOEREQXB26JJLLE/

Fixes:
CVE-2026-132657, CVE-2026-132670, CVE-2026-132671, CVE-2026-132672, CVE-2026-132673, CVE-2026-132674, CVE-2026-132675, CVE-2026-132676, CVE-2026-132677, CVE-2026-132680, CVE-2026-132681, CVE-2026-132682, CVE-2026-132685, CVE-2026-132686, CVE-2026-132687, CVE-2026-132688, CVE-2026-132693, CVE-2026-132694, CVE-2026-132696, CVE-2026-132706, CVE-2026-132707, CVE-2026-132708, CVE-2026-132709, CVE-2026-132710, CVE-2026-132711, CVE-2026-132712, CVE-2026-132713, CVE-2026-132714, CVE-2026-132715, CVE-2026-132717, CVE-2026-132718, CVE-2026-132719, CVE-2026-132720, CVE-2026-132726, CVE-2026-132728, CVE-2026-132730, CVE-2026-132735, CVE-2026-132736,

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590630
base-commit: 9736c9da7725b5c7d351ad522ff644c9c5b2157b
