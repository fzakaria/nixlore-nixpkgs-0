From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gpredict
Date: Tue, 15 Jul 2025 09:03:58 +0000
Message-ID: <425346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425346
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix-shell -p gpredict
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/dzi62cy65fdhwn12qx24kiqfzd14nmpm-gpredict-2.2.1.drv
building '/nix/store/dzi62cy65fdhwn12qx24kiqfzd14nmpm-gpredict-2.2.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/vhs0b4rxyf016ii8nwh3bphxvwp3y5hg-source
source root is source
Running phase: patchPhase
applying patch /nix/store/ds1jxfsc9xzygnm0298abbgjx0g0gi1g-fno-common.patch
patching file src/qth-data.h
applying patch /nix/store/b8y2mr3hz8405a9nywqhbmxs3p9sn65h-TLE-urls.patch
patching file src/sat-cfg.c
Hunk #1 succeeded at 223 (offset -1 lines).
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
aclocal: warning: couldn't open directory 'm4': No such file or directory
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
autoreconf: running: intltoolize --copy --force
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
configure.ac:6: warning: 'AM_CONFIG_HEADER': this macro is obsolete.
configure.ac:6: You should use the 'AC_CONFIG_HEADERS' macro instead.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
aclocal.m4:1268: AM_CONFIG_HEADER is expanded from...
configure.ac:6: the top level
configure.ac:17: warning: The macro 'AC_ISC_POSIX' is obsolete.
configure.ac:17: You should run autoupdate.
./lib/autoconf/specific.m4:732: AC_ISC_POSIX is expanded from...
configure.ac:17: the top level
configure.ac:18: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:18: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.ac:18: the top level
configure.ac:19: warning: The macro 'AC_PROG_INTLTOOL' is obsolete.
configure.ac:19: You should run autoupdate.
m4/intltool.m4:209: AC_PROG_INTLTOOL is expanded from...
configure.ac:19: the top level
configure.ac:19: warning: AM_NLS is m4_require'd but not m4_defun'd
m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
m4/intltool.m4:209: AC_PROG_INTLTOOL is expanded from...
configure.ac:19: the top level
configure.ac:20: warning: The macro 'AM_PROG_LIBTOOL' is obsolete.
configure.ac:20: You should run autoupdate.
m4/libtool.m4:101: AM_PROG_LIBTOOL is expanded from...
configure.ac:20: the top level
configure.ac:73: warning: The macro 'GLIB_GNU_GETTEXT' is obsolete.
configure.ac:73: You should run autoupdate.
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:73: the top level
configure.ac:73: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:73: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
aclocal.m4:73: GLIB_LC_MESSAGES is expanded from...
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:73: the top level
configure.ac:73: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:73: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
aclocal.m4:172: GLIB_WITH_NLS is expanded from...
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:73: the top level
configure.ac:73: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:73: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
aclocal.m4:172: GLIB_WITH_NLS is expanded from...
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:73: the top level
configure.ac:73: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
configure.ac:73: You should run autoupdate.
./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
aclocal.m4:172: GLIB_WITH_NLS is expanded from...
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:73: the top level
configure.ac:107: warning: AC_OUTPUT should be used without arguments.
configure.ac:107: You should run autoupdate.
configure:4820: error: possibly undefined macro: AM_NLS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
error: builder for '/nix/store/dzi62cy65fdhwn12qx24kiqfzd14nmpm-gpredict-2.2.1.drv' failed with exit code 1;
       last 25 log lines:
       > aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:73: the top level
       > configure.ac:73: warning: The macro 'AC_TRY_LINK' is obsolete.
       > configure.ac:73: You should run autoupdate.
       > ./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
       > lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
       > ./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
       > ./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
       > aclocal.m4:172: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:73: the top level
       > configure.ac:73: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
       > configure.ac:73: You should run autoupdate.
       > ./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
       > aclocal.m4:172: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:73: the top level
       > configure.ac:107: warning: AC_OUTPUT should be used without arguments.
       > configure.ac:107: You should run autoupdate.
       > configure:4820: error: possibly undefined macro: AM_NLS
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
       For full logs, run:
         nix log /nix/store/dzi62cy65fdhwn12qx24kiqfzd14nmpm-gpredict-2.2.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers


@markuskowa @CMCDragonkai @Pandapip1 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/425346
