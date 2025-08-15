From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libgda5
Date: Fri, 15 Aug 2025 09:17:50 +0000
Message-ID: <433945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433945
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build libgda5

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303381444

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/ck1277kkm7qlidvd1a8yf02skkz0kd73-libgda-5.2.10.tar.xz
source root is libgda-5.2.10
setting SOURCE_DATE_EPOCH to timestamp 1604883669 of file "libgda-5.2.10/ChangeLog"
Running phase: patchPhase
applying patch /nix/store/x92hpllg20ifxqkbxx8q89b36998iriz-9859479884fad5f39e6c37e8995e57c28b11b1b9.diff
patching file m4/mysql.m4
applying patch /nix/store/4a8zq5v2lfc42znhaib2vi95rqasck3m-CVE-2021-39359.patch
patching file providers/web/gda-web-provider.c
applying patch /nix/store/a32fjk93fj3smn5kzl8bj93pqv7b5vp1-0001-gcc14-fix.patch
patching file m4/bdb.m4
patching file m4/firebird.m4
patching file m4/ldap.m4
patching file m4/mdbtools.m4
Hunk #1 succeeded at 145 (offset 4 lines).
patching file m4/mysql.m4
patching file m4/oracle.m4
Hunk #1 succeeded at 131 (offset -9 lines).
patching file m4/postgresql.m4
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
m4/mdbtools.m4:253: warning: macro 'AM_ICONV' not found in library
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
libtoolize: Consider adding '-I m4' to ACLOCAL_AMFLAGS in Makefile.am.
autoreconf: running: intltoolize --copy --force
You should update your 'aclocal.m4' by running aclocal.
autoreconf: running: gtkdocize --copy
autoreconf: running: aclocal --force 
m4/mdbtools.m4:253: warning: macro 'AM_ICONV' not found in library
autoreconf: running: /nix/store/garr3nwr5apsl5nb1v8jn90sp1bz1bl3-autoconf-2.72/bin/autoconf --force
configure.ac:124: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:124: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.ac:124: the top level
configure.ac:152: warning: The macro 'GLIB_GNU_GETTEXT' is obsolete.
configure.ac:152: You should run autoupdate.
aclocal.m4:782: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:882: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:152: the top level
configure.ac:152: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:152: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
aclocal.m4:467: GLIB_LC_MESSAGES is expanded from...
aclocal.m4:782: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:882: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:152: the top level
configure.ac:152: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:152: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
aclocal.m4:566: GLIB_WITH_NLS is expanded from...
aclocal.m4:782: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:882: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:152: the top level
configure.ac:152: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:152: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
aclocal.m4:566: GLIB_WITH_NLS is expanded from...
aclocal.m4:782: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:882: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:152: the top level
configure.ac:152: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
configure.ac:152: You should run autoupdate.
./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
aclocal.m4:566: GLIB_WITH_NLS is expanded from...
aclocal.m4:782: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:882: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:152: the top level
configure:27886: error: possibly undefined macro: AM_ICONV
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/garr3nwr5apsl5nb1v8jn90sp1bz1bl3-autoconf-2.72/bin/autoconf failed with exit status: 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05.20230818.abcdef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@Bot-wxt1221

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433945
