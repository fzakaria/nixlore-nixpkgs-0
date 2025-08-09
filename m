From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] mysql80: 8.0.42 -> 8.0.43, mysql84: 8.4.5 -> 8.4.6
Date: Sat, 09 Aug 2025 13:25:57 +0000
Message-ID: <431975.r3102955437@nixpkgs.nixlore.dev>
In-Reply-To: <431975@nixpkgs.nixlore.dev>
References: <431975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431975#pullrequestreview-3102955437
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good., tests succeed.

The build failure is not related to this upgrade.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431975`
Commit: `f49d03ac7b772c2634e8ddbce186a8e9c1d1100c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vep

  :white_check_mark: 45 packages built:

- exim
- libmysqlconnectorcpp
- longview
- mylvmbackup
- mysql-workbench
- mysql80
- mysql80.static
- mysql84
- mysql84.static
- opendmarc
- opendmarc.bin
- opendmarc.dev
- opendmarc.doc
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- percona-xtrabackup_8_0
- perl538Packages.DBDmysql
- perl538Packages.DBDmysql.devdoc
- perl538Packages.MinionBackendmysql
- perl538Packages.MinionBackendmysql.devdoc
- perl538Packages.Mojomysql
- perl538Packages.Mojomysql.devdoc
- perl538Packages.PerconaToolkit
- perl538Packages.Testmysqld
- perl538Packages.Testmysqld.devdoc
- perl538Packages.maatkit
- perl540Packages.DBDmysql
- perl540Packages.DBDmysql.devdoc
- perl540Packages.MinionBackendmysql
- perl540Packages.MinionBackendmysql.devdoc
- perl540Packages.Mojomysql
- perl540Packages.Mojomysql.devdoc
- perl540Packages.PerconaToolkit
- perl540Packages.Testmysqld
- perl540Packages.Testmysqld.devdoc
- perl540Packages.maatkit
- python312Packages.mysql-connector
- python312Packages.mysql-connector.dist
- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- sqitchMysql
- sqlite3-to-mysql
- sqlite3-to-mysql.dist
- sympa
- zoneminder

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
