From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildkite-agent-metrics: 5.12.2 -> 5.12.3
Date: Sat, 23 May 2026 02:15:53 +0000
Message-ID: <523210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523210
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/buildkite/buildkite-agent-metrics/releases/tag/v5.12.3
Diff: https://github.com/buildkite/buildkite-agent-metrics/compare/v5.12.2...v5.12.3

I also added myself as a maintainer of the package since it didn't have one.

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

## `nixpkgs-review` result for [#523210](https://github.com/NixOS/nixpkgs/pull/523210)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523210`
Commit: [`4c06d98fbecd35f4450deccd3819a02784ce74ba`](https://github.com/NixOS/nixpkgs/commit/4c06d98fbecd35f4450deccd3819a02784ce74ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c06d98fbecd35f4450deccd3819a02784ce74ba..pull/523210/head))
Merge: [`45faa312db731a4ad5850f7010ccbc830af772f3`](https://github.com/NixOS/nixpkgs/commit/45faa312db731a4ad5850f7010ccbc830af772f3)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/26320839882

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
GitHub: https://github.com/NixOS/nixpkgs/pull/523210
base-commit: 5b7208347331325864ba6aa9cac94e18279a3b73
