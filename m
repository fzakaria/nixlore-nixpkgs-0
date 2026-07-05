From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] mysql84: 8.4.9 -> 8.4.10
Date: Sun, 05 Jul 2026 20:09:33 +0000
Message-ID: <538733.r4631931777@nixpkgs.nixlore.dev>
In-Reply-To: <538733@nixpkgs.nixlore.dev>
References: <538733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538733#pullrequestreview-4631931777
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538733 --additional-package mysql84.tests`
Commit: `f8819929758fd5db02a1f3d96ef2378bdb5dcabc`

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
- python313Packages.mysql-connector
- python314Packages.mysql-connector
- sqitchMysql
- sqlit-tui
- sqlite3-to-mysql
- sympa
- zoneminder

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
