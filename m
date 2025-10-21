From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mysql80: 8.0.43 -> 8.0.44, mysql84: 8.4.6 -> 8.4.7
Date: Tue, 21 Oct 2025 20:47:06 +0000
Message-ID: <454338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454338
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2025-53054
* CVE-2025-53053
* CVE-2025-53044
* CVE-2025-53045
* CVE-2025-53062
* CVE-2025-53069
* CVE-2025-53040
* CVE-2025-53042

https://www.oracle.com/security-alerts/cpuoct2025.html#AppendixMSQL

Changes:
https://dev.mysql.com/doc/relnotes/mysql/8.4/en/news-8-4-7.html
https://dev.mysql.com/doc/relnotes/mysql/8.0/en/news-8-0-44.html

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## `nixpkgs-review` result (no new failures)

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454338`
Commit: `9a28cade70d5a9fea018d794d9ce70eb3b276159`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- sympa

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
- perlPackages.DBDmysql (perl540Packages.DBDmysql)
- perlPackages.DBDmysql.devdoc (perl540Packages.DBDmysql.devdoc)
- perlPackages.MinionBackendmysql (perl540Packages.MinionBackendmysql)
- perlPackages.MinionBackendmysql.devdoc (perl540Packages.MinionBackendmysql.devdoc)
- perlPackages.Mojomysql (perl540Packages.Mojomysql)
- perlPackages.Mojomysql.devdoc (perl540Packages.Mojomysql.devdoc)
- perlPackages.PerconaToolkit (perl540Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl540Packages.Testmysqld)
- perlPackages.Testmysqld.devdoc (perl540Packages.Testmysqld.devdoc)
- perlPackages.maatkit (perl540Packages.maatkit)
- python312Packages.mysql-connector
- python312Packages.mysql-connector.dist
- python313Packages.mysql-connector
- python313Packages.mysql-connector.dist
- sqitchMysql
- sqlite3-to-mysql
- sqlite3-to-mysql.dist
- vep
- zoneminder

---

Error logs: `x86_64-linux`

sympa
<pre>find: &#x27;po/sympa/add-lang.pl&#x27;: No such file or directory
applying patch /nix/store/npcmkdk30if0xgwkbcysvdlfkfn7sa0j-make-docs.patch
patching file doc/Makefile.am
Hunk #1 succeeded at 93 (offset 10 lines).
Running phase: autoreconfPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;autoreconfPhase&quot; }
autoreconf: export WARNINGS=
autoreconf: Entering directory &#x27;.&#x27;
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
configure.ac:30: warning: macro &#x27;AM_PO_SUBDIRS&#x27; not found in library
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/0vbv3qlfrn930grhv1wc9a9xmwflmjca-autoconf-2.72/bin/autoconf --force
configure.ac:30: error: possibly undefined macro: AM_PO_SUBDIRS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0vbv3qlfrn930grhv1wc9a9xmwflmjca-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454338
base-commit: 22a895a70f477eabe55d94e516b86f3a5be078b9
