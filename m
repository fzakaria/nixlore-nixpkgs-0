From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildkite-agent-metrics: 5.10.0 -> 5.12.2
Date: Tue, 05 May 2026 02:46:19 +0000
Message-ID: <516714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516714
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/buildkite/buildkite-agent-metrics/releases/tag/v5.12.2
Diff: https://github.com/buildkite/buildkite-agent-metrics/compare/v5.10.0...v5.12.2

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

## `nixpkgs-review` result for [#516714](https://github.com/NixOS/nixpkgs/pull/516714)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516714`
Commit: [`ebfb435d2e2d337e7576157be547fd6a85e22b83`](https://github.com/NixOS/nixpkgs/commit/ebfb435d2e2d337e7576157be547fd6a85e22b83) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ebfb435d2e2d337e7576157be547fd6a85e22b83..pull/516714/head))
Merge: [`023a968a6bcf6d3125527e29bb308866dc8ee1ae`](https://github.com/NixOS/nixpkgs/commit/023a968a6bcf6d3125527e29bb308866dc8ee1ae)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/25355784659

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- buildkite-agent-metrics
- buildkite-agent-metrics.lambda

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- buildkite-agent-metrics
- buildkite-agent-metrics.lambda

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- buildkite-agent-metrics
- buildkite-agent-metrics.lambda

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- buildkite-agent-metrics
- buildkite-agent-metrics.lambda

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516714
base-commit: 8d92991a187ed11bfdf77b436c37cd3af6d1a367
