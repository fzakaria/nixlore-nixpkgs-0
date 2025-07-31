From: "kamil-krawczyk" <kamil-krawczyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zssh
Date: Thu, 31 Jul 2025 12:39:15 +0000
Message-ID: <429836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429836
X-GitHub-Login: kamil-krawczyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-shell -p zssh`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/304024158

### Relevant log output
```console
~#@❯ nix-shell -p zssh
this derivation will be built:
  /nix/store/22g5g4n93wsij5sjpgkjhfj6r5y7lfys-zssh-1.5c.drv
building '/nix/store/22g5g4n93wsij5sjpgkjhfj6r5y7lfys-zssh-1.5c.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/w4yy210dg8kdmb5g7615v3hkarqvp3lw-zssh-1.5c.tgz
source root is zssh-1.5c
setting SOURCE_DATE_EPOCH to timestamp 1064377643 of file "zssh-1.5c/fake_readline/Makefile"
Running phase: patchPhase
applying patch /nix/store/j7i4bbxap22mlh88q8y9jcm0s1mp9p73-fix_use_ptmx_on_arch.patch
patching file configure
Hunk #1 succeeded at 1892 (offset -1 lines).
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoreconf: Entering directory '.'
autoreconf: configure.in: not using Gettext
autoreconf: configure.in: not using aclocal
autoreconf: configure.in: tracing
autoreconf: configure.in: not using Libtool
autoreconf: configure.in: not using Intltool
autoreconf: configure.in: not using Gtkdoc
autoreconf: running: /nix/store/garr3nwr5apsl5nb1v8jn90sp1bz1bl3-autoconf-2.72/bin/autoconf --force
configure.in:42: warning: The macro 'AC_PROG_GCC_TRADITIONAL' is obsolete.
configure.in:42: You should run autoupdate.
./lib/autoconf/c.m4:1676: AC_PROG_GCC_TRADITIONAL is expanded from...
configure.in:42: the top level
configure.in:47: warning: AC_CACHE_VAL(zssh_cc_wall, ...): suspicious cache-id, must contain _cv_ to be cached
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
configure.in:47: the top level
configure.in:47: warning: The macro 'AC_TRY_COMPILE' is obsolete.
configure.in:47: You should run autoupdate.
./lib/autoconf/general.m4:2845: AC_TRY_COMPILE is expanded from...
lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
./lib/autoconf/general.m4:2249: AC_CACHE_VAL is expanded from...
./lib/autoconf/general.m4:2270: AC_CACHE_CHECK is expanded from...
configure.in:47: the top level
configure.in:56: warning: The macro 'AC_CONFIG_HEADER' is obsolete.
configure.in:56: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.in:56: the top level
configure.in:57: warning: The macro 'AC_HEADER_STDC' is obsolete.
configure.in:57: You should run autoupdate.
./lib/autoconf/headers.m4:663: AC_HEADER_STDC is expanded from...
configure.in:57: the top level
configure.in:95: warning: The macro 'AC_TYPE_SIGNAL' is obsolete.
configure.in:95: You should run autoupdate.
./lib/autoconf/types.m4:805: AC_TYPE_SIGNAL is expanded from...
configure.in:95: the top level
configure.in:132: warning: AC_OUTPUT should be used without arguments.
configure.in:132: You should run autoupdate.
autoreconf: running: /nix/store/garr3nwr5apsl5nb1v8jn90sp1bz1bl3-autoconf-2.72/bin/autoheader --force
autoheader: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoheader: warning: WARNING: Using auxiliary files such as 'acconfig.h', 'config.h.bot'
autoheader: WARNING: and 'config.h.top', to define templates for 'config.h.in'
autoheader: WARNING: is deprecated and discouraged.
autoheader: 
autoheader: WARNING: Using the third argument of 'AC_DEFINE_UNQUOTED' and
autoheader: WARNING: 'AC_DEFINE' allows one to define a template without
autoheader: WARNING: 'acconfig.h':
autoheader: 
autoheader: WARNING:   AC_DEFINE([NEED_FUNC_MAIN], 1,
autoheader:             [Define if a function 'main' is needed.])
autoheader: 
autoheader: WARNING: More sophisticated templates can also be produced, see the
autoheader: WARNING: documentation.
autoreconf: configure.in: not using Automake
autoreconf: './install-sh' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./lrzsz-0.12.20/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./lrzsz-0.12.20/config.guess
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
configure flags: --prefix=/nix/store/vvby9xfw9y4m9c49kny8ik502p5sfpan-zssh-1.5c
checking whether to use libreadline for cmd-line editing... yes
checking for a BSD-compatible install... /nix/store/ih779chzzag1nm91fgnrndml4mghm3la-coreutils-9.7/bin/install -c
checking for gmake... make
checking for gtar... tar
checking for gar... ar
checking for granlib... ranlib
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking that the C compiler understands -Wall... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for grep that handles long lines and -e... /nix/store/k7gv42hpqwh6ghiyl4ava9p5r249x6vn-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/k7gv42hpqwh6ghiyl4ava9p5r249x6vn-gnugrep-3.12/bin/grep -E
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for fcntl.h... yes
checking for paths.h... yes
checking for sys/ioctl.h... yes
checking for sys/time.h... yes
checking for termios.h... yes
checking for unistd.h... (cached) yes
checking for err.h... yes
checking for sys/cdefs.h... yes
checking for sys/param.h... yes
checking for util.h... no
checking for stropts.h... no
checking for tgetent in -ltermcap... no
checking for tgetent in -lcurses... no
checking for tgetent in -lncurses... yes
checking which library has the termcap functions... using libncurses
checking for readline/readline.h... yes
checking for readline/history.h... yes
checking for readline in -lreadline... yes
checking for rl_username_completion_function... yes
checking whether getpgrp requires zero arguments... yes
checking return type of signal handlers... void
checking for strdup... yes
checking for getpt... yes
checking for isastream... no
checking for tcsetpgrp... yes
checking for _getpty... no
checking for getpseudotty... no
checking for openpty... yes
checking for grantpt... yes
checking for unlockpt... yes
checking for pseudo ttys... /dev/pts and /dev/ptc
configure: creating ./config.status
config.status: creating Makefile
config.status: WARNING:  'Makefile.in' seems to ignore the --datarootdir setting
config.status: creating fake_readline/Makefile
config.status: creating test/Makefile
config.status: creating config.h
Running phase: buildPhase
build flags: SHELL=/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash
echo '#define ZSSH_VERSION "' `cat VERSION` ', built' `date` '"' > version.h
gcc -g -O2 -Wall -DHAVE_CONFIG_H    -c -o completion.o completion.c
completion.c: In function 'initialize_readline':
completion.c:56:40: error: 'CPPFunction' undeclared (first use in this function)
   56 |    rl_attempted_completion_function = (CPPFunction *) zssh_completion;
      |                                        ^~~~~~~~~~~
