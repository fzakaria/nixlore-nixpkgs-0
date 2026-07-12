From: "maximsmol" <maximsmol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waterfox-bin: init at 6.6.16.1
Date: Sun, 12 Jul 2026 19:06:47 +0000
Message-ID: <541154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541154
X-GitHub-Login: maximsmol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces a binary package for [Waterfox,](https://www.waterfox.com/) which is a fork of Firefox. The derivation is based on derivations for Firefox (which is canonical but old) and Librewolf (which seems to be the most popular of the forks).

Superseeds #388679, which is missing an updater script and diverges from the Firefox derivation more.

Also note #475318, which is a derivation that builds from source.

---

Need some committer to pick this up as a maintainer. See https://github.com/NixOS/nixpkgs/pull/388679/files#r2136057166 for context

---

Note: WebGPU loads but renders incorrectly

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux (unsupported)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541154
base-commit: 6d1069829bf8c2e9e1ffe0a89a65bbc50b8375cc
