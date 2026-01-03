From: "eldondev" <eldondev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xinetd
Date: Sat, 03 Jan 2026 03:14:03 +0000
Message-ID: <476485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476485
X-GitHub-Login: eldondev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-env -f '<nixpkgs>' -iA xinetd`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318227298

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/x633wqf8j60vqipkv6vxgvamh3xbsjxr-xinetd-2.3.15.4.tar.xz
source root is xinetd-2.3.15.4
setting SOURCE_DATE_EPOCH to timestamp 1529655089 of file "xinetd-2.3.15.4/src/connection.c"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/rskjc28si63plcxmrjnlp6lzjzcydg22-xinetd-2.3.15.4
checking for a BSD-compatible install... /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking how to run the C preprocessor... gcc -E
checking for gcc... (cached) gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to accept ISO C89... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking for gcc option to accept ISO C99... none needed
checking for gcc option to accept ISO Standard C... (cached) none needed
checking whether ln -s works... yes
checking whether make sets $(MAKE)... (cached) yes
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/k06ssckzrzn9jjvvs4n62m6567zmbx6x-gnused-4.9/bin/sed
checking for grep that handles long lines and -e... /nix/store/qfmq7p42ak5yn389qvx7zpxkan5i4xiy-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/qfmq7p42ak5yn389qvx7zpxkan5i4xiy-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/qfmq7p42ak5yn389qvx7zpxkan5i4xiy-gnugrep-3.12/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/dd
checking how to truncate binary pipes... /nix/store/d75200gb22v7p0703h5jrkgg8bqydk5q-coreutils-9.8/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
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
checking pkg-config is at least version 0.20... yes
checking for log10 in -lm... yes
checking for stdlib.h... (cached) yes
checking for unistd.h... (cached) yes
checking for sys/param.h... yes
checking for getpagesize... yes
checking for working mmap... yes
checking sys/filio.h usability... no
checking sys/filio.h presence... no
checking for sys/filio.h... no
checking for poll... yes
checking for request_init in -lwrap... no
configure: WARNING: Not using libwrap from tcp_wrappers
checking for libselinux... no
configure: WARNING: selinux support will not be built in
checking for libtirpc... yes
checking whether C compiler accepts -fno-strict-overflow... yes
checking whether C compiler accepts -D_FORTIFY_SOURCE=2... yes
checking whether C compiler accepts -fstack-protector-all... yes
checking whether the linker accepts -fstack-protector-all... yes
checking whether C compiler accepts -Wstack-protector... yes
checking whether C compiler accepts --param ssp-buffer-size=1... yes
checking whether C compiler accepts -fPIE... yes
checking whether the linker accepts -fPIE -pie... yes
checking whether the linker accepts -Wl,-z,relro... yes
checking whether the linker accepts -Wl,-z,now... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
configure:
==============================================================================
Build configuration:
    debug:              no
    werror:             no
    labeled-networking: no
    libwrap:            no
    loadavg:            yes
    rpc:                auto
    HARDEN_CFLAGS:       -fno-strict-overflow -D_FORTIFY_SOURCE=2 -fstack-protector-all -Wstack-protector --param ssp-buffer-size=1 -fPIE
    HARDEN_LDFLAGS:      -pie -Wl,-z,relro -Wl,-z,now
==============================================================================

Running phase: buildPhase
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
make  all-am
make[1]: Entering directory '/build/xinetd-2.3.15.4'
  CC       src/itox.o
  CC       src/sio/sio.lo
  CC       src/sio/siosup.lo
  CC       src/sio/sprint.lo
  CCLD     libsio.la
ar: `u' modifier ignored since `D' is the default (see `U')
  CC       src/str/strparse.lo
  CC       src/str/strprint.lo
  CC       src/str/strutil.lo
  CCLD     libstr.la
ar: `u' modifier ignored since `D' is the default (see `U')
  CCLD     itox
  CC       src/xinetd-access.o
  CC       src/xinetd-addr.o
src/addr.c: In function 'addrlist_free':
src/addr.c:265:27: error: passing argument 2 of 'pset_apply' from incompatible pointer type [-Wincompatible-pointer-types]
  265 |    pset_apply( addr_list, free, NULL ) ;
      |                           ^~~~
      |                           |
      |                           void (*)(void *)
In file included from src/addr.h:16,
                 from src/addr.c:29:
./src/pset/pset.h:41:38: note: expected 'void (*)(void)' but argument is of type 'void (*)(void *)'
   41 | void pset_apply( pset_h pset, void (*func)(), void *arg );
      |                               ~~~~~~~^~~~~~~
In file included from src/addr.c:18:
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/stdlib.h:687:13: note: 'free' declared here
  687 | extern void free (void *__ptr) __THROW;
      |             ^~~~
src/addr.c: In function 'explicit_mask':
src/addr.c:425:15: error: too many arguments to function 'op'; expected 0, have 2
  425 |    return( ( (*op)( addr_list, &ca ) == OK ) ? PARSED : ERROR ) ;
      |              ~^~~~  ~~~~~~~~~
src/addr.c: In function 'net_addr':
src/addr.c:480:21: error: too many arguments to function 'op'; expected 0, have 2
  480 |          return( ( (*op)( addr_list, &ca ) == OK ) ? PARSED : ERROR ) ;
      |                    ~^~~~  ~~~~~~~~~
src/addr.c: In function 'numeric_addr':
src/addr.c:559:15: error: too many arguments to function 'op'; expected 0, have 2
  559 |    return( ( (*op)( addr_list, &ca ) == OK ) ? PARSED : ERROR ) ;
      |              ~^~~~  ~~~~~~~~~
src/addr.c: In function 'host_addr':
src/addr.c:587:16: error: too many arguments to function 'op'; expected 0, have 2
  587 |          if ( (*op)( addr_list, &ca ) == FAILED )
      |               ~^~~~  ~~~~~~~~~
src/addr.c:613:10: error: too many arguments to function 'op'; expected 0, have 2
  613 |    if ( (*op)( addr_list, &ca ) == FAILED )
      |         ~^~~~  ~~~~~~~~~
src/addr.c: In function 'factorized_addr':
src/addr.c:703:25: error: too many arguments to function 'op'; expected 0, have 2
  703 |                   if ( (*op)( addr_list, &ca ) == FAILED )
      |                        ~^~~~  ~~~~~~~~~
src/addr.c: In function 'addrlist_op':
src/addr.c:749:10: error: initialization of 'result_e (*)(void)' from incompatible pointer type 'result_e (*)(const char *, status_e (*)(void), struct __pset *)' [-Wincompatible-pointer-types]
  749 |          numeric_addr,
      |          ^~~~~~~~~~~~
src/addr.c:749:10: note: (near initialization for 'addr_parser[0]')
src/addr.c:489:17: note: 'numeric_addr' declared here
  489 | static result_e numeric_addr( const char *str_addr,
      |                 ^~~~~~~~~~~~
src/addr.c:750:10: error: initialization of 'result_e (*)(void)' from incompatible pointer type 'result_e (*)(const char *, status_e (*)(void), struct __pset *)' [-Wincompatible-pointer-types]
  750 |          host_addr,
      |          ^~~~~~~~~
src/addr.c:750:10: note: (near initialization for 'addr_parser[1]')
src/addr.c:567:17: note: 'host_addr' declared here
  567 | static result_e host_addr( const char *str_addr, status_e (*op)(), pset_h addr_list )
      |                 ^~~~~~~~~
src/addr.c:751:10: error: initialization of 'result_e (*)(void)' from incompatible pointer type 'result_e (*)(const char *, status_e (*)(void), struct __pset *)' [-Wincompatible-pointer-types]
  751 |          explicit_mask,
      |          ^~~~~~~~~~~~~
src/addr.c:751:10: note: (near initialization for 'addr_parser[2]')
src/addr.c:361:17: note: 'explicit_mask' declared here
  361 | static result_e explicit_mask( const char *str_addr, statfunc op,
      |                 ^~~~~~~~~~~~~
src/addr.c:752:10: error: initialization of 'result_e (*)(void)' from incompatible pointer type 'result_e (*)(const char *, status_e (*)(void), struct __pset *)' [-Wincompatible-pointer-types]
  752 |          factorized_addr,
      |          ^~~~~~~~~~~~~~~
src/addr.c:752:10: note: (near initialization for 'addr_parser[3]')
src/addr.c:629:17: note: 'factorized_addr' declared here
  629 | static result_e factorized_addr( const char *str_addr,
      |                 ^~~~~~~~~~~~~~~
src/addr.c:753:10: error: initialization of 'result_e (*)(void)' from incompatible pointer type 'result_e (*)(const char *, status_e (*)(void), struct __pset *)' [-Wincompatible-pointer-types]
  753 |          net_addr,
      |          ^~~~~~~~
src/addr.c:753:10: note: (near initialization for 'addr_parser[4]')
src/addr.c:433:17: note: 'net_addr' declared here
  433 | static result_e net_addr( const char *str_addr, statfunc op, pset_h addr_list )
      |                 ^~~~~~~~
src/addr.c:765:17: error: too many arguments to function 'addr_parser[i]'; expected 0, have 3
  765 |       switch ( (*addr_parser[ i ])( str_addr, op, addr_list ) )
      |                ~^~~~~~~~~~~~~~~~~~  ~~~~~~~~
src/addr.c: In function 'addrlist_add':
src/addr.c:782:36: error: passing argument 2 of 'addrlist_op' from incompatible pointer type [-Wincompatible-pointer-types]
  782 |    return( addrlist_op( addr_list, add, str_addr ) ) ;
      |                                    ^~~
      |                                    |
      |                                    status_e (*)(struct __pset *, const struct comp_addr *)
src/addr.c:743:42: note: expected 'status_e (*)(void)' but argument is of type 'status_e (*)(struct __pset *, const struct comp_addr *)'
  743 |                               status_e (*op)(),
      |                               ~~~~~~~~~~~^~~~~
src/addr.c:289:17: note: 'add' declared here
  289 | static status_e add( pset_h addr_list, const struct comp_addr *cap )
      |                 ^~~
src/addr.c: In function 'addrlist_remove':
src/addr.c:788:36: error: passing argument 2 of 'addrlist_op' from incompatible pointer type [-Wincompatible-pointer-types]
  788 |    return( addrlist_op( addr_list, xremove, str_addr ) ) ;
      |                                    ^~~~~~~
      |                                    |
      |                                    status_e (*)(struct __pset *, const struct comp_addr *)
src/addr.c:743:42: note: expected 'status_e (*)(void)' but argument is of type 'status_e (*)(struct __pset *, const struct comp_addr *)'
  743 |                               status_e (*op)(),
      |                               ~~~~~~~~~~~^~~~~
src/addr.c:320:17: note: 'xremove' declared here
  320 | static status_e xremove( pset_h addr_list, const struct comp_addr *cap )
      |                 ^~~~~~~
make[1]: *** [Makefile:1163: src/xinetd-addr.o] Error 1
make[1]: Leaving directory '/build/xinetd-2.3.15.4'
make: *** [Makefile:668: all] Error 2
```
### Additional context

Related to gcc upgade #475479

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05pre919991.cad22e7d996a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ricxl8ir2gagb2ys4lhzgqrkcanvzsj7-nixos/nixos`

### Notify maintainers

@fgaz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476485
