From: "asumbek" <asumbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: connman-gtk
Date: Thu, 17 Jul 2025 20:33:10 +0000
Message-ID: <426206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426206
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```bash
nix build --no-link --print-out-paths github:nixos/nixpkgs/nixos-unstable#connman-gtk
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302525425

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/1kkpsimgnpg1ib88nrzhqd6dn468vwlz-source
source root is source
Running phase: patchPhase
applying patch /nix/store/903hgjq22c54gx9hlsr6g7z6zkpj7bir-incompatible-pointer-type
patching file src/status.c
Hunk #1 succeeded at 119 (offset -1 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
configure.ac:15: installing 'config/compile'
configure.ac:6: installing 'config/install-sh'
configure.ac:6: installing 'config/missing'
Makefile.am: installing 'config/depcomp'
configure.ac:9: warning: AM_NLS is m4_require'd but not m4_defun'd
m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
configure.ac:9: the top level
configure.ac:15: warning: The macro 'GLIB_GNU_GETTEXT' is obsolete.
configure.ac:15: You should run autoupdate.
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:15: the top level
configure.ac:15: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:15: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
aclocal.m4:73: GLIB_LC_MESSAGES is expanded from...
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:15: the top level
configure.ac:15: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:15: You should run autoupdate.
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
configure.ac:15: the top level
configure.ac:15: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:15: You should run autoupdate.
./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
aclocal.m4:172: GLIB_WITH_NLS is expanded from...
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:15: the top level
configure.ac:15: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
configure.ac:15: You should run autoupdate.
./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
aclocal.m4:172: GLIB_WITH_NLS is expanded from...
aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:15: the top level
configure:3343: error: possibly undefined macro: AM_NLS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/fkxvlai6grfi6nngzgp0vahi235nhkq3-bash-5.2p37/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/4hj3rxmz8811dsibg49kkbjbpwp4zc72-connman-gtk-1.1.1
checking for a BSD-compatible install... /nix/store/yh10czs8i3ppbhz780ix1m2xw98g74j9-coreutils-9.7/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/yh10czs8i3ppbhz780ix1m2xw98g74j9-coreutils-9.7/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking whether make supports nested variables... (cached) yes
./configure: line 3343: AM_NLS: command not found
checking for intltool >= 0.35.0... 0.51.0 found
checking for intltool-update... /nix/store/whpx3ak6dj708356c4n69wz4vphsfxfd-intltool-0.51.0/bin/intltool-update
checking for intltool-merge... /nix/store/whpx3ak6dj708356c4n69wz4vphsfxfd-intltool-0.51.0/bin/intltool-merge
checking for intltool-extract... /nix/store/whpx3ak6dj708356c4n69wz4vphsfxfd-intltool-0.51.0/bin/intltool-extract
checking for xgettext... /nix/store/ahpkh0iffxhlk1nd48apj3kl4yfv2kb8-gettext-0.25/bin/xgettext
checking for msgmerge... /nix/store/ahpkh0iffxhlk1nd48apj3kl4yfv2kb8-gettext-0.25/bin/msgmerge
checking for msgfmt... /nix/store/ahpkh0iffxhlk1nd48apj3kl4yfv2kb8-gettext-0.25/bin/msgfmt
checking for gmsgfmt... /nix/store/ahpkh0iffxhlk1nd48apj3kl4yfv2kb8-gettext-0.25/bin/msgfmt
checking for perl... /nix/store/8vd16n83kbbvjrwqvcw0zv3dvws6yaga-perl-5.40.0/bin/perl
checking for perl >= 5.8.1... 5.40.0
checking for XML::Parser... ok
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for locale.h... yes
checking for LC_MESSAGES... yes
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyCurrent... no
checking for libintl.h... yes
checking for ngettext in libc... yes
checking for dgettext in libc... yes
checking for bind_textdomain_codeset... yes
checking for msgfmt... (cached) /nix/store/ahpkh0iffxhlk1nd48apj3kl4yfv2kb8-gettext-0.25/bin/msgfmt
checking for dcgettext... yes
checking if msgfmt accepts -c... yes
checking for gmsgfmt... (cached) /nix/store/ahpkh0iffxhlk1nd48apj3kl4yfv2kb8-gettext-0.25/bin/msgfmt
checking for xgettext... (cached) /nix/store/ahpkh0iffxhlk1nd48apj3kl4yfv2kb8-gettext-0.25/bin/xgettext
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking CFLAGS for maximum warnings... -Wall
checking pkg-config is at least version 0.22... yes
checking for gtk+-3.0 >= 3.10... yes
checking for glib-2.0 >= 2.0... yes
checking pkg-config is at least version 0.16... yes
checking for openconnect >= 5.99... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: error: cannot find input file: 'po/Makefile.in.in'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/komo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/komo/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/komo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/komo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/komo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/46y07b55mx7klhqw9sryjyz7jmc33z3i-lix-2.93.2/share`
 - nixpkgs: `/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source`

### Notify maintainers

@romildo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426206
