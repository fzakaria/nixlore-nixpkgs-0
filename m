From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildkite-agent: 3.121.0 -> 3.124.0
Date: Sat, 02 May 2026 22:30:01 +0000
Message-ID: <515983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515983
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/buildkite/agent/releases/tag/v3.124.0
Diff: https://github.com/buildkite/agent/compare/v3.121.1...v3.124.0

This PR also adds me as a maintainer so I can better help with supporting this package (previous update to this package was made by me: #505717)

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---

## `nixpkgs-review` result for [#515983](https://github.com/NixOS/nixpkgs/pull/515983)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515983`
Commit: [`a49877d00fb070260cd0f6962fbe6175c218834e`](https://github.com/NixOS/nixpkgs/commit/a49877d00fb070260cd0f6962fbe6175c218834e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a49877d00fb070260cd0f6962fbe6175c218834e..pull/515983/head))
Merge: [`0f164a9c96fe3738523dae313e5b9ac74059e59a`](https://github.com/NixOS/nixpkgs/commit/0f164a9c96fe3738523dae313e5b9ac74059e59a)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/25263692465

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- buildkite-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- buildkite-agent

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- buildkite-agent

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- buildkite-agent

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
GitHub: https://github.com/NixOS/nixpkgs/pull/515983
base-commit: 2f8de8866cf50ed2d0598f17148bd52fc34f73ba
