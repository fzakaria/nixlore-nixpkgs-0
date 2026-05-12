From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql84: 8.4.8 -> 8.4.9
Date: Tue, 12 May 2026 00:54:17 +0000
Message-ID: <519154.c4426354336@nixpkgs.nixlore.dev>
In-Reply-To: <519154@nixpkgs.nixlore.dev>
References: <519154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519154#issuecomment-4426354336
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519154`
Commit: [`c0cef1c5dd6137791260d0eb8d7d55726939571c`](https://github.com/NixOS/nixpkgs/commit/c0cef1c5dd6137791260d0eb8d7d55726939571c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0cef1c5dd6137791260d0eb8d7d55726939571c..pull/519154/head))
Merge: [`9b47351bfc44ce1454e3c6bdc1e67f89694f8a4a`](https://github.com/NixOS/nixpkgs/commit/9b47351bfc44ce1454e3c6bdc1e67f89694f8a4a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25701129789

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- sqlit-tui
- sqlit-tui.dist
- vep

  :white_check_mark: 32 packages built:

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
- sqlite3-to-mysql
- sqlite3-to-mysql.dist
- sympa
- zoneminder

---

Error logs: `x86_64-linux`

sqlit-tui
<pre>│ ❱ 1005 │   │   return self.query_one(&quot;#query-input&quot;, QueryTextArea)          │
│   1006 │                                                                     │
│   1007 │   @property                                                         │
│   1008 │   def results_table(self) -&gt; SqlitDataTable:                        │
│                                                                              │
│ ╭───────────────────────── locals ─────────────────────────╮                 │
│ │ self = SSMSTUI(                                          │                 │
│ │        │   title=&#x27;sqlit&#x27;,                                │                 │
│ │        │   classes={                                     │                 │
│ │        │   │   &#x27;-theme-tokyo-night&#x27;,                     │                 │
│ │        │   │   &#x27;-dark-mode&#x27;                              │                 │
│ │        │   },                                            │                 │
│ │        │   pseudo_classes={&#x27;dark&#x27;, &#x27;focus&#x27;}              │                 │
│ │        )                                                 │                 │
│ ╰──────────────────────────────────────────────────────────╯                 │
╰──────────────────────────────────────────────────────────────────────────────╯
NoMatches: No nodes match &#x27;#query-input&#x27; on Screen(id=&#x27;_default&#x27;)
=========================== short test summary info ============================
FAILED tests/ui/keybindings/test_visual_mode.py::TestVisualModeOperators::test_visual_yank - textual.css.query.NoMatches: No nodes match &#x27;#query-input&#x27; on Screen(id=&#x27;_d...
==== 1 failed, 1359 passed, 656 skipped, 2 deselected in 472.04s (0:07:52) =====</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vep

  :white_check_mark: 33 packages built:

- exim
- libmysqlconnectorcpp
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

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 28 packages built:

- libmysqlconnectorcpp
- mysql84
- mysql84.static
- opendmarc
- opendmarc.bin
- opendmarc.dev
- opendmarc.doc
- percona-toolkit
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
