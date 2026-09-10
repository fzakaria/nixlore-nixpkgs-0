From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ax25-tools
Date: Thu, 10 Sep 2026 13:59:26 +0000
Message-ID: <561929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561929
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A ax25-tools

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343286451

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/3mbhnaj5dk538w59832phvp2l7mx5fmk-source
source root is source
Running phase: patchPhase
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: no obvious need to run autopoint
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: configure.ac: no need to run autopoint (confirmed)
autoreconf: running: /nix/store/j0ygmw4i7y9jhbgxh59kavh380krhmx8-autoconf-2.73/bin/autoconf --force
configure.ac:31: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.ac:31: You should run autoupdate.
./lib/autoconf/headers.m4:664: AC_HEADER_STDC is expanded from...
configure.ac:31: the top level
configure.ac:52: warning: The macro 'AC_HEADER_TIME' is obsolete.
configure.ac:52: You should run autoupdate.
./lib/autoconf/headers.m4:703: AC_HEADER_TIME is expanded from...
configure.ac:52: the top level
configure.ac:56: warning: The macro 'AC_PROG_GCC_TRADITIONAL' is obsolete.
configure.ac:56: You should run autoupdate.
./lib/autoconf/c.m4:1802: AC_PROG_GCC_TRADITIONAL is expanded from...
configure.ac:56: the top level
configure.ac:59: warning: The macro 'AC_TYPE_SIGNAL' is obsolete.
configure.ac:59: You should run autoupdate.
./lib/autoconf/types.m4:804: AC_TYPE_SIGNAL is expanded from...
configure.ac:59: the top level
configure.ac:61: warning: AC_FUNC_WAIT3: 'wait3' has been removed from POSIX.
configure.ac:61: Remove this 'AC_FUNC_WAIT3' and adjust your code to use 'waitpid' instead.
./lib/autoconf/functions.m4:2103: AC_FUNC_WAIT3 is expanded from...
configure.ac:61: the top level
autoreconf: running: /nix/store/j0ygmw4i7y9jhbgxh59kavh380krhmx8-autoconf-2.73/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:10: installing './compile'
configure.ac:4: installing './install-sh'
configure.ac:4: installing './missing'
6pack/Makefile.am: installing './depcomp'
Makefile.am: installing './INSTALL'
autoreconf: configure.ac: not running make: --make not given
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/lvp6iaa8yr57lhxrxv1xmw1dy6azl3yw-ax25-tools-0.0.10-rc5 --sysconfdir=/etc --localstatedir=/var/lib
checking for a BSD-compatible install... /nix/store/3qgy8q2j64v2m9jy3a5jmssacbblhd4r-coreutils-9.11/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/3qgy8q2j64v2m9jy3a5jmssacbblhd4r-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking for gawk... (cached) gawk
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C23 features... none needed
checking whether gcc understands -c and -o together... yes
checking whether make supports the include directive... yes (GNU style)
checking dependency style of gcc... none
checking whether the compiler supports GNU C++... yes
checking whether g++ accepts -g... yes
checking dependency style of g++... none
checking how to run the C preprocessor... gcc -E
checking for X... no
checking for zlibVersion in -lz... no
checking for ax25_config_load_ports in -lax25... yes
checking for openpty in -lutil... yes
checking for main in -lfltk... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for sys/time.h... yes
checking for grep that handles long lines and -e... /nix/store/yhr4ps9rdmb55pgqaq246vlh7xfac1dx-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/yhr4ps9rdmb55pgqaq246vlh7xfac1dx-gnugrep-3.12/bin/grep -E
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for fcntl.h... yes
checking for limits.h... yes
checking for paths.h... yes
checking for strings.h... (cached) yes
checking for sys/file.h... yes
checking for sys/ioctl.h... yes
checking for sys/time.h... (cached) yes
checking for syslog.h... yes
checking for unistd.h... (cached) yes
checking for zlib.h... no
checking for struct ax25_fwd_struct... yes
checking for struct nr_route_struct.ndigis... yes
checking for struct rose_facilities_struct... yes
checking for an ANSI C-conforming const... yes
checking for uid_t... yes
checking for gid_t... yes
checking for pid_t... yes
checking whether struct tm is in sys/time.h or time.h... time.h
checking for working memcmp... yes
checking whether setpgrp requires zero arguments... yes
checking return type of signal handlers... void
checking for strftime... yes
checking for wait3 that fills in rusage... yes
checking for gethostname... yes
checking for gettimeofday... yes
checking for mkdir... yes
checking for select... yes
checking for socket... yes
checking for strdup... yes
checking for strerror... yes
checking for strspn... yes
checking for strstr... yes
checking for strtol... yes
checking for strtoul... yes
checking for uname... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating netrom/Makefile
config.status: creating tcpip/Makefile
config.status: creating ax25/Makefile
config.status: creating ax25/axgetput/Makefile
config.status: creating Makefile
config.status: creating rose/Makefile
config.status: creating user_call/Makefile
config.status: creating kiss/Makefile
config.status: creating 6pack/Makefile
config.status: creating hdlcutil/Makefile
config.status: creating hdlcutil/fl/Makefile
config.status: creating yamdrv/Makefile
config.status: creating dmascc/Makefile
config.status: creating ax25-tools.spec
config.status: creating config.h
config.status: executing depfiles commands
Running phase: buildPhase
build flags: SHELL=/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash
sed -e 's/@RELEASE_VER@/0.0.10-rc5/'				\
    -e 's/@SCM_VER@/'$(./setlocalversion)'/'			\
    scm-version.h.in > scm-version.h.tmp &&			\
