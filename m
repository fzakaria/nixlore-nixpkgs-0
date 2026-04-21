From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tauon: 8.2.2 -> 9.1.3, python3Packages.pysdl3: 0.9.8b9 -> 0.9.11b0
Date: Tue, 21 Apr 2026 01:35:35 +0000
Message-ID: <511947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511947
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated tauon to the latest version, and the dependency pysdl3, which is only used by tauon.

I didn't go through the process of enabling the new visualiser features, but that's probably worth doing in the future.

I set some env vars for the build as well as in the setup hook, since not having them causes a bunch of failed internet connections in the import check (although it does still build).

Maintainer: @jansol
Commits: <https://github.com/Taiko2k/Tauon/compare/v8.2.2...v9.1.3>
Release Changelogs: <https://github.com/Taiko2k/Tauon/releases>

I'm up to adding myself as a maintainer if you would like.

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
   - [x] run again after pysdl3 is no longer trying to reach out to network
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
   - Have not tested that doc hints work correctly.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/511947
base-commit: 39ec3ae8ff9d3815bc45c80f29b1ec15bf897ac2
