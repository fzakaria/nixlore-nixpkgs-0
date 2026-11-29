From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ocrmypdf: 17.13.0 -> 17.14.2
Date: Sun, 29 Nov 2026 23:58:48 +0000
Message-ID: <586831.c7264870158@nixpkgs.nixlore.dev>
In-Reply-To: <586831@nixpkgs.nixlore.dev>
References: <586831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586831#issuecomment-7264870158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building sane-backends on 3fdc06c3f3be9f93c4b872764f30372495f0cc58, I get
```
Using udevCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/ywidwnvh3bb4mjqknq6x21n72wikrk66-source
source root is source
Running phase: patchPhase
applying patch /nix/store/s0n5bd8ximlz84fdazri58vdy8fkmydn-8acc267d5f4049d8438456821137ae56e91baea9.patch
patching file sanei/sanei_thread.c
applying patch /nix/store/2vixwcff0j5d58jw94sqj4fm6g38bqsd-fbf80b0fc1d262ed40d4b49dd53c14707083ef60.patch
patching file backend/escl/escl_capabilities.c
patching file backend/escl/escl_newjob.c
applying patch /nix/store/i245pc38g83348cqk6n4z6n7mp9k6jvm-d04d17b456d9847021b6df6eb08a3419a75172cf.patch
patching file backend/gphoto2.c
applying patch /nix/store/1japh4ldb1350qkcny73p418690cd0bs-ebd4d82bd7a6b8c57870dbfb492e4c186cf584d8.patch
patching file backend/gphoto2.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: running: autopoint --force
Copying file ABOUT-NLS
Copying file config.rpath
Copying file m4/codeset.m4
Copying file m4/extern-inline.m4
Copying file m4/fcntl-o.m4
Copying file m4/gettext.m4
Copying file m4/glibc2.m4
Copying file m4/glibc21.m4
Copying file m4/iconv.m4
Copying file m4/intdiv0.m4
Copying file m4/intl.m4
Copying file m4/intldir.m4
Copying file m4/intlmacosx.m4
Copying file m4/intmax.m4
Copying file m4/inttypes-pri.m4
Copying file m4/inttypes_h.m4
Copying file m4/lcmessage.m4
Copying file m4/lib-ld.m4
Copying file m4/lib-link.m4
Copying file m4/lib-prefix.m4
Copying file m4/lock.m4
Copying file m4/longlong.m4
Copying file m4/nls.m4
Copying file m4/po.m4
Copying file m4/printf-posix.m4
Copying file m4/progtest.m4
Copying file m4/size_max.m4
Copying file m4/stdint_h.m4
Copying file m4/threadlib.m4
Copying file m4/uintmax_t.m4
Copying file m4/visibility.m4
Copying file m4/wchar_t.m4
Copying file m4/wint_t.m4
Copying file m4/xsize.m4
Copying file po/Makefile.in.in
Copying file po/Makevars.template
Copying file po/Rules-quot
Copying file po/boldquot.sed
Copying file po/en@boldquot.header
Copying file po/en@quot.header
Copying file po/insert-header.sin
Copying file po/quot.sed
Copying file po/remove-potcdate.sin
autoreconf: running: aclocal --force -I m4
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
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: configure.ac: not running autopoint a second time
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/5wj6qj1i7cc5x6d5rr93q4gxcyhnijip-autoconf-2.73/bin/autoconf --force
configure.ac:42: warning: The macro 'AC_PROG_CC_C99' is obsolete.
configure.ac:42: You should run autoupdate.
./lib/autoconf/c.m4:1788: AC_PROG_CC_C99 is expanded from...
configure.ac:42: the top level
configure.ac:53: warning: The macro 'AC_PROG_GCC_TRADITIONAL' is obsolete.
configure.ac:53: You should run autoupdate.
./lib/autoconf/c.m4:1802: AC_PROG_GCC_TRADITIONAL is expanded from...
configure.ac:53: the top level
configure.ac:197: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:197: You should run autoupdate.
./lib/autoconf/headers.m4:664: AC_HEADER_STDC is expanded from...
configure.ac:197: the top level
autoreconf: running: /nix/store/5wj6qj1i7cc5x6d5rr93q4gxcyhnijip-autoconf-2.73/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:56: installing './ar-lib'
configure.ac:37: installing './compile'
configure.ac:57: installing './config.guess'
configure.ac:57: installing './config.sub'
configure.ac:13: installing './install-sh'
configure.ac:13: installing './missing'
Makefile.am: installing './INSTALL'
backend/Makefile.am:36: warning: '%'-style pattern rules are a GNU make extension
backend/Makefile.am:40: warning: '%'-style pattern rules are a GNU make extension
backend/Makefile.am: installing './depcomp'
doc/Makefile.am:92: warning: escaping \# comment markers is not portable
parallel-tests: installing './test-driver'
autoreconf: configure.ac: not running make: --make not given
autoreconf: Leaving directory '.'
patching file tools/Makefile.in
Hunk #1 FAILED at 586.
1 out of 1 hunk FAILED -- saving rejects to file tools/Makefile.in.rej
```
