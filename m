From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mysql84: 8.4.10 -> 8.4.11
Date: Thu, 30 Jul 2026 19:26:39 +0000
Message-ID: <547503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547503
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://dev.mysql.com/doc/relnotes/mysql/8.4/en/news-8-4-11.html

Fixes:
* CVE-2026-60163
* CVE-2026-60315
* CVE-2026-61094
* CVE-2026-60316
* CVE-2026-60178
* CVE-2026-60585
* CVE-2026-61109
* CVE-2026-47064
* CVE-2026-60183
* CVE-2026-60332
* CVE-2026-60331
* CVE-2026-60747
* CVE-2026-47052
* CVE-2026-60145
* CVE-2026-47023
* CVE-2026-60177
* CVE-2026-60182
* CVE-2026-46936
* CVE-2026-60186
* CVE-2026-47012
* CVE-2026-60184
* CVE-2026-60185
* CVE-2026-60187
* CVE-2026-60188
* CVE-2026-60189
* CVE-2026-60191
* CVE-2026-61096
* CVE-2026-61081
* CVE-2026-60190

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547503 --additional-package mysql84.tests`
Commit: `782d32e6c88d4e8b88aea1d5ea6b5ab4e9151718`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vep

  :white_check_mark: 25 packages built:

- exim
- libmysqlconnectorcpp
- longview
- mylvmbackup
- mysql-workbench
- mysql84
- mysql84.tests.mysql
- mysql84.tests.mysql-root-can-be-kept-insecure
- mysql84.tests.mysql-secure-root-by-default
- opendmarc
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.maatkit (perl5Packages.maatkit)
- python313Packages.mysql-connector-python
- python314Packages.mysql-connector-python
- sqitchMysql
- sqlit-tui
- sqlite3-to-mysql
- sympa
- zoneminder

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547503
base-commit: f7dee31f2accbd6f18b5b92c8cd821de5c20218b
