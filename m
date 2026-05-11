From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mysql84: 8.4.8 -> 8.4.9
Date: Mon, 11 May 2026 21:15:07 +0000
Message-ID: <519154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519154
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://dev.mysql.com/doc/relnotes/mysql/8.4/en/news-8-4-9.html

Fixes CVE-2026-34270
Fixes CVE-2026-34271
Fixes CVE-2026-34276
Fixes CVE-2026-34308
Fixes CVE-2026-22009
Fixes CVE-2026-22017
Fixes CVE-2026-34303
Fixes CVE-2025-14017
Fixes CVE-2026-34318
Fixes CVE-2026-34317
Fixes CVE-2025-14017
Fixes CVE-2026-34318
Fixes CVE-2026-34317
Fixes CVE-2026-34319
Fixes CVE-2026-22004
Fixes CVE-2026-34304
Fixes CVE-2026-35236
Fixes CVE-2026-35237
Fixes CVE-2026-35238
Fixes CVE-2026-35239
Fixes CVE-2026-21998
Fixes CVE-2026-22005
Fixes CVE-2026-22002
Fixes CVE-2026-35240
Fixes CVE-2026-22015
Fixes CVE-2026-22001

https://www.oracle.com/security-alerts/cpuapr2026.html#AppendixMSQL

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519154`
Commit: `c0cef1c5dd6137791260d0eb8d7d55726939571c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vep

  :white_check_mark: 34 packages built:

- exim
- libmysqlconnectorcpp
- longview
- mylvmbackup
- mysql-workbench
- mysql84
- mysql84.static
- opendmarc
- opendmarc.bin
- opendmarc.dev
- opendmarc.doc
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.DBDmysql.devdoc (perl5Packages.DBDmysql.devdoc)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- perlPackages.MinionBackendmysql.devdoc (perl5Packages.MinionBackendmysql.devdoc)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.Mojomysql.devdoc (perl5Packages.Mojomysql.devdoc)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.Testmysqld.devdoc (perl5Packages.Testmysqld.devdoc)
- perlPackages.maatkit (perl5Packages.maatkit)
- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- python314Packages.mysql-connector
- python314Packages.mysql-connector.dist
- sqitchMysql
- sqlit-tui
- sqlit-tui.dist
- sqlite3-to-mysql
- sqlite3-to-mysql.dist
- sympa
- zoneminder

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519154
base-commit: ac5661656f8eaf3708a5c420802a8e2cd63f5b9a
