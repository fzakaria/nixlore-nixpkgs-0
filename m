From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] cp2k: 2025.2 -> 2026.1, update tblite, multicharge, dftd4, jonquil
Date: Tue, 16 Jun 2026 19:26:15 +0000
Message-ID: <532430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532430
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates many packages in the Grimme ecosystem and CP2K to its latest releases. They can not be updated separately as singular updates will break at least one of the other packages.

* CP2K https://github.com/cp2k/cp2k/releases/tag/v2026.1 (updated to current commit in master, which supports DFTD4 API 4.2. 2026.1 itself does not yet)
* Multicharge https://github.com/grimme-lab/multicharge/releases/tag/v0.5.0 and https://github.com/grimme-lab/multicharge/releases/tag/v0.4.0
* DFTD4
  * https://github.com/dftd4/dftd4/releases/tag/v4.2.0
  * https://github.com/dftd4/dftd4/releases/tag/v4.1.1
  * https://github.com/dftd4/dftd4/releases/tag/v4.0.2
  * https://github.com/dftd4/dftd4/releases/tag/v4.0.1
  * https://github.com/dftd4/dftd4/releases/tag/v4.0.0
  * https://github.com/dftd4/dftd4/releases/tag/v3.7.0
* Tblite https://github.com/tblite/tblite/releases/tag/v0.6.0
* Jonquil https://github.com/toml-f/jonquil/releases/tag/v0.3.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532430
base-commit: 805dc355c3c19ceca8b2dc2726d4f0414a64322e
