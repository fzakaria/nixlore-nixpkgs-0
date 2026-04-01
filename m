From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildkite-agent: 3.89.0 -> 3.121.0
Date: Wed, 01 Apr 2026 15:21:43 +0000
Message-ID: <505717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505717
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/buildkite/agent/releases/tag/v3.121.0
Diff: https://github.com/buildkite/agent/compare/v3.89.0...v3.121.0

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

## `nixpkgs-review` result for [#505717](https://github.com/NixOS/nixpkgs/pull/505717)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505717`
Commit: [`2ddafdee9a2207df0ff28d1a810ee4c86d2406b4`](https://github.com/NixOS/nixpkgs/commit/2ddafdee9a2207df0ff28d1a810ee4c86d2406b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ddafdee9a2207df0ff28d1a810ee4c86d2406b4..pull/505717/head))
Merge: [`fc89378508319486bf5b75034fbdcc6326253c8f`](https://github.com/NixOS/nixpkgs/commit/fc89378508319486bf5b75034fbdcc6326253c8f)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/23856396506

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- buildkite-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- buildkite-agent

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- buildkite-agent

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- buildkite-agent

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505717
base-commit: b606b2e43a921aacb2b7c74126b0802695eb75fb
