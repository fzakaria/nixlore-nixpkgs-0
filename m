From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arti: 2.7.0 -> 2.8.0
Date: Thu, 05 Nov 2026 07:56:18 +0000
Message-ID: <583505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583505
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrades Arti from 2.7.0 to 2.8.0, which includes a number of improvements as well as security fixes.

This upgrade also contains a small fix for equix, because the upstream commit b0d9cca made a fix with which cargo-auditable is unhappy. The upstream fix however is good and the problem is a well-known bug in the cargo-auditable tooling, for which we already apply fixes right within this package.

Fixes:
RUSTSEC-2026-0385, RUSTSEC-2026-0387, RUSTSEC-2026-0391, RUSTSEC-2026-0403, RUSTSEC-2026-0399, RUSTSEC-2026-0396, RUSTSEC-2026-0406, RUSTSEC-2026-0395, RUSTSEC-2026-0405, RUSTSEC-2026-0404, RUSTSEC-2026-0397, RUSTSEC-2026-0402, RUSTSEC-2026-0400, RUSTSEC-2026-0401, TROVE-2026-070

Release announcement:
https://blog.torproject.org/arti_2_8_0_released/

Changelog:
https://gitlab.torproject.org/tpo/core/arti/-/blob/main/CHANGELOG.md

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583505
base-commit: 04feb63f3f5cd49da3fad931e8f50a1ccf646d83
