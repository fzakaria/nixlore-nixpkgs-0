From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] percona-xtrabackup_{8_4,8_0}: update to fix build with cmake4
Date: Tue, 14 Oct 2025 00:37:03 +0000
Message-ID: <451612.c3399537187@nixpkgs.nixlore.dev>
In-Reply-To: <451612@nixpkgs.nixlore.dev>
References: <451612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451612#issuecomment-3399537187
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451612`
Commit: [`2e64dde5648bdd6367d57bd4388b2c8b4fc0281c`](https://github.com/NixOS/nixpkgs/commit/2e64dde5648bdd6367d57bd4388b2c8b4fc0281c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e64dde5648bdd6367d57bd4388b2c8b4fc0281c..pull/451612/head))
Merge: [`52948221e127e15b9edec0567efa59e0a011facf`](https://github.com/NixOS/nixpkgs/commit/52948221e127e15b9edec0567efa59e0a011facf)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18480838586

---
### `x86_64-linux`

  :x: 1 package failed to build:

- percona-xtrabackup_8_0

  :white_check_mark: 1 package built:

- percona-xtrabackup (percona-xtrabackup_8_4)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- percona-xtrabackup (percona-xtrabackup_8_4)
- percona-xtrabackup_8_0

---

Error logs: `aarch64-linux`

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
