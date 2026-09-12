From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.libcap_ng
Date: Sat, 12 Sep 2026 22:20:57 +0000
Message-ID: <562705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562705
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```
nix build ".#pkgsStatic.libcap_ng"
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1ms6h943w9p8whx8m71wzfd6bczn61ff-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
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
autoreconf: running: /nix/store/khvvqawiqhcz4i4frnxn7wjxchps7wj5-autoconf-2.73/bin/autoconf --force
autoreconf: running: /nix/store/khvvqawiqhcz4i4frnxn7wjxchps7wj5-autoconf-2.73/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:41: installing './compile'
configure.ac:39: installing './config.guess'
configure.ac:39: installing './config.sub'
configure.ac:40: installing './install-sh'
configure.ac:40: installing './missing'
bindings/python3/Makefile.am: installing './depcomp'
bindings/python3/Makefile.am:30: installing './py-compile'
parallel-tests: installing './test-driver'
utils/cap-audit/test/Makefile.am:24: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_event.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:24: but option 'subdir-objects' is disabled
automake: warning: possible forward-incompatibility.
automake: At least one source file is in a subdirectory, but the 'subdir-objects'
automake: automake option hasn't been enabled.  For now, the corresponding output
automake: object file(s) will be placed in the top-level directory.  However, this
automake: behavior may change in a future Automake major version, with object
automake: files being placed in the same subdirectory as the corresponding sources.
automake: You are advised to start using 'subdir-objects' option throughout your
automake: project, to avoid future incompatibility.
utils/cap-audit/test/Makefile.am:24: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_analyze.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:24: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:24: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_capset.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:24: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:24: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_outcome.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:24: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:29: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_event.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:29: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:29: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_analyze.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:29: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:29: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_capset.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:29: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:29: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_json.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:29: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:29: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_outcome.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:29: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:29: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_yaml.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:29: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:18: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_path.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:18: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:37: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_analyze.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:37: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:37: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_capset.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:37: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:37: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_outcome.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:37: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:41: warning: source file '${top_srcdir}/utils/cap-audit/cap_audit_service.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:41: but option 'subdir-objects' is disabled
utils/cap-audit/test/Makefile.am:15: warning: source file '${top_srcdir}/utils/cap-audit/classify_app.c' is in a subdirectory,
utils/cap-audit/test/Makefile.am:15: but option 'subdir-objects' is disabled
utils/test/Makefile.am:18: warning: source file '${top_srcdir}/utils/pscap.c' is in a subdirectory,
utils/test/Makefile.am:18: but option 'subdir-objects' is disabled
utils/test/Makefile.am:18: warning: source file '${top_srcdir}/utils/netcap.c' is in a subdirectory,
utils/test/Makefile.am:18: but option 'subdir-objects' is disabled
utils/test/Makefile.am:18: warning: source file '${top_srcdir}/utils/proc-account.c' is in a subdirectory,
utils/test/Makefile.am:18: but option 'subdir-objects' is disabled
utils/test/Makefile.am:18: warning: source file '${top_srcdir}/utils/proc-llist.c' is in a subdirectory,
utils/test/Makefile.am:18: but option 'subdir-objects' is disabled
utils/test/Makefile.am:18: warning: source file '${top_srcdir}/utils/proc-output.c' is in a subdirectory,
utils/test/Makefile.am:18: but option 'subdir-objects' is disabled
utils/test/Makefile.am:18: warning: source file '${top_srcdir}/utils/proc-sanitize.c' is in a subdirectory,
utils/test/Makefile.am:18: but option 'subdir-objects' is disabled
utils/test/Makefile.am:13: warning: source file '${top_srcdir}/utils/filecap-path.c' is in a subdirectory,
utils/test/Makefile.am:13: but option 'subdir-objects' is disabled
utils/test/Makefile.am:13: warning: source file '${top_srcdir}/utils/proc-account.c' is in a subdirectory,
utils/test/Makefile.am:13: but option 'subdir-objects' is disabled
utils/test/Makefile.am:13: warning: source file '${top_srcdir}/utils/proc-status.c' is in a subdirectory,
utils/test/Makefile.am:13: but option 'subdir-objects' is disabled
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
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/sh"
configure flags: --disable-dependency-tracking --prefix=/nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5 --bindir=/nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5/bin --sbindir=/nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5/sbin --includedir=/nix/store/34sqwbj5fhhaaka8zsg5zj9f0xirlqa7-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5-dev/include --mandir=/nix/store/lhpgq61sf0fpmpmzzj2yjy9ycmdm14mf-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5-man/share/man --infodir=/nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5/share/info --docdir=/nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5/share/doc/libcap-ng --libdir=/nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5/lib --libexecdir=/nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5/libexec --localedir=/nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5/share/locale --without-python --with-capability_header=\'/nix/store/vqvgrzwwpxwckalbxcl90wj05zx1xryf-linux-headers-static-7.2/include/linux/capability.h\' --enable-static --disable-shared --disable-shared --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-musl
Configuring libcap-ng
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-musl
checking target system type... x86_64-unknown-linux-musl
checking for a BSD-compatible install... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for x86_64-unknown-linux-musl-strip... x86_64-unknown-linux-musl-strip
checking for a race-free mkdir -p... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking how to print strings... printf
checking whether make supports the include directive... yes (GNU style)
checking for x86_64-unknown-linux-musl-gcc... x86_64-unknown-linux-musl-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether x86_64-unknown-linux-musl-gcc accepts -g... yes
checking for x86_64-unknown-linux-musl-gcc option to enable C23 features... unsupported
checking for x86_64-unknown-linux-musl-gcc option to enable C11 features... none needed
checking whether x86_64-unknown-linux-musl-gcc understands -c and -o together... yes
checking dependency style of x86_64-unknown-linux-musl-gcc... none
checking for a sed that does not truncate output... /nix/store/qf2wzyq4irhgyhnq3s2hz0ldjq3w8a3x-gnused-4.10/bin/sed
checking for grep that handles long lines and -e... /nix/store/xmvbzzxm5snla5a2cyfhm7hjy9bifx7n-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/xmvbzzxm5snla5a2cyfhm7hjy9bifx7n-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/xmvbzzxm5snla5a2cyfhm7hjy9bifx7n-gnugrep-3.12/bin/grep -F
checking for ld used by x86_64-unknown-linux-musl-gcc... x86_64-unknown-linux-musl-ld
checking if the linker (x86_64-unknown-linux-musl-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... x86_64-unknown-linux-musl-nm
checking the name lister (x86_64-unknown-linux-musl-nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 32768
checking how to convert x86_64-unknown-linux-gnu file names to x86_64-unknown-linux-musl format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for x86_64-unknown-linux-musl-ld option to reload object files... -r
checking for file... file
checking for x86_64-unknown-linux-musl-objdump... x86_64-unknown-linux-musl-objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for x86_64-unknown-linux-musl-dlltool... no
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for x86_64-unknown-linux-musl-ranlib... x86_64-unknown-linux-musl-ranlib
checking for x86_64-unknown-linux-musl-ar... x86_64-unknown-linux-musl-ar
checking for archiver @FILE support... @
checking for x86_64-unknown-linux-musl-strip... (cached) x86_64-unknown-linux-musl-strip
checking command to parse x86_64-unknown-linux-musl-nm output from x86_64-unknown-linux-musl-gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/dd
checking how to truncate binary pipes... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/dd bs=4096 count=1
checking for x86_64-unknown-linux-musl-mt... no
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
checking if x86_64-unknown-linux-musl-gcc supports -fno-rtti -fno-exceptions... no
checking for x86_64-unknown-linux-musl-gcc option to produce PIC... -fPIC -DPIC
checking if x86_64-unknown-linux-musl-gcc PIC flag -fPIC -DPIC works... yes
checking if x86_64-unknown-linux-musl-gcc static flag -static works... yes
checking if x86_64-unknown-linux-musl-gcc supports -c -o file.o... yes
checking if x86_64-unknown-linux-musl-gcc supports -c -o file.o... (cached) yes
checking whether the x86_64-unknown-linux-musl-gcc linker (x86_64-unknown-linux-musl-ld -m elf_x86_64) supports shared libraries... yes
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... no
checking whether to build static libraries... yes
checking pkg-config is at least version 0.9.0... yes
.
Checking for programs
checking for x86_64-unknown-linux-musl-gcc... (cached) x86_64-unknown-linux-musl-gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether x86_64-unknown-linux-musl-gcc accepts -g... (cached) yes
checking for x86_64-unknown-linux-musl-gcc option to enable C23 features... (cached) unsupported
checking for x86_64-unknown-linux-musl-gcc option to enable C11 features... (cached) none needed
checking whether x86_64-unknown-linux-musl-gcc understands -c and -o together... (cached) yes
checking dependency style of x86_64-unknown-linux-musl-gcc... (cached) none
checking for gawk... (cached) gawk
checking for __atomic_load_n... yes
checking enable-deprecated... no
.
Checking for header files
checking for linux/capability.h... yes
checking for sys/xattr.h... yes
checking for linux/securebits.h... yes
checking for bluetooth/bluetooth.h... no
checking for bluetooth/hci.h... no
checking for linux/inet_diag.h... yes
checking for linux/netlink.h... yes
checking for linux/sock_diag.h... yes
checking for sys/socket.h... yes
checking for linux/vm_sockets.h... yes
checking for linux/vm_sockets_diag.h... yes
checking for pthread.h... yes
checking for library containing pthread_atfork... none required
checking for sys/vfs.h... yes
checking for linux/magic.h... yes
configure: netcap advanced mode enabled
checking __attr_dealloc_free support... no
checking for -Wformat-truncation... yes
checking for sys/syscall.h... yes
checking for x86_64-unknown-linux-musl-gcc options to detect undeclared functions... none needed
checking for x86_64-unknown-linux-musl-gcc options to ignore future-version functions... none needed
checking whether PR_CAP_AMBIENT is declared... yes
checking whether VFS_CAP_REVISION_2 is declared... yes
checking whether VFS_CAP_REVISION_3 is declared... yes
checking whether CAP_EPOLLWAKEUP is declared... no
checking whether CAP_WAKE_ALARM is declared... yes
checking whether CAP_BLOCK_SUSPEND is declared... yes
checking whether CAP_AUDIT_READ is declared... yes
checking whether CAP_PERFMON is declared... yes
checking whether CAP_BPF is declared... yes
checking whether CAP_CHECKPOINT_RESTORE is declared... yes
checking whether to create python3 bindings... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating src/libcap-ng.pc
config.status: creating src/test/Makefile
config.status: creating bindings/Makefile
config.status: creating bindings/python3/Makefile
config.status: creating bindings/src/Makefile
config.status: creating bindings/python3/test/Makefile
config.status: creating bindings/test/Makefile
config.status: creating utils/Makefile
config.status: creating utils/test/Makefile
config.status: creating utils/cap-audit/Makefile
config.status: creating utils/cap-audit/test/Makefile
config.status: creating m4/Makefile
config.status: creating docs/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing utils/netcap.8 commands
.


  libcap-ng Version:      0.9.5
  Target:                 x86_64-unknown-linux-musl
  Installation prefix:    /nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5
  Build Kernel:           7.2.3
  Compiler:               x86_64-unknown-linux-musl-gcc
  Compiler flags:
                          -g -O2
  __attr_dealloc_free support:  no
  netcap advanced mode:  enabled
  netcap VSOCK support:  enabled
  cap-audit vmlinux.h:   n/a (cap-audit disabled)
  
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32 SHELL=/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash
make  all-recursive
make[1]: Entering directory '/build/source'
Making all in src
make[2]: Entering directory '/build/source/src'
Making all in test
make[3]: Entering directory '/build/source/src/test'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/source/src/test'
make[3]: Entering directory '/build/source/src'
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../libtool  --tag=CC   --mode=compile x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I..  -fPIC -DPIC -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o cap-ng.lo cap-ng.c
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../libtool  --tag=CC   --mode=compile x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I..  -fPIC -DPIC -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o lookup_table.lo lookup_table.c
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../libtool  --tag=CC   --mode=compile x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I. -I..  -fPIC -DPIC -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o libdrop_ambient.lo libdrop_ambient.c
libtool: compile:  x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I.. -fPIC -DPIC -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c lookup_table.c -o lookup_table.o
libtool: compile:  x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I.. -fPIC -DPIC -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c libdrop_ambient.c -o libdrop_ambient.o
libtool: compile:  x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I.. -I. -I.. -fPIC -DPIC -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c cap-ng.c -o cap-ng.o
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc -fPIC -DPIC -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2   -o libdrop_ambient.la -rpath /nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5/lib libdrop_ambient.lo  
libtool: link: x86_64-unknown-linux-musl-ar cr .libs/libdrop_ambient.a libdrop_ambient.o
libtool: link: x86_64-unknown-linux-musl-ranlib .libs/libdrop_ambient.a
libtool: link: ( cd ".libs" && rm -f "libdrop_ambient.la" && ln -s "../libdrop_ambient.la" "libdrop_ambient.la" )
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc -fPIC -DPIC -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -Wl,-z,relro -Wl,-z,nodelete  -o libcap-ng.la -rpath /nix/store/80hfc2q0rq7zhw52llpdzasjwazd54kn-libcap-ng-static-x86_64-unknown-linux-musl-0.9.5/lib cap-ng.lo lookup_table.lo  
libtool: link: x86_64-unknown-linux-musl-ar cr .libs/libcap-ng.a cap-ng.o lookup_table.o
libtool: link: x86_64-unknown-linux-musl-ranlib .libs/libcap-ng.a
libtool: link: ( cd ".libs" && rm -f "libcap-ng.la" && ln -s "../libcap-ng.la" "libcap-ng.la" )
make[3]: Leaving directory '/build/source/src'
make[2]: Leaving directory '/build/source/src'
Making all in utils
make[2]: Entering directory '/build/source/utils'
Making all in test
make[3]: Entering directory '/build/source/utils/test'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/source/utils/test'
Making all in cap-audit
make[3]: Entering directory '/build/source/utils/cap-audit'
make  all-recursive
make[4]: Entering directory '/build/source/utils/cap-audit'
Making all in test
make[5]: Entering directory '/build/source/utils/cap-audit/test'
make[5]: Nothing to be done for 'all'.
make[5]: Leaving directory '/build/source/utils/cap-audit/test'
make[5]: Entering directory '/build/source/utils/cap-audit'
make[5]: Nothing to be done for 'all-am'.
make[5]: Leaving directory '/build/source/utils/cap-audit'
make[4]: Leaving directory '/build/source/utils/cap-audit'
make[3]: Leaving directory '/build/source/utils/cap-audit'
make[3]: Entering directory '/build/source/utils'
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o pscap.o pscap.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o proc-account.o proc-account.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o proc-output.o proc-output.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o proc-sanitize.o proc-sanitize.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o proc-status.o proc-status.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o netcap.o netcap.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o proc-llist.o proc-llist.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o netcap-advanced.o netcap-advanced.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o filecap.o filecap.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I..  -I.. -I../src  -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -c -o filecap-path.o filecap-path.c
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Kproc-account.h:17[m[K,
                 from [01m[Kproc-account.c:22[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Kproc-sanitize.h:28[m[K,
                 from [01m[Kproc-sanitize.c:29[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Kfilecap-path.h:15[m[K,
                 from [01m[Kfilecap.c:32[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Kproc-account.h:17[m[K,
                 from [01m[Kpscap.c:37[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Kfilecap-path.h:15[m[K,
                 from [01m[Kfilecap-path.c:22[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Kproc-llist.h:30[m[K,
                 from [01m[Kproc-llist.c:28[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Kproc-account.h:17[m[K,
                 from [01m[Knetcap.c:53[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Kproc-status.h:16[m[K,
                 from [01m[Kproc-status.c:16[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Kproc-output.h:16[m[K,
                 from [01m[Kproc-output.c:19[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
In file included from [01m[Kgcc-attributes.h:7[m[K,
                 from [01m[Knetcap-advanced.h:28[m[K,
                 from [01m[Knetcap-advanced.c:63[m[K:
[01m[K/nix/store/71ydp3bkg9c37kc3hngij1hyg7m61gvw-x86_64-unknown-linux-musl-gcc-15.3.0/x86_64-unknown-linux-musl/sys-include/sys/cdefs.h:1:2:[m[K [01;35m[Kwarning: [m[K#warning usage of non-standard #include <sys/cdefs.h> is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wcpp-Wcpp]8;;[m[K]
    1 | #[01;35m[Kwarning[m[K usage of non-standard #include <sys/cdefs.h> is deprecated
      |  [01;35m[K^~~~~~~[m[K
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2   -o filecap filecap.o filecap-path.o ../src/libcap-ng.la 
libtool: link: x86_64-unknown-linux-musl-gcc -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -o filecap filecap.o filecap-path.o  ../src/.libs/libcap-ng.a
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2   -o pscap pscap.o proc-account.o proc-output.o proc-sanitize.o proc-status.o ../src/libcap-ng.la 
libtool: link: x86_64-unknown-linux-musl-gcc -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -o pscap pscap.o proc-account.o proc-output.o proc-sanitize.o proc-status.o  ../src/.libs/libcap-ng.a
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2   -o netcap netcap.o proc-llist.o proc-account.o proc-sanitize.o netcap-advanced.o proc-output.o proc-status.o ../src/libcap-ng.la 
libtool: link: x86_64-unknown-linux-musl-gcc -W -Wall -Wshadow -Wno-format-truncation -Wundef -D_GNU_SOURCE -g -O2 -o netcap netcap.o proc-llist.o proc-account.o proc-sanitize.o netcap-advanced.o proc-output.o proc-status.o  ../src/.libs/libcap-ng.a
make[3]: Leaving directory '/build/source/utils'
make[2]: Leaving directory '/build/source/utils'
Making all in m4
make[2]: Entering directory '/build/source/m4'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/source/m4'
Making all in docs
make[2]: Entering directory '/build/source/docs'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/source/docs'
make[2]: Entering directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
patching script interpreter paths in bindings/test bindings/python3/test
check flags: -j32 SHELL=/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash VERBOSE=y check
Making check in src
make[1]: Entering directory '/build/source/src'
Making check in test
make[2]: Entering directory '/build/source/src/test'
make  lib_test thread_test change_id_test file_caps_test securebits_test
make[3]: Entering directory '/build/source/src/test'
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o lib_test.o lib_test.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o thread_test.o thread_test.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o change_id_test.o change_id_test.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o file_caps_test.o file_caps_test.c
x86_64-unknown-linux-musl-gcc -DHAVE_CONFIG_H -I. -I../..  -I../.. -I../../src   -g -O2 -c -o securebits_test.o securebits_test.c
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc  -g -O2   -o securebits_test securebits_test.o ../../src/libcap-ng.la 
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc  -g -O2   -o thread_test thread_test.o ../../src/libcap-ng.la -lpthread 
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc  -g -O2   -o file_caps_test file_caps_test.o ../../src/libcap-ng.la 
libtool: link: x86_64-unknown-linux-musl-gcc -g -O2 -o securebits_test securebits_test.o  ../../src/.libs/libcap-ng.a
/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash ../../libtool  --tag=CC   --mode=link x86_64-unknown-linux-musl-gcc  -g -O2   -o lib_test lib_test.o ../../src/libcap-ng.la 
libtool: link: x86_64-unknown-linux-musl-gcc -g -O2 -o thread_test thread_test.o  ../../src/.libs/libcap-ng.a -lpthread
libtool: link: x86_64-unknown-linux-musl-gcc -g -O2 -o file_caps_test file_caps_test.o  ../../src/.libs/libcap-ng.a
libtool: link: x86_64-unknown-linux-musl-gcc -g -O2 -o lib_test lib_test.o  ../../src/.libs/libcap-ng.a
/nix/store/60lv8wlcr99wv4ck3sk9fzcbb4jbk2n6-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/x3ga6nq5bxfnip0lz80zb2pi111y914a-musl-static-x86_64-unknown-linux-musl-1.2.6/lib/libc.a(xattr.lo): in function `fgetxattr':
(.text.fgetxattr+0x0): multiple definition of `fgetxattr'; file_caps_test.o:/build/source/src/test/file_caps_test.c:78: first defined here
/nix/store/60lv8wlcr99wv4ck3sk9fzcbb4jbk2n6-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/x3ga6nq5bxfnip0lz80zb2pi111y914a-musl-static-x86_64-unknown-linux-musl-1.2.6/lib/libc.a(xattr.lo): in function `fsetxattr':
(.text.fsetxattr+0x0): multiple definition of `fsetxattr'; file_caps_test.o:/build/source/src/test/file_caps_test.c:129: first defined here
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:634: file_caps_test] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/source/src/test'
make[2]: *** [Makefile:995: check-am] Error 2
make[2]: Leaving directory '/build/source/src/test'
make[1]: *** [Makefile:622: check-recursive] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:466: check-recursive] Error 1
```
### Additional context

First noticed the build failure due to `boot.binfmt.preferStaticEmulators = true;`
```
      boot.binfmt = {
        emulatedSystems = [ "aarch64-linux" ];
        preferStaticEmulators = true;
      };
```
bisect: 564a0338efd2895fb6341a0faf1a86681f5e4e23 is the first 'bad' commit (libcap_ng: 0.9.3 -> 0.9.5)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.3, NixOS, 26.11 (Zokor), 26.11.20260904.801bef6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/dgl0m61l12l94psyr98mlyz7r48mkjnx-source`

### Notify maintainers

@LordGrimmauld @balsoft @andir @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/562705
