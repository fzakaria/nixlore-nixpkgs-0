From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fwup
Date: Sun, 13 Sep 2026 23:45:19 +0000
Message-ID: <563040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563040
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A fwup

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345090087

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/m3n4798awxjfylgpjnlqd0n19f6qvk88-source
source root is source
Running phase: patchPhase
Running phase: autoreconfPhase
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
autoreconf: running: /nix/store/khvvqawiqhcz4i4frnxn7wjxchps7wj5-autoconf-2.73/bin/autoconf --force
autoreconf: running: /nix/store/khvvqawiqhcz4i4frnxn7wjxchps7wj5-autoconf-2.73/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:12: installing './compile'
configure.ac:9: installing './config.guess'
configure.ac:9: installing './config.sub'
configure.ac:6: installing './install-sh'
configure.ac:6: installing './missing'
src/Makefile.am: installing './depcomp'
parallel-tests: installing './test-driver'
autoreconf: configure.ac: not running make: --make not given
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/164ispdxjw4nm9wmk45z5pkyzfac7ivq-fwup-1.15.1
checking for a BSD-compatible install... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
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
checking the archiver (ar) interface... ar
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/qf2wzyq4irhgyhnq3s2hz0ldjq3w8a3x-gnused-4.10/bin/sed
checking for grep that handles long lines and -e... /nix/store/xmvbzzxm5snla5a2cyfhm7hjy9bifx7n-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/xmvbzzxm5snla5a2cyfhm7hjy9bifx7n-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/xmvbzzxm5snla5a2cyfhm7hjy9bifx7n-gnugrep-3.12/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ranlib... ranlib
checking for archiver @FILE support... @
checking for strip... strip
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/dd
checking how to truncate binary pipes... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking which variant of shared library versioning to provide... (default) aix
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for help2man... no
checking for fcntl.h... yes
checking for inttypes.h... (cached) yes
checking for malloc.h... yes
checking for stddef.h... yes
checking for stdint.h... (cached) yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for unistd.h... (cached) yes
checking for archive.h... yes
checking for confuse.h... yes
checking for sys/ptrace.h... yes
checking for libgen.h... yes
checking for sys/random.h... yes
checking for int64_t... yes
checking for off_t... yes
checking for size_t... yes
checking for ssize_t... yes
checking for uint16_t... yes
checking for uint32_t... yes
checking for uint64_t... yes
checking for uint8_t... yes
checking for gcc option to support large files... none needed
checking size of int... 4
checking size of off_t... 8
checking size of size_t... 8
checking size of unsigned int... 4
checking size of unsigned long... 8
checking size of unsigned long long... 8
checking for memset... yes
checking for gettimeofday... yes
checking for setenv... yes
checking for strdup... yes
checking for strndup... yes
checking for strtoul... yes
checking for umount... yes
checking for fcntl... yes
checking for strptime... yes
checking for setenv... (cached) yes
checking for pread... yes
checking for pwrite... yes
checking for memmem... yes
checking for ptrace... yes
checking for posix_memalign... yes
checking for sysconf... yes
checking for clock_gettime... yes
checking for dirname... yes
checking for timegm... yes
checking for pkg-config... /nix/store/29d1c5xk6w3rwl7yvdfwl90whslv5h54-pkg-config-wrapper-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for libarchive... yes
checking for libconfuse >= 2.8... yes
checking how to run the C preprocessor... gcc -E
checking for egrep -e... (cached) /nix/store/xmvbzzxm5snla5a2cyfhm7hjy9bifx7n-gnugrep-3.12/bin/grep -E
checking whether gcc is Clang... no
checking whether pthreads work with "-pthread" and "-lpthread"... yes
checking for joinable pthread attribute... PTHREAD_CREATE_JOINABLE
checking whether more special flags are required for pthreads... no
checking for PTHREAD_PRIO_INHERIT... yes
checking for library containing BCryptGenRandom... no
checking whether to install scripts... yes
checking whether to enable gcov... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating tests/Makefile
config.status: creating docs/Makefile
config.status: creating tests/fixture/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
build flags: SHELL=/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in src
make[2]: Entering directory '/build/source/src'
gcc -DHAVE_CONFIG_H -I. -I..    -Wall -D_FILE_OFFSET_BITS=64 -I./3rdparty/monocypher-3.1.3/src -I./3rdparty/monocypher-3.1.3/src/optional -I/nix/store/ymglqpli68qq46b6szhxb8zvxplypiai-libconfuse-3.4/include -I/nix/store/hq8zqc1b5y0llk0h278b2vv2gxrz9mr5-libarchive-3.8.9-dev/include -pthread  -g -O2 -c -o fwup-archive_open.o `test -f 'archive_open.c' || echo './'`archive_open.c
gcc -DHAVE_CONFIG_H -I. -I..    -Wall -D_FILE_OFFSET_BITS=64 -I./3rdparty/monocypher-3.1.3/src -I./3rdparty/monocypher-3.1.3/src/optional -I/nix/store/ymglqpli68qq46b6szhxb8zvxplypiai-libconfuse-3.4/include -I/nix/store/hq8zqc1b5y0llk0h278b2vv2gxrz9mr5-libarchive-3.8.9-dev/include -pthread  -g -O2 -c -o fwup-block_cache.o `test -f 'block_cache.c' || echo './'`block_cache.c
gcc -DHAVE_CONFIG_H -I. -I..    -Wall -D_FILE_OFFSET_BITS=64 -I./3rdparty/monocypher-3.1.3/src -I./3rdparty/monocypher-3.1.3/src/optional -I/nix/store/ymglqpli68qq46b6szhxb8zvxplypiai-libconfuse-3.4/include -I/nix/store/hq8zqc1b5y0llk0h278b2vv2gxrz9mr5-libarchive-3.8.9-dev/include -pthread  -g -O2 -c -o fwup-cfgfile.o `test -f 'cfgfile.c' || echo './'`cfgfile.c
[01m[Kcfgfile.c:[m[K In function '[01m[Kcb_func[m[K':
[01m[Kcfgfile.c:59:9:[m[K [01;31m[Kerror: [m[Kformat not a string literal and no format arguments [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-security-Werror=format-security]8;;[m[K]
   59 |         [01;31m[Kcfg_error[m[K(cfg, last_error());
      |         [01;31m[K^~~~~~~~~[m[K
[01m[Kcfgfile.c:[m[K In function '[01m[Kcb_task_require_func[m[K':
[01m[Kcfgfile.c:114:9:[m[K [01;31m[Kerror: [m[Kformat not a string literal and no format arguments [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-security-Werror=format-security]8;;[m[K]
  114 |         [01;31m[Kcfg_error[m[K(cfg, last_error());
      |         [01;31m[K^~~~~~~~~[m[K
[01m[Kcfgfile.c:[m[K In function '[01m[Kcb_validate_mbr[m[K':
[01m[Kcfgfile.c:354:67:[m[K [01;35m[Kwarning: [m[Kformat '[01m[K[01;32m[K%d[m[K[m[K' expects argument of type '[01m[K[01;32m[Kint[m[K[m[K', but argument 4 has type '[01m[K[01;34m[Klong unsigned int[m[K[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-Wformat=]8;;[m[K]
  354 |             cfg_error(cfg, "mbr bootstrap code in '%s' should be [01;32m[K%[m[K[01;32m[Kd[m[K bytes", path, [01;34m[Ks[m[K[01;34m[Ki[m[K[01;34m[Kz[m[K[01;34m[Ke[m[K[01;34m[Ko[m[K[01;34m[Kf[m[K[01;34m[K([m[K[01;34m[Kb[m[K[01;34m[Ko[m[K[01;34m[Ko[m[K[01;34m[Kt[m[K[01;34m[Ks[m[K[01;34m[Kt[m[K[01;34m[Kr[m[K[01;34m[Ka[m[K[01;34m[Kp[m[K[01;34m[K)[m[K);
      |                                                                  [01;32m[K~[m[K[01;32m[K^[m[K               [01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K[01;34m[K~[m[K
      |                                                                   [01;32m[K|[m[K               [01;34m[K|[m[K
      |                                                                   [01;32m[Kint[m[K             [01;34m[Klong unsigned int[m[K
      |                                                                  [32m[K%ld[m[K
[01m[Kcfgfile.c:365:9:[m[K [01;31m[Kerror: [m[Kformat not a string literal and no format arguments [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-security-Werror=format-security]8;;[m[K]
  365 |         [01;31m[Kcfg_error[m[K(cfg, last_error());
      |         [01;31m[K^~~~~~~~~[m[K
[01m[Kcfgfile.c:[m[K In function '[01m[Kcb_validate_gpt[m[K':
[01m[Kcfgfile.c:377:9:[m[K [01;31m[Kerror: [m[Kformat not a string literal and no format arguments [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-security-Werror=format-security]8;;[m[K]
  377 |         [01;31m[Kcfg_error[m[K(cfg, last_error());
      |         [01;31m[K^~~~~~~~~[m[K
[01m[Kcfgfile.c:[m[K In function '[01m[Kcb_validate_uboot[m[K':
[01m[Kcfgfile.c:389:9:[m[K [01;31m[Kerror: [m[Kformat not a string literal and no format arguments [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wformat-security-Werror=format-security]8;;[m[K]
  389 |         [01;31m[Kcfg_error[m[K(cfg, last_error());
      |         [01;31m[K^~~~~~~~~[m[K
cc1: some warnings being treated as errors
make[2]: *** [Makefile:752: fwup-cfgfile.o] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:499: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:396: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

@georgewhewell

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563040
