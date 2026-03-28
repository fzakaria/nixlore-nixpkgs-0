From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fleet: 4.81.0 -> 4.82.2
Date: Sat, 28 Mar 2026 20:28:45 +0000
Message-ID: <504484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504484
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-34389, CVE-2026-29180, CVE-2026-26060, CVE-2026-34386, CVE-2026-34391, CVE-2026-26061, CVE-2026-34387 and CVE-2026-34388.

Fixes https://github.com/NixOS/nixpkgs/issues/504467
Fixes https://github.com/NixOS/nixpkgs/issues/504468
Fixes https://github.com/NixOS/nixpkgs/issues/504469
Fixes https://github.com/NixOS/nixpkgs/issues/504462
Fixes https://github.com/NixOS/nixpkgs/issues/504463
Fixes https://github.com/NixOS/nixpkgs/issues/504464
Fixes https://github.com/NixOS/nixpkgs/issues/504465
Fixes https://github.com/NixOS/nixpkgs/issues/504466

Changes:
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.82.2
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.82.1
https://github.com/fleetdm/fleet/releases/tag/fleet-v4.82.0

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504484`
Commit: `9558d0908463fdc277d1301172b6602e50d3d2af`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fleet
- fleetctl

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
GitHub: https://github.com/NixOS/nixpkgs/pull/504484
base-commit: 713f69443883882a730121e6156caac1be2921ba
