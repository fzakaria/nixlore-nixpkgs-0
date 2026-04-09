From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: drop
Date: Thu, 09 Apr 2026 12:33:41 +0000
Message-ID: <507865.r4081899625@nixpkgs.nixlore.dev>
In-Reply-To: <507865@nixpkgs.nixlore.dev>
References: <507865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507865#pullrequestreview-4081899625
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks OK, I think it can go as is.

cc @leona-ya and @osnyx as Percona Server maintainers: we are going to need to also drop `percona-server_8_0` since it is aligned on the same support timeline.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507865`
Commit: `b6fe5a9ce2e0fa2a1faa56a55ef4bcaae90bf1d2`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- vep

  :white_check_mark: 33 packages built:

- exim
- libmysqlconnectorcpp
- longview
- mylvmbackup
- mysql-workbench
- opendmarc
- opendmarc.bin
- opendmarc.dev
- opendmarc.doc
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- percona-xtrabackup_8_0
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

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
