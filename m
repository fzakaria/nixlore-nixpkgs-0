From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spacetimedb: 2.8.3 -> 2.10.0
Date: Tue, 08 Sep 2026 12:40:09 +0000
Message-ID: <561249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561249
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/clockworklabs/SpacetimeDB/releases/tag/v2.9.0
- https://github.com/clockworklabs/SpacetimeDB/releases/tag/v2.10.0

Version and hash bump only. The rusty_v8 pin (145.0.0) and the git dependency set in `Cargo.lock` are unchanged.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests` (the crate test suite runs in `checkPhase`, plus `versionCheckHook`).
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` (`spacetime --version`, `spacetimedb-standalone --version`).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561249
base-commit: 176536f0c39bab4b411bb5440a19664b17e58fb9