(cmp -s scm-version.h.tmp scm-version.h 2>/dev/zero ||		\
 mv scm-version.h.tmp scm-version.h)
rm -f scm-version.h.tmp
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in ax25
make[2]: Entering directory '/build/source/ax25'
Making all in axgetput
make[3]: Entering directory '/build/source/ax25/axgetput'
gcc -DHAVE_CONFIG_H -I. -I../..  -D_GNU_SOURCE   -g -O2 -Wall -c -o axgetput.o axgetput.c
[01m[Kaxgetput.c:[m[K In function '[01m[Keol_convention[m[K':
[01m[Kaxgetput.c:115:17:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  115 |                 [01;35m[Kwrite(fderr, BIN_ON, strlen(BIN_ON))[m[K;
      |                 [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kaxgetput.c:118:17:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  118 |                 [01;35m[Kwrite(fderr, BIN_OFF, strlen(BIN_OFF))[m[K;
      |                 [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
gcc -DHAVE_CONFIG_H -I. -I../..  -D_GNU_SOURCE   -g -O2 -Wall -c -o util.o util.c
gcc -DHAVE_CONFIG_H -I. -I../..  -D_GNU_SOURCE   -g -O2 -Wall -c -o proto_bin.o proto_bin.c
[01m[Kproto_bin.c:[m[K In function '[01m[Kbput[m[K':
[01m[Kproto_bin.c:174:25:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  174 |                         [01;35m[Kwrite(fderr, "\r#NO#\r", 6)[m[K;
      |                         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kproto_bin.c:186:9:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  186 |         [01;35m[Kwrite(fderr, "\r#OK#\r", 6)[m[K;
      |         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kproto_bin.c:276:9:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  276 |         [01;35m[Kwrite(fderr, "\r#ABORT#\r", 9)[m[K;
      |         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kproto_bin.c:[m[K In function '[01m[Kbget[m[K':
[01m[Kproto_bin.c:513:9:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  513 |         [01;35m[Kwrite(fderr, "\r#ABORT#\r", 9)[m[K;
      |         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kproto_bin.c:[m[K In function '[01m[Kbput[m[K':
[01m[Kproto_bin.c:167:72:[m[K [01;35m[Kwarning: [m[K'[01m[K%s[m[K' directive writing up to 4096 bytes into a region of size 2027 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-overflow-Wformat-overflow=]8;;[m[K]
  167 |                                 sprintf(err_msg, "error: cannot unlink [01;32m[K%[m[K[01;32m[Ks[m[K (%s)\n", [01;34m[Kf[m[K[01;34m[Ki[m[K[01;34m[Kl[m[K[01;34m[Ke[m[K[01;34m[Kn[m[K[01;34m[Ka[m[K[01;34m[Km[m[K[01;34m[Ke[m[K, strerror(errno));
      |                                                                        [01;32m[K^[m[K[01;32m[K~[m[K          [01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K
In file included from [01m[K/nix/store/qwi863qp79xkdm2yw3xzjh73dpg9qh67-glibc-2.42-84-dev/include/stdio.h:970[m[K,
                 from [01m[Kincludes.h:10[m[K,
                 from [01m[Kproto_bin.c:7[m[K:
In function '[01m[Ksprintf[m[K',
    inlined from '[01m[Kbput[m[K' at [01m[Kproto_bin.c:167:5[m[K:
[01m[K/nix/store/qwi863qp79xkdm2yw3xzjh73dpg9qh67-glibc-2.42-84-dev/include/bits/stdio2.h:30:10:[m[K [01;36m[Knote: [m[K'[01m[K__builtin___sprintf_chk[m[K' output 26 or more bytes (assuming 4122) into a destination of size 2048
   30 |   return [01;36m[K__builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,[m[K
      |          [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   31 | [01;36m[K                                  __glibc_objsize (__s), __fmt,[m[K
      |                                   [01;36m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   32 | [01;36m[K                                  __va_arg_pack ())[m[K;
      |                                   [01;36m[K~~~~~~~~~~~~~~~~~[m[K
[01m[Kproto_bin.c:[m[K In function '[01m[Kbput[m[K':
[01m[Kproto_bin.c:173:62:[m[K [01;35m[Kwarning: [m[K'[01m[K%s[m[K' directive writing up to 4096 bytes into a region of size 2029 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-overflow-Wformat-overflow=]8;;[m[K]
  173 |                         sprintf(err_msg, "error: cannot open [01;32m[K%[m[K[01;32m[Ks[m[K (%s)\n", [01;34m[Kf[m[K[01;34m[Ki[m[K[01;34m[Kl[m[K[01;34m[Ke[m[K[01;34m[Kn[m[K[01;34m[Ka[m[K[01;34m[Km[m[K[01;34m[Ke[m[K, strerror(errno));
      |                                                              [01;32m[K^[m[K[01;32m[K~[m[K          [01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K
In function '[01m[Ksprintf[m[K',
    inlined from '[01m[Kbput[m[K' at [01m[Kproto_bin.c:173:4[m[K:
[01m[K/nix/store/qwi863qp79xkdm2yw3xzjh73dpg9qh67-glibc-2.42-84-dev/include/bits/stdio2.h:30:10:[m[K [01;36m[Knote: [m[K'[01m[K__builtin___sprintf_chk[m[K' output 24 or more bytes (assuming 4120) into a destination of size 2048
   30 |   return [01;36m[K__builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,[m[K
      |          [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   31 | [01;36m[K                                  __glibc_objsize (__s), __fmt,[m[K
      |                                   [01;36m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   32 | [01;36m[K                                  __va_arg_pack ())[m[K;
      |                                   [01;36m[K~~~~~~~~~~~~~~~~~[m[K
[01m[Kproto_bin.c:[m[K In function '[01m[Kbget[m[K':
[01m[Kproto_bin.c:334:62:[m[K [01;35m[Kwarning: [m[K'[01m[K%s[m[K' directive writing up to 4096 bytes into a region of size 2029 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-overflow-Wformat-overflow=]8;;[m[K]
  334 |                         sprintf(err_msg, "error: cannot open [01;32m[K%[m[K[01;32m[Ks[m[K (%s)\n", [01;34m[Kf[m[K[01;34m[Ki[m[K[01;34m[Kl[m[K[01;34m[Ke[m[K[01;34m[Kn[m[K[01;34m[Ka[m[K[01;34m[Km[m[K[01;34m[Ke[m[K, strerror(errno));
      |                                                              [01;32m[K^[m[K[01;32m[K~[m[K          [01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K
In function '[01m[Ksprintf[m[K',
    inlined from '[01m[Kbget[m[K' at [01m[Kproto_bin.c:334:4[m[K:
[01m[K/nix/store/qwi863qp79xkdm2yw3xzjh73dpg9qh67-glibc-2.42-84-dev/include/bits/stdio2.h:30:10:[m[K [01;36m[Knote: [m[K'[01m[K__builtin___sprintf_chk[m[K' output 24 or more bytes (assuming 4120) into a destination of size 2048
   30 |   return [01;36m[K__builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,[m[K
      |          [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   31 | [01;36m[K                                  __glibc_objsize (__s), __fmt,[m[K
      |                                   [01;36m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   32 | [01;36m[K                                  __va_arg_pack ())[m[K;
      |                                   [01;36m[K~~~~~~~~~~~~~~~~~[m[K
gcc  -g -O2 -Wall   -o axgetput axgetput.o util.o proto_bin.o  
make[3]: Leaving directory '/build/source/ax25/axgetput'
make[3]: Entering directory '/build/source/ax25'
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o mheard.o mheard.c
gcc  -g -O2 -Wall   -o mheard mheard.o -lax25 
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o ax25d.o ax25d.c
[01m[Kax25d.c:[m[K In function '[01m[Kmain[m[K':
[01m[Kax25d.c:1290:57:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1290 |                                                         [01;35m[Kwrite(new, buf, strlen(buf))[m[K;
      |                                                         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
gcc  -g -O2 -Wall   -o ax25d ax25d.o -lax25 
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o axctl.o axctl.c
gcc  -g -O2 -Wall   -o axctl axctl.o -lax25 
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o axparms.o axparms.c
[01m[Kaxparms.c:[m[K In function '[01m[Kassociate[m[K':
[01m[Kaxparms.c:194:17:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kfgets[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  194 |                 [01;35m[Kfgets(buffer, 80, fp)[m[K;
      |                 [01;35m[K^~~~~~~~~~~~~~~~~~~~~[m[K
gcc  -g -O2 -Wall   -o axparms axparms.o -lax25 
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o axspawn.o axspawn.c
[01m[Kaxspawn.c:[m[K In function '[01m[Kmain[m[K':
[01m[Kaxspawn.c:1762:25:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kchown[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1762 |                         [01;35m[Kchown(ptyslave, pw->pw_uid, 0)[m[K;
      |                         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kaxspawn.c:1771:33:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kchdir[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1771 |                                 [01;35m[Kchdir(p)[m[K;
      |                                 [01;35m[K^~~~~~~~[m[K
[01m[Kaxspawn.c:1939:49:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1939 |                                                 [01;35m[Kwrite(fdmaster, buf, cnt)[m[K;
      |                                                 [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kaxspawn.c:[m[K In function '[01m[Kread_config[m[K':
[01m[Kaxspawn.c:1276:17:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kfgets[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1276 |                 [01;35m[Kfgets(buf, sizeof(buf), fp)[m[K;
      |                 [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kaxspawn.c:[m[K In function '[01m[Knew_user[m[K':
[01m[Kaxspawn.c:1081:9:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kchdir[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1081 |         [01;35m[Kchdir("/")[m[K;
      |         [01;35m[K^~~~~~~~~~[m[K
[01m[Kaxspawn.c:1119:41:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kchown[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1119 |                                         [01;35m[Kchown(p, uid, user_gid)[m[K;
      |                                         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kaxspawn.c:1238:25:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1238 |                         [01;35m[Kwrite(fd_b, "\n", 1)[m[K;
      |                         [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kaxspawn.c:1254:25:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1254 |                         [01;35m[Kwrite(fd_b, &buf, cnt)[m[K;
      |                         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kaxspawn.c:1258:17:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kchown[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
 1258 |                 [01;35m[Kchown(USERPROFILE, uid, user_gid)[m[K;
      |                 [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kaxspawn.c:[m[K In function '[01m[Kget_assoc[m[K':
[01m[Kaxspawn.c:959:9:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kfgets[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  959 |         [01;35m[Kfgets(buf, sizeof(buf)-1, fp)[m[K;
      |         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o access.o access.c
[01m[Kaccess.c:[m[K In function '[01m[Kwrite_example_passwd[m[K':
[01m[Kaccess.c:211:9:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kfchown[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  211 |         [01;35m[Kfchown(i, (pwlocation == SYSTEMPW ? 0 : pw->pw_uid), (pwlocation == SYSTEMPW ? 0 : pw->pw_gid))[m[K;
      |         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kaccess.c:[m[K In function '[01m[Kread_pwd[m[K':
[01m[Kaccess.c:322:93:[m[K [01;35m[Kwarning: [m[K'[01m[K%s[m[K' directive writing up to 4096 bytes into a region of size 2010 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-overflow-Wformat-overflow=]8;;[m[K]
  322 |                                         sprintf(buf, "Failed to find a suitable password in [01;32m[K%[m[K[01;32m[Ks[m[K\r", [01;34m[Kp[m[K[01;34m[Kw[m[K[01;34m[Kf[m[K[01;34m[Ki[m[K[01;34m[Kl[m[K[01;34m[Ke[m[K);
      |                                                                                             [01;32m[K^[m[K[01;32m[K~[m[K     [01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K
In file included from [01m[K/nix/store/qwi863qp79xkdm2yw3xzjh73dpg9qh67-glibc-2.42-84-dev/include/stdio.h:970[m[K,
                 from [01m[Kaccess.c:1[m[K:
In function '[01m[Ksprintf[m[K',
    inlined from '[01m[Kread_pwd[m[K' at [01m[Kaccess.c:322:6[m[K:
[01m[K/nix/store/qwi863qp79xkdm2yw3xzjh73dpg9qh67-glibc-2.42-84-dev/include/bits/stdio2.h:30:10:[m[K [01;36m[Knote: [m[K'[01m[K__builtin___sprintf_chk[m[K' output between 40 and 4136 bytes into a destination of size 2048
   30 |   return [01;36m[K__builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,[m[K
      |          [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   31 | [01;36m[K                                  __glibc_objsize (__s), __fmt,[m[K
      |                                   [01;36m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
   32 | [01;36m[K                                  __va_arg_pack ())[m[K;
      |                                   [01;36m[K~~~~~~~~~~~~~~~~~[m[K
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o md5.o md5.c
gcc  -g -O2 -Wall   -o axspawn axspawn.o access.o md5.o -lax25 -lutil 
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o axwrapper.o axwrapper.c
[01m[Kaxwrapper.c:[m[K In function '[01m[Kmain[m[K':
[01m[Kaxwrapper.c:201:25:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kwrite[m[K' declared with attribute '[01m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result]8;;[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  201 |                         [01;35m[Kwrite(pipe_in[1], buf, len)[m[K;
      |                         [01;35m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
gcc  -g -O2 -Wall   -o axwrapper axwrapper.o -lax25 
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o beacon.o beacon.c
gcc  -g -O2 -Wall   -o beacon beacon.o -lax25 
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o bpqparms.o bpqparms.c
gcc  -g -O2 -Wall   -o bpqparms bpqparms.o -lax25 
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o mheardd.o mheardd.c
gcc  -g -O2 -Wall   -o mheardd mheardd.o -lax25 
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o rxecho.o rxecho.c
gcc  -g -O2 -Wall   -o rxecho rxecho.o -lax25 
sed -e 's|[@]SBINDIR[@]|/nix/store/lvp6iaa8yr57lhxrxv1xmw1dy6azl3yw-ax25-tools-0.0.10-rc5/sbin|' -e 's|[@]SYSCONFDIR[@]|/etc|' < ./ax25d.conf.in > ax25d.conf.tmp
mv ax25d.conf.tmp ax25d.conf
make[3]: Leaving directory '/build/source/ax25'
make[2]: Leaving directory '/build/source/ax25'
Making all in hdlcutil
make[2]: Entering directory '/build/source/hdlcutil'
Making all in .
make[3]: Entering directory '/build/source/hdlcutil'
gcc -DHAVE_CONFIG_H -I. -I..  -D_GNU_SOURCE -DAX25_SYSCONFDIR=\""/etc/ax25/"\" -DAX25_LOCALSTATEDIR=\""/var/lib/ax25/"\"   -g -O2 -Wall -c -o sethdlc.o sethdlc.c
In file included from [01m[Ksethdlc.c:46[m[K:
[01m[Khdrvcomm.h:39:10:[m[K [01;31m[Kfatal error: [m[Klinux/hdlcdrv.h: No such file or directory
   39 | #include [01;31m[K<linux/hdlcdrv.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~[m[K
compilation terminated.
make[3]: *** [Makefile:476: sethdlc.o] Error 1
make[3]: Leaving directory '/build/source/hdlcutil'
make[2]: *** [Makefile:578: all-recursive] Error 1
make[2]: Leaving directory '/build/source/hdlcutil'
make[1]: *** [Makefile:389: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:328: all] Error 2
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.11 (Zokor), 26.11.20260908.d6524aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/j0xsrr9a6dx6b4rf3lnzmak43ff82cs6-source`

### Notify maintainers

@sarcasticadmin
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
GitHub: https://github.com/NixOS/nixpkgs/issues/561929
