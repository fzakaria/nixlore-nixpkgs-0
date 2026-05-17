From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.11] mysql80: 8.0.45 -> 8.0.46
Date: Sun, 17 May 2026 16:50:45 +0000
Message-ID: <521295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521295
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://dev.mysql.com/doc/relnotes/mysql/8.0/en/news-8-0-46.html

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
Fixes CVE-2026-34293
Fixes CVE-2026-34267
Fixes CVE-2026-34278

https://www.oracle.com/security-alerts/cpuapr2026.html#AppendixMSQL

Not-cherry-picked-because: mysql80 has been dropped on unstable.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521295`
Commit: `0b80d02bb877e373f27e640e8a360f881fd3a520`

---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- exim
- libmysqlconnectorcpp
- longview
- mylvmbackup
- mysql-workbench
- mysql80
- opendmarc
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- percona-xtrabackup_8_0
- perl538Packages.DBDmysql
- perl538Packages.MinionBackendmysql
- perl538Packages.Mojomysql
- perl538Packages.PerconaToolkit
- perl538Packages.Testmysqld
- perl538Packages.maatkit
- perlPackages.DBDmysql (perl540Packages.DBDmysql)
- perlPackages.MinionBackendmysql (perl540Packages.MinionBackendmysql)
- perlPackages.Mojomysql (perl540Packages.Mojomysql)
- perlPackages.PerconaToolkit (perl540Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl540Packages.Testmysqld)
- perlPackages.maatkit (perl540Packages.maatkit)
- python312Packages.mysql-connector
- python313Packages.mysql-connector
- sqitchMysql
- sqlite3-to-mysql
- sympa
- vep
- zoneminder

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521295
base-commit: ed26090ee48529a77cf7bf2fdaa9667784e85db1
