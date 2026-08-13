From: "aaqaishtyaq" <aaqaishtyaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iay: 0.5.0 -> 0.5.1
Date: Thu, 13 Aug 2026 18:10:07 +0000
Message-ID: <552369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552369
X-GitHub-Login: aaqaishtyaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update `iay` from 0.5.0 to 0.5.1.

- Release: https://github.com/aaqaishtyaq/iay/releases/tag/v0.5.1
- Diff: https://github.com/aaqaishtyaq/iay/compare/v0.5.0...v0.5.1

Patch release; notable fix: cwd shortening (`IAY_SHORTEN_CWD`) no longer mangles the home directory into single letters (e.g. `/h/user`) when `IAY_EXPAND_TILDE=1` is set, and home-directory detection no longer panics if `$HOME` is unset.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (crate's own `cargo test` suite runs during the Nix build's check phase, all passing)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (not applicable, minor patch release)
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Disclosure per the automation/AI policy: this update (version bump, hash refresh, local build/test verification, and this PR description) was prepared with the assistance of Claude Code (an LLM-based coding tool), by me, the package maintainer (@aaqaishtyaq), who reviewed the diff and build/test output before submitting.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552369
base-commit: cd6c449f9e36a9f131e5db74679f7e6621d18081
