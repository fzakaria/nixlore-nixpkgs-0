From: "User-Aditya-Dhyani" <User-Aditya-Dhyani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kronosnet: 1.33 -> 1.35
Date: Tue, 28 Jul 2026 15:09:10 +0000
Message-ID: <546721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546721
X-GitHub-Login: User-Aditya-Dhyani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #544623 and fixes #544133

Wireshark added as a dependency in upstream kronosnet repository in v1.34 which defaults to "true" by default.
Owing to this, wireshark (and subsequently glib) added as optional dependencies using withWiresharkDissector (default: "false" to keep the closure small) argument for kronosnet v1.35

Release Notes:
  https://github.com/kronosnet/kronosnet/releases/tag/v1.35
  https://github.com/kronosnet/kronosnet/releases/tag/v1.34

Affected maintainers:
  cc @ryantm

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (ran nixosTests/pacemaker as that was the only Test found between kronosnet and its dependent corosync)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/546721
base-commit: 77b6844e880f83804f0d2eabd7ad09b7ff3e5980
