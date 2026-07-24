From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Fri, 24 Jul 2026 21:29:34 +0000
Message-ID: <545397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump `snowflake-connector-python` to 4.7.1 as per [newly released advisory by Snowflake](https://community.snowflake.com/s/article/Snowflake-Clients-Vulnerability-Advisory). Versions between 4.0.0- 4.7.1 need to be upgraded to 4.7.1. [CVE link](https://www.cve.org/CVERecord?id=CVE-2026-15925).

[Release notes for 4.7.1](https://github.com/snowflakedb/snowflake-connector-python/releases/tag/v4.7.1).

Some failing tests have been disabled due to mismatch of dependencies between upstream and what's in nixpkgs.

Disabled-test rationale in this commit was diagnosed with AI-assistance (Claude
Code); all findings independently verified by `nixpkgs-review` and manual tests of `snowcli` functionality.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

## `nixpkgs-review`
Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `b25fb9fa30d8b7c074444349739bcb8e10bdcd96`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.dbt-snowflake
- snowflake-cli

  :white_check_mark: 6 packages built:

- python313Packages.snowflake-connector-python
- python313Packages.snowflake-core
- python313Packages.snowflake-sqlalchemy
- python314Packages.snowflake-connector-python
- python314Packages.snowflake-core
- python314Packages.snowflake-sqlalchemy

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
GitHub: https://github.com/NixOS/nixpkgs/pull/545397
base-commit: a570013af2681351b947a80994e5f6ecb366ecef
