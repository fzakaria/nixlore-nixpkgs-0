From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.11] redis: 8.6.3 -> 8.6.4
Date: Fri, 12 Jun 2026 11:57:08 +0000
Message-ID: <531015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531015
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/redis/releases/tag/8.6.4
diff: https://github.com/redis/redis/compare/8.6.3...8.6.4

Not a cherry-pick since master is already on `8.8.0`.

nixpkgs-review-gha
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 531015`
Commit: [`427b192becafc58ad339ef74aee1c0d7a7ed74be`](https://github.com/NixOS/nixpkgs/commit/427b192becafc58ad339ef74aee1c0d7a7ed74be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/427b192becafc58ad339ef74aee1c0d7a7ed74be..pull/531015/head))
Merge: [`4cf7b0705be1e2fd4f029f1cecf4b1469719911c`](https://github.com/NixOS/nixpkgs/commit/4cf7b0705be1e2fd4f029f1cecf4b1469719911c)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/27414330819

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- redis

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- redis

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/531015
base-commit: 90476eec2753addfd157e9016fee14e712448a9c
