From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rumdl: 0.1.39 -> 0.1.42
Date: Fri, 13 Mar 2026 10:46:15 +0000
Message-ID: <499523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499523
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates rumdl to 0.1.42 manually. nixpkgs-update for 0.1.47 is stopped by the rustc issue, so I am updating to the last buildable version:
  - https://nixpkgs-update-logs.nix-community.org/rumdl/2026-03-12.log

rumdl 0.1.43 and later versions require rustc 1.94.0. It has not reached the master branch yet:
  - https://github.com/rvben/rumdl/commit/7298ad0fe2cdb1093a16f4bcff79a523fe480a20
  - https://github.com/rvben/rumdl/blob/v0.1.42/Cargo.toml#L5
  - https://github.com/rvben/rumdl/blob/v0.1.43/Cargo.toml#L5
  - https://nixpkgs-tracker.ocfox.me/?pr=497298

Diff: https://github.com/rvben/rumdl/compare/v0.1.39...v0.1.42

Changelog: https://github.com/rvben/rumdl/blob/v0.1.42/CHANGELOG.md

cc @Hasnep

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499523
base-commit: 0492b8e2fc6064da4fcc93914c809888fd2a4fee
