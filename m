From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] mysql80: 8.0.45 -> 8.0.46
Date: Fri, 29 May 2026 12:42:05 +0000
Message-ID: <521295.c4575125182@nixpkgs.nixlore.dev>
In-Reply-To: <521295@nixpkgs.nixlore.dev>
References: <521295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521295#issuecomment-4575125182
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test succeeds on Linux aarch64, other build failures are unrelated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521295 --additional-package mysql80.tests`
Commit: `0b80d02bb877e373f27e640e8a360f881fd3a520`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- mysql-workbench
- percona-xtrabackup (percona-xtrabackup_8_4)
- percona-xtrabackup_8_0

  :white_check_mark: 26 packages built:

- exim
- libmysqlconnectorcpp
- mylvmbackup
- mysql80
- mysql80.tests
- opendmarc
- percona-toolkit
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

---

percona-xtrabackup
<pre>[ 26%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/uregexc.cpp.o
[ 26%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/uregex.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/uregion.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/usearch.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/uspoof_build.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/uspoof_conf.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/uspoof.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/uspoof_impl.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/utf16collationiterator.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/utf8collationiterator.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/utmscale.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/utrans.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/vtzone.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/vzone.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/zonemeta.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/zrule.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/ztrans.cpp.o
[ 27%] Linking CXX static library libicui18n.a
[ 27%] Built target icui18n
make: *** [Makefile:156: all] Error 2</pre>

percona-xtrabackup_8_0
<pre>[ 25%] Building CXX object extra/icu/CMakeFiles/icuuc.dir/icu-release-73-1/source/common/utrie.cpp.o
[ 25%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/utmscale.cpp.o
[ 25%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/utrans.cpp.o
[ 25%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/vtzone.cpp.o
[ 25%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/vzone.cpp.o
[ 25%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/zonemeta.cpp.o
[ 25%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/zrule.cpp.o
[ 26%] Building CXX object extra/icu/CMakeFiles/icui18n.dir/icu-release-73-1/source/i18n/ztrans.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icuuc.dir/icu-release-73-1/source/common/utrie_swap.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icuuc.dir/icu-release-73-1/source/common/uts46.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icuuc.dir/icu-release-73-1/source/common/utypes.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icuuc.dir/icu-release-73-1/source/common/uvector.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icuuc.dir/icu-release-73-1/source/common/uvectr32.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icuuc.dir/icu-release-73-1/source/common/uvectr64.cpp.o
[ 27%] Building CXX object extra/icu/CMakeFiles/icuuc.dir/icu-release-73-1/source/common/wintz.cpp.o
[ 27%] Linking CXX static library libicui18n.a
[ 27%] Built target icui18n
[ 27%] Linking CXX static library libicuuc.a
[ 27%] Built target icuuc
make: *** [Makefile:156: all] Error 2</pre>