completion.c:56:40: note: each undeclared identifier is reported only once for each function it appears in
completion.c:56:53: error: expected expression before ')' token
   56 |    rl_attempted_completion_function = (CPPFunction *) zssh_completion;
      |                                                     ^
make: *** [<builtin>: completion.o] Error 1
error: builder for '/nix/store/22g5g4n93wsij5sjpgkjhfj6r5y7lfys-zssh-1.5c.drv' failed with exit code 2;
       last 25 log lines:
       > checking for _getpty... no
       > checking for getpseudotty... no
       > checking for openpty... yes
       > checking for grantpt... yes
       > checking for unlockpt... yes
       > checking for pseudo ttys... /dev/pts and /dev/ptc
       > configure: creating ./config.status
       > config.status: creating Makefile
       > config.status: WARNING:  'Makefile.in' seems to ignore the --datarootdir setting
       > config.status: creating fake_readline/Makefile
       > config.status: creating test/Makefile
       > config.status: creating config.h
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash
       > echo '#define ZSSH_VERSION "' `cat VERSION` ', built' `date` '"' > version.h
       > gcc -g -O2 -Wall -DHAVE_CONFIG_H    -c -o completion.o completion.c
       > completion.c: In function 'initialize_readline':
       > completion.c:56:40: error: 'CPPFunction' undeclared (first use in this function)
       >    56 |    rl_attempted_completion_function = (CPPFunction *) zssh_completion;
       >       |                                        ^~~~~~~~~~~
       > completion.c:56:40: note: each undeclared identifier is reported only once for each function it appears in
       > completion.c:56:53: error: expected expression before ')' token
       >    56 |    rl_attempted_completion_function = (CPPFunction *) zssh_completion;
       >       |                                                     ^
       > make: *** [<builtin>: completion.o] Error 1
       For full logs, run:
         nix log /nix/store/22g5g4n93wsij5sjpgkjhfj6r5y7lfys-zssh-1.5c.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429836
