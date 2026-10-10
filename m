From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.rsyslog
Date: Sat, 10 Oct 2026 01:57:49 +0000
Message-ID: <572315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572315
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Checkout `nixpkgs` at commit `e7439b6b14ad3cc35d05608ebca9bce01a25f5f8`.
2. Enter the `nix-repl`.
3. Run `:lf .`
4. Run `:b legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.rsyslog`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/x630ip7v8028ghdbhycnn0gq9p8li28v-rsyslog-8.2608.0.tar.gz
source root is rsyslog-8.2608.0
setting SOURCE_DATE_EPOCH to timestamp 1787067808 of file "rsyslog-8.2608.0/.tarball-version"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/34mi4xgj2g4266ch6i0021lbqpnbzdr7-CVE-2026-78002.patch
patching file grammar/rainerscript.c
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: no obvious need to run autopoint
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
autoreconf: configure.ac: no need to run autopoint (confirmed)
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/3pj0qks6vl7namn8vr0m5sms89f4wg8m-autoconf-2.73/bin/autoconf --force
configure.ac:44: warning: AC_PROG_LEX without either yywrap or noyywrap is obsolete
./lib/autoconf/programs.m4:744: _AC_PROG_LEX is expanded from...
./lib/autoconf/programs.m4:737: AC_PROG_LEX is expanded from...
configure.ac:44: the top level
configure.ac:47: warning: The macro 'AC_PROG_CC_C99' is obsolete.
configure.ac:47: You should run autoupdate.
./lib/autoconf/c.m4:1788: AC_PROG_CC_C99 is expanded from...
configure.ac:47: the top level
configure.ac:51: warning: The macro 'AC_LIBTOOL_DLOPEN' is obsolete.
configure.ac:51: You should run autoupdate.
m4/ltoptions.m4:114: AC_LIBTOOL_DLOPEN is expanded from...
configure.ac:51: the top level
configure.ac:51: warning: AC_LIBTOOL_DLOPEN: Remove this warning and the call to _LT_SET_OPTION when you
configure.ac:51: put the 'dlopen' option into LT_INIT's first parameter.
./lib/autoconf/general.m4:2490: AC_DIAGNOSE is expanded from...
m4/ltoptions.m4:114: AC_LIBTOOL_DLOPEN is expanded from...
configure.ac:51: the top level
configure.ac:54: warning: The macro 'AC_PROG_LIBTOOL' is obsolete.
configure.ac:54: You should run autoupdate.
m4/libtool.m4:100: AC_PROG_LIBTOOL is expanded from...
configure.ac:54: the top level
configure.ac:202: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:202: You should run autoupdate.
./lib/autoconf/headers.m4:664: AC_HEADER_STDC is expanded from...
configure.ac:202: the top level
configure.ac:258: warning: The macro 'AC_HEADER_TIME' is obsolete.
configure.ac:258: You should run autoupdate.
./lib/autoconf/headers.m4:703: AC_HEADER_TIME is expanded from...
configure.ac:258: the top level
configure.ac:273: warning: The macro 'AC_PROG_GCC_TRADITIONAL' is obsolete.
configure.ac:273: You should run autoupdate.
./lib/autoconf/c.m4:1802: AC_PROG_GCC_TRADITIONAL is expanded from...
configure.ac:273: the top level
configure.ac:275: warning: The macro 'AC_TYPE_SIGNAL' is obsolete.
configure.ac:275: You should run autoupdate.
./lib/autoconf/types.m4:804: AC_TYPE_SIGNAL is expanded from...
configure.ac:275: the top level
configure.ac:326: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:326: You should run autoupdate.
./lib/autoconf/general.m4:2903: AC_TRY_COMPILE is expanded from...
configure.ac:326: the top level
configure.ac:369: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:369: You should run autoupdate.
./lib/autoconf/general.m4:3053: AC_TRY_RUN is expanded from...
lib/m4sugar/m4sh.m4:689: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:696: AS_IF is expanded from...
./lib/autoconf/general.m4:2305: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2326: AC_CACHE_CHECK is expanded from...
m4/atomic_operations.m4:10: RS_ATOMIC_OPERATIONS is expanded from...
configure.ac:369: the top level
configure.ac:370: warning: The macro 'AC_TRY_RUN' is obsolete.
configure.ac:370: You should run autoupdate.
./lib/autoconf/general.m4:3053: AC_TRY_RUN is expanded from...
lib/m4sugar/m4sh.m4:689: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:696: AS_IF is expanded from...
./lib/autoconf/general.m4:2305: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2326: AC_CACHE_CHECK is expanded from...
m4/atomic_operations_64bit.m4:10: RS_ATOMIC_OPERATIONS_64BIT is expanded from...
configure.ac:370: the top level
configure.ac:1057: warning: The macro 'AC_TRY_LINK' is obsolete.
configure.ac:1057: You should run autoupdate.
./lib/autoconf/general.m4:2976: AC_TRY_LINK is expanded from...
lib/m4sugar/m4sh.m4:696: AS_IF is expanded from...
configure.ac:1057: the top level
configure.ac:1777: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:1777: You should run autoupdate.
./lib/autoconf/general.m4:2903: AC_TRY_COMPILE is expanded from...
m4/ac_check_define.m4:15: AX_CHECK_DEFINED is expanded from...
configure.ac:1777: the top level
configure.ac:1797: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:1797: You should run autoupdate.
./lib/autoconf/general.m4:2903: AC_TRY_COMPILE is expanded from...
m4/ac_check_define.m4:15: AX_CHECK_DEFINED is expanded from...
configure.ac:1797: the top level
configure.ac:2314: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.ac:2314: You should run autoupdate.
./lib/autoconf/general.m4:2903: AC_TRY_COMPILE is expanded from...
configure.ac:2314: the top level
autoreconf: running: /nix/store/3pj0qks6vl7namn8vr0m5sms89f4wg8m-autoconf-2.73/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:41: installing './compile'
configure.ac:9: installing './missing'
compat/Makefile.am: installing './depcomp'
tests/Makefile.am:2829: warning: es-basic-server.log was already defined in condition ENABLE_ELASTICSEARCH_TESTS_MINIMAL and ENABLE_TESTBENCH, which includes condition ENABLE_ELASTICSEARCH_TESTS_MINIMAL and ENABLE_TESTBENCH and HAVE_VALGRIND ...
tests/Makefile.am:2819: ... 'es-basic-server.log' previously defined here
tests/Makefile.am:2830: warning: elasticsearch-stop.log was already defined in condition ENABLE_ELASTICSEARCH_TESTS_MINIMAL and ENABLE_TESTBENCH, which includes condition ENABLE_ELASTICSEARCH_TESTS_MINIMAL and ENABLE_TESTBENCH and HAVE_VALGRIND ...
tests/Makefile.am:2822: ... 'elasticsearch-stop.log' previously defined here
tests/Makefile.am:2837: warning: es-basic-server.log was already defined in condition ENABLE_ELASTICSEARCH_TESTS_MINIMAL and ENABLE_TESTBENCH, which includes condition ENABLE_ELASTICSEARCH_TESTS_MINIMAL and ENABLE_HELGRIND and ENABLE_TESTBENCH and HAVE_VALGRIND ...
tests/Makefile.am:2819: ... 'es-basic-server.log' previously defined here
tests/Makefile.am:2838: warning: elasticsearch-stop.log was already defined in condition ENABLE_ELASTICSEARCH_TESTS_MINIMAL and ENABLE_TESTBENCH, which includes condition ENABLE_ELASTICSEARCH_TESTS_MINIMAL and ENABLE_HELGRIND and ENABLE_TESTBENCH and HAVE_VALGRIND ...
tests/Makefile.am:2822: ... 'elasticsearch-stop.log' previously defined here
tests/Makefile.am:2867: warning: elasticsearch-stop.log was already defined in condition ENABLE_ELASTICSEARCH_TESTS and ENABLE_TESTBENCH, which includes condition ENABLE_ELASTICSEARCH_TESTS and ENABLE_IMPSTATS and ENABLE_TESTBENCH ...
tests/Makefile.am:2860: ... 'elasticsearch-stop.log' previously defined here
tests/Makefile.am:2877: warning: elasticsearch-stop.log was already defined in condition ENABLE_ELASTICSEARCH_TESTS and ENABLE_TESTBENCH, which includes condition ENABLE_ELASTICSEARCH_TESTS and ENABLE_IMFILE and ENABLE_TESTBENCH ...
tests/Makefile.am:2860: ... 'elasticsearch-stop.log' previously defined here
tests/Makefile.am:2887: warning: elasticsearch-stop.log was already defined in condition ENABLE_ELASTICSEARCH_TESTS and ENABLE_TESTBENCH, which includes condition ENABLE_ELASTICSEARCH_TESTS and ENABLE_TESTBENCH and HAVE_VALGRIND ...
tests/Makefile.am:2860: ... 'elasticsearch-stop.log' previously defined here
tests/Makefile.am:3156: warning: clickhouse-stop.log was already defined in condition ENABLE_CLICKHOUSE_TESTS and ENABLE_TESTBENCH, which includes condition ENABLE_CLICKHOUSE_TESTS and ENABLE_TESTBENCH and HAVE_VALGRIND ...
tests/Makefile.am:3147: ... 'clickhouse-stop.log' previously defined here
tests/Makefile.am:3205: warning: filter-out mysqld-start.log mysqld-stop.log, $(TESTS_MYSQL: non-POSIX variable name
tests/Makefile.am:3205: (probably a GNU make extension)
autoreconf: configure.ac: not running make: --make not given
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/amlxzdq78syshs2miqzjyj8c448dapa1-rsyslog-aarch64-unknown-linux-gnu-8.2608.0 --sysconfdir=/etc --localstatedir=/var --with-systemdsystemunitdir=\$\{out\}/etc/systemd/system --enable-largefile --enable-regexp --enable-libyaml --enable-gssapi-krb5 --enable-klog --enable-kmsg --enable-imjournal --enable-inet --enable-jemalloc --enable-unlimited-select --enable-clickhouse --disable-debug --disable-debug-symbols --enable-debugless --disable-valgrind --disable-diagtools --enable-fmhttp --enable-usertools --enable-mysql --enable-pgsql --enable-libdbi --enable-snmp --enable-uuid --enable-elasticsearch --enable-gnutls --enable-libgcrypt --enable-rsyslogrt --enable-rsyslogd --enable-mail --enable-mmnormalize --enable-mmdblookup --enable-mmjsonparse --enable-mmaudit --enable-mmanon --enable-mmutf8fix --enable-mmcount --enable-mmsequence --enable-mmfields --enable-mmpstrucdata --enable-mmrfc5424addhmac --enable-relp --disable-ksi-ls12 --enable-liblogging-stdlog --enable-rfc3195 --enable-imfile --disable-imsolaris --enable-imptcp --enable-impstats --disable-impstats-push --enable-omprog --enable-omudpspoof --enable-omstdout --enable-omjournal --enable-pmlastmsg --enable-pmcisconames --enable-pmciscoios --enable-pmaixforwardedfrom --enable-pmsnare --enable-omruleset --enable-omuxsock --enable-mmsnmptrapd --disable-omhdfs --enable-omkafka --enable-ommongodb --enable-imczmq --enable-omczmq --enable-omrabbitmq --enable-omhiredis --enable-omhttp --enable-generate-man-pages --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-gnu
configure: WARNING: unrecognized options: --with-systemdsystemunitdir
checking for a BSD-compatible install... /nix/store/2gfxiwls9hbgwdwcy43mprchwsq36mg6-coreutils-9.11/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for aarch64-unknown-linux-gnu-strip... aarch64-unknown-linux-gnu-strip
checking for a race-free mkdir -p... /nix/store/2gfxiwls9hbgwdwcy43mprchwsq36mg6-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking how to create a pax tar archive... gnutar
checking whether make supports the include directive... yes (GNU style)
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C23 features... none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking dependency style of aarch64-unknown-linux-gnu-gcc... none
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking for sys/time.h... yes
checking for vfork.h... no
checking for sys/select.h... yes
checking for sys/socket.h... yes
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for flex... no
checking for lex... no
checking for bison... no
checking for byacc... no
checking for aarch64-unknown-linux-gnu-gcc... (cached) aarch64-unknown-linux-gnu-gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... (cached) yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C23 features... (cached) none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... (cached) yes
checking dependency style of aarch64-unknown-linux-gnu-gcc... (cached) none
checking build system type... x86_64-unknown-linux-gnu
checking host system type... aarch64-unknown-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/1ggxndc1gd5061j5hqprhnhx9p30yilv-gnused-4.10/bin/sed
checking for grep that handles long lines and -e... /nix/store/3668q0d9zhc5n9l2pnyvpd44kz9bjsjm-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/3668q0d9zhc5n9l2pnyvpd44kz9bjsjm-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/3668q0d9zhc5n9l2pnyvpd44kz9bjsjm-gnugrep-3.12/bin/grep -F
checking for ld used by aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-ld
checking if the linker (aarch64-unknown-linux-gnu-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... aarch64-unknown-linux-gnu-nm
checking the name lister (aarch64-unknown-linux-gnu-nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 32768
checking how to convert x86_64-unknown-linux-gnu file names to aarch64-unknown-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for aarch64-unknown-linux-gnu-ld option to reload object files... -r
checking for file... file
checking for aarch64-unknown-linux-gnu-objdump... aarch64-unknown-linux-gnu-objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for aarch64-unknown-linux-gnu-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for aarch64-unknown-linux-gnu-ranlib... aarch64-unknown-linux-gnu-ranlib
checking for aarch64-unknown-linux-gnu-ar... aarch64-unknown-linux-gnu-ar
checking for archiver @FILE support... @
checking for aarch64-unknown-linux-gnu-strip... (cached) aarch64-unknown-linux-gnu-strip
checking command to parse aarch64-unknown-linux-gnu-nm output from aarch64-unknown-linux-gnu-gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/2gfxiwls9hbgwdwcy43mprchwsq36mg6-coreutils-9.11/bin/dd
checking how to truncate binary pipes... /nix/store/2gfxiwls9hbgwdwcy43mprchwsq36mg6-coreutils-9.11/bin/dd bs=4096 count=1
checking for aarch64-unknown-linux-gnu-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking which variant of shared library versioning to provide... (default) aix
checking for objdir... .libs
checking if aarch64-unknown-linux-gnu-gcc supports -fno-rtti -fno-exceptions... no
checking for aarch64-unknown-linux-gnu-gcc option to produce PIC... -fPIC -DPIC
checking if aarch64-unknown-linux-gnu-gcc PIC flag -fPIC -DPIC works... yes
checking if aarch64-unknown-linux-gnu-gcc static flag -static works... no
checking if aarch64-unknown-linux-gnu-gcc supports -c -o file.o... yes
checking if aarch64-unknown-linux-gnu-gcc supports -c -o file.o... (cached) yes
checking whether the aarch64-unknown-linux-gnu-gcc linker (aarch64-unknown-linux-gnu-ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether the C compiler accepts -Werror=unknown-warning-option... no
checking whether the C compiler accepts -Wno-suggest-attribute=format... yes
checking whether the C compiler accepts -fno-strict-aliasing... yes
checking whether the C compiler accepts -Wnested-externs... yes
checking whether the C compiler accepts -Wmissing-prototypes... yes
checking whether the C compiler accepts -Wstrict-prototypes... yes
checking whether the C compiler accepts -Wdeclaration-after-statement... yes
checking whether the C compiler accepts -Wimplicit-function-declaration... yes
checking whether the C compiler accepts -Wold-style-definition... yes
checking whether the C compiler accepts -Wjump-misses-init... yes
checking whether the C compiler accepts -Wall... yes
checking whether the C compiler accepts -Wextra... yes
checking whether the C compiler accepts -Wundef... yes
checking whether the C compiler accepts -Wwrite-strings... yes
checking whether the C compiler accepts -Wpointer-arith... yes
checking whether the C compiler accepts -Wmissing-declarations... yes
checking whether the C compiler accepts -Wredundant-decls... yes
checking whether the C compiler accepts -Wno-unused-parameter... yes
checking whether the C compiler accepts -Wno-missing-field-initializers... yes
checking whether the C compiler accepts -Wformat=2... yes
checking whether the C compiler accepts -Wcast-align... yes
checking whether the C compiler accepts -Wformat-nonliteral... yes
checking whether the C compiler accepts -Wformat-security... yes
checking whether the C compiler accepts -Wsign-compare... yes
checking whether the C compiler accepts -Wstrict-aliasing... yes
checking whether the C compiler accepts -Wshadow... yes
checking whether the C compiler accepts -Winline... yes
checking whether the C compiler accepts -Wpacked... yes
checking whether the C compiler accepts -Wmissing-format-attribute... yes
checking whether the C compiler accepts -Wmissing-noreturn... yes
checking whether the C compiler accepts -Winit-self... yes
checking whether the C compiler accepts -Wredundant-decls... (cached) yes
checking whether the C compiler accepts -Wmissing-include-dirs... yes
checking whether the C compiler accepts -Wunused-but-set-variable... yes
checking whether the C compiler accepts -Warray-bounds... yes
checking whether the C compiler accepts -Wreturn-type... yes
checking whether the C compiler accepts -Wswitch-enum... yes
checking whether the C compiler accepts -Wswitch-default... yes
checking whether the C compiler accepts -Wduplicated-cond... yes
checking whether the C compiler accepts -Wduplicated-branches... yes
checking whether the C compiler accepts -Wlogical-op... yes
checking whether the C compiler accepts -Wrestrict... yes
checking whether the C compiler accepts -Wnull-dereference... yes
checking whether the C compiler accepts -Wdouble-promotion... yes
checking whether the C compiler accepts -Wunused-parameter... yes
checking whether the C compiler accepts -Wmissing-field-initializers... yes
checking whether the C compiler accepts -Wno-error=unused-parameter... yes
checking whether the C compiler accepts -Wno-error=missing-field-initializers... yes
checking whether the C compiler accepts -Werror=unknown-warning-option... (cached) no
checking whether the linker accepts -Wl,--as-needed... yes
checking whether the linker accepts -Wl,--as-needed... yes
checking whether the linker accepts -Wl,-z,relro... yes
checking whether the linker accepts -Wl,-z,relro... yes
checking whether the linker accepts -Wl,-z,now... yes
checking whether the linker accepts -Wl,-z,now... yes
checking whether the linker accepts -Wl,-z,noexecstack... yes
checking whether the linker accepts -Wl,-z,noexecstack... yes
checking whether the linker accepts -Wl,--no-as-needed... yes
checking whether the linker accepts -Wl,--fatal-warnings... yes
checking whether the linker accepts -Wl,-fatal_warnings... no
checking whether the linker accepts -Wl,--no-as-needed... yes
checking pkg-config is at least version 0.9.0... yes
checking for libestr >= 0.1.9... yes
checking for libfastjson >= 0.99.9... yes
./configure: line 19060: lsb_release: command not found
HOST: aarch64-unknown-linux-gnu
checking for python... /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python
checking for python version... 3.14
checking for python platform... linux
checking for GNU default python prefix... ${prefix}
checking for GNU default python exec_prefix... ${exec_prefix}
checking for python script directory (pythondir)... ${PYTHON_PREFIX}/lib/python3.14/site-packages
checking for python extension module directory (pyexecdir)... ${PYTHON_EXEC_PREFIX}/lib/python3.14/site-packages
checking for PATH_MAX... yes
checking for yaml-0.1... yes
configure: YAML configuration support: yes
checking for library containing clock_gettime... none required
checking for library containing mq_getattr... none required
checking for library containing dlopen... none required
checking for library containing gai_error... none required
checking for sys/types.h... (cached) yes
checking for netinet/in.h... yes
checking for arpa/nameser.h... yes
checking for netdb.h... yes
checking for resolv.h... yes
checking for egrep... (cached) /nix/store/3668q0d9zhc5n9l2pnyvpd44kz9bjsjm-gnugrep-3.12/bin/grep -E
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for arpa/inet.h... yes
checking for libgen.h... yes
checking for malloc.h... yes
checking for fcntl.h... yes
checking for locale.h... yes
checking for netdb.h... (cached) yes
checking for netinet/in.h... (cached) yes
checking for paths.h... yes
checking for stddef.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for sys/file.h... yes
checking for sys/ioctl.h... yes
checking for sys/param.h... yes
checking for sys/socket.h... (cached) yes
checking for sys/time.h... (cached) yes
checking for sys/stat.h... (cached) yes
checking for sys/queue.h... yes
checking for unistd.h... (cached) yes
checking for utmp.h... yes
checking for utmpx.h... yes
checking for sys/epoll.h... yes
checking for sys/prctl.h... yes
checking for sys/select.h... (cached) yes
checking for getopt.h... yes
checking for linux/close_range.h... yes
checking for linux/fs.h... yes
checking for STAILQ macros in sys/queue.h... yes
checking for an ANSI C-conforming const... yes
checking for inline... inline
checking for off_t... yes
checking for pid_t... yes
checking for size_t... yes
checking for ssize_t... yes
checking for mode_t... yes
checking for uid_t... yes
checking for gid_t... yes
checking for uint8_t... yes
checking whether struct tm is in sys/time.h or time.h... time.h
checking for working volatile... yes
checking for struct sockaddr.sa_len... no
checking for working chown... yes
checking for fork... yes
checking for vfork... yes
checking for vprintf... yes
checking for working fork... cross
configure: WARNING: result yes guessed because of cross compilation
checking for working vfork... (cached) yes
checking types of arguments for select... int,fd_set *,struct timeval *
checking return type of signal handlers... void
checking whether lstat correctly handles trailing slash... yes
checking whether stat accepts an empty string... yes
checking for aarch64-unknown-linux-gnu-gcc options to detect undeclared functions... none needed
checking for aarch64-unknown-linux-gnu-gcc options to ignore future-version functions... none needed
checking whether strerror_r is declared... yes
checking whether strerror_r returns char *... yes
checking for flock... yes
checking for recvmmsg... yes
checking for basename... yes
checking for alarm... yes
checking for clock_gettime... yes
checking for gethostbyname... yes
checking for gethostname... yes
checking for gettimeofday... yes
checking for localtime_r... yes
checking for memset... yes
checking for mkdir... yes
checking for regcomp... yes
checking for select... yes
checking for setsid... yes
checking for socket... yes
checking for strcasecmp... yes
checking for strchr... yes
checking for strdup... yes
checking for strerror... yes
checking for strndup... yes
checking for strnlen... yes
checking for strrchr... yes
checking for strstr... yes
checking for strtol... yes
checking for strtoul... yes
checking for uname... yes
checking for ttyname_r... yes
checking for getline... yes
checking for malloc_trim... yes
checking for prctl... yes
checking for epoll_create... yes
checking for epoll_create1... yes
checking for fdatasync... yes
checking for syscall... yes
checking for lseek64... yes
checking for asprintf... yes
checking for vasprintf... yes
checking for close_range... yes
checking for pthread_setname_np... yes
checking whether asprintf is declared... yes
checking whether vasprintf is declared... yes
checking for setns... yes
checking for off64_t... yes
checking for sys/inotify.h... yes
checking for inotify_init... yes
checking for library containing getifaddrs... none required
checking for arpa/nameser.h... (cached) yes
checking for resolv.h... (cached) yes
checking for library containing ns_initparse... -lresolv
checking for library containing res_query... none required
checking for res_ninit... no
checking for res_nquery... yes
checking for res_nclose... no
checking whether SCM_CREDENTIALS is declared... yes
checking whether SO_TIMESTAMP is declared... yes
checking whether SYS_gettid is declared... yes
checking for struct sysinfo.uptime... yes
checking whether GLOB_NOMAGIC is declared... yes
checking for MAXHOSTNAMELEN... yes
checking for __builtin_expect()... yes
checking whether the compiler provides atomic builtins... no
checking whether the compiler provides atomic builtins for 64 bit data types... no
checking for semaphore.h... yes
checking for sys/syscall.h... yes
checking for aarch64-unknown-linux-gnu-gcc option to support large files... none needed
checking for zlib... yes
checking for gssapi/gssapi.h... yes
checking for pthread.h... yes
checking for pthread_create in -lpthread... yes
checking for pthread_rwlockattr_setkind_np in -lpthread... yes
checking for pthread_setname_np in -lpthread... yes
checking for library containing pthread_setschedparam... none required
checking for sched.h... yes
checking for library containing sched_get_priority_max... none required
checking for sched_get_priority_max... yes
checking for libsystemd >= 234 ... yes
checking for sd_journal_open_namespace... yes
checking for libsystemd... yes
configure: --enable-libsystemd in auto mode
configure: --enable-libsystemd in auto mode, enable-libsystemd is set to yes
checking for malloc_stats_print in -ljemalloc... yes
checking for python3... /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3
checking for mysqlclient... yes
checking if we have mysql_library_init... checking for mysql_init in -lmysqlclient... yes
checking for libpq... yes
checking for PGsslInUse in -lpq... no
checking for dbi/dbi.h... yes
checking for dbi_initialize in -ldbi... yes
checking for dbi_initialize_r in -ldbi... yes
checking for dbi_conn_transaction_begin in -ldbi... yes
checking for net-snmp/net-snmp-config.h... yes
checking for snmp_timeout in -lnetsnmp... yes
checking for uuid... yes
checking for libcurl... yes
checking for cos in -lm... yes
checking for libcurl... yes
checking for cos in -lm... (cached) yes
checking for libcurl... yes
checking for cos in -lm... (cached) yes
checking for gnutls >= 1.4.0... yes
checking for gnutls_certificate_set_retrieve_function... yes
checking for gnutls_certificate_type_set_priority... no
checking for libgcrypt gpg-error... no
checking for libgcrypt-config... no
configure: error: in '/build/rsyslog-8.2608.0':
configure: error: libgcrypt-config not found in PATH and pkg-config is unavailable or could not find libgcrypt/gpg-error. libgcrypt is missing.
See 'config.log' for more details
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261008.e7439b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/pv4fw1aawdakpl2gx9iv3z8ag8r03qs1-source`

### Notify maintainers

No listed maintainers.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572315
