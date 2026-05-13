From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] [25.11] pocketbase: 0.33.0 -> 0.37.5
Date: Wed, 13 May 2026 18:42:15 +0000
Message-ID: <519881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519881
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/pocketbase/pocketbase/blob/v0.37.5/CHANGELOG.md
diff: https://github.com/pocketbase/pocketbase/compare/v0.33.0...v0.37.5

Backports #465176
Backports #469097
Backports #473200
Backports #480615
Backoprts #482808
Backports #487382
Backports #487704 (partially)
Backports #492382
Backports #494924
Backports #497778
Backports #503084
Backports #506149
Backports #508795
Backports #511316
Backports #513955
Backports #516972

Closes #519717

nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519881`
Commit: [`32d5eb2c16ba9d01b8bd6f6213fee8616556b892`](https://github.com/NixOS/nixpkgs/commit/32d5eb2c16ba9d01b8bd6f6213fee8616556b892) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32d5eb2c16ba9d01b8bd6f6213fee8616556b892..pull/519881/head))
Merge: [`59adaf935082f26bd5fed4cb1d1860e2b91aebe5`](https://github.com/NixOS/nixpkgs/commit/59adaf935082f26bd5fed4cb1d1860e2b91aebe5)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25819534577

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pocketbase

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pocketbase

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pocketbase

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pocketbase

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519881
base-commit: 6dd26cccd1a8329c30587305257a05c2989047f7
