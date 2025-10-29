From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.mingwW64.libsysprof-capture
Date: Wed, 29 Oct 2025 02:50:21 +0000
Message-ID: <456657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456657
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

-

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Build targets in project: 1

sysprof 48.0

  User defined options
    Cross files  : /nix/store/nwkd5pi28dngfsf9lm210vs8k6jfa4kf-cross-file.conf
    auto_features: enabled
    bindir       : /nix/store/40w7llc2p2d31ps0k2qnvj234hna5pnn-libsysprof-capture-x86_64-w64-mingw32-48.0/bin
    buildtype    : plain
    debuginfod   : disabled
    examples     : false
    gtk          : false
    help         : false
    includedir   : /nix/store/40w7llc2p2d31ps0k2qnvj234hna5pnn-libsysprof-capture-x86_64-w64-mingw32-48.0/include
    infodir      : /nix/store/40w7llc2p2d31ps0k2qnvj234hna5pnn-libsysprof-capture-x86_64-w64-mingw32-48.0/share/info
    libdir       : /nix/store/40w7llc2p2d31ps0k2qnvj234hna5pnn-libsysprof-capture-x86_64-w64-mingw32-48.0/lib
    libexecdir   : /nix/store/40w7llc2p2d31ps0k2qnvj234hna5pnn-libsysprof-capture-x86_64-w64-mingw32-48.0/libexec
    libsysprof   : false
    localedir    : /nix/store/40w7llc2p2d31ps0k2qnvj234hna5pnn-libsysprof-capture-x86_64-w64-mingw32-48.0/share/locale
    mandir       : /nix/store/40w7llc2p2d31ps0k2qnvj234hna5pnn-libsysprof-capture-x86_64-w64-mingw32-48.0/share/man
    polkit-agent : disabled
    prefix       : /nix/store/40w7llc2p2d31ps0k2qnvj234hna5pnn-libsysprof-capture-x86_64-w64-mingw32-48.0
    sbindir      : /nix/store/40w7llc2p2d31ps0k2qnvj234hna5pnn-libsysprof-capture-x86_64-w64-mingw32-48.0/sbin
    sysprofd     : none
    tests        : false
    tools        : false
    wrap_mode    : nodownload

Found ninja-1.13.1 at /nix/store/asj4vdlgiqpcqc45lq29r4hv4wlfbl63-ninja-1.13.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
build flags: -j16
[1/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer.c.obj
FAILED: [code=1] src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer.c.obj 
x86_64-w64-mingw32-gcc -Isrc/libsysprof-capture/libsysprof-capture-4.a.p -Isrc/libsysprof-capture -I../src/libsysprof-capture -I/build/sysprof-48.0/build -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu17 -DSYSPROF_COMPILATION -D_GNU_SOURCE -D_POSIX_C_SOURCE=200809L -Wcast-align -Wdeclaration-after-statement -Wformat-nonliteral -Wformat-security -Wmissing-include-dirs -Wnested-externs -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wno-cast-function-type -Wpointer-arith -Wredundant-decls -Wswitch-default -Wswitch-enum -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=empty-body -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=int-conversion -Werror=misleading-indentation -Werror=missing-include-dirs -Werror=overflow -Werror=return-type -Werror=shadow -Werror=strict-prototypes -Werror=undef -pthread -DSYSPROF_CAPTURE_COMPILATION -MD -MQ src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer.c.obj -MF src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer.c.obj.d -o src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer.c.obj -c ../src/libsysprof-capture/sysprof-capture-writer.c
../src/libsysprof-capture/sysprof-capture-writer.c:63:11: fatal error: endian.h: No such file or directory
   63 | # include <endian.h>
      |           ^~~~~~~~~~
compilation terminated.
[2/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-condition.c.obj
FAILED: [code=1] src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-condition.c.obj 
x86_64-w64-mingw32-gcc -Isrc/libsysprof-capture/libsysprof-capture-4.a.p -Isrc/libsysprof-capture -I../src/libsysprof-capture -I/build/sysprof-48.0/build -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu17 -DSYSPROF_COMPILATION -D_GNU_SOURCE -D_POSIX_C_SOURCE=200809L -Wcast-align -Wdeclaration-after-statement -Wformat-nonliteral -Wformat-security -Wmissing-include-dirs -Wnested-externs -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wno-cast-function-type -Wpointer-arith -Wredundant-decls -Wswitch-default -Wswitch-enum -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=empty-body -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=int-conversion -Werror=misleading-indentation -Werror=missing-include-dirs -Werror=overflow -Werror=return-type -Werror=shadow -Werror=strict-prototypes -Werror=undef -pthread -DSYSPROF_CAPTURE_COMPILATION -MD -MQ src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-condition.c.obj -MF src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-condition.c.obj.d -o src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-condition.c.obj -c ../src/libsysprof-capture/sysprof-capture-condition.c
In file included from ../src/libsysprof-capture/sysprof-capture-condition.h:61,
                 from ../src/libsysprof-capture/sysprof-capture-condition.c:64:
../src/libsysprof-capture/sysprof-capture-types.h:63:11: fatal error: endian.h: No such file or directory
   63 | # include <endian.h>
      |           ^~~~~~~~~~
compilation terminated.
[3/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-cursor.c.obj
FAILED: [code=1] src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-cursor.c.obj 
x86_64-w64-mingw32-gcc -Isrc/libsysprof-capture/libsysprof-capture-4.a.p -Isrc/libsysprof-capture -I../src/libsysprof-capture -I/build/sysprof-48.0/build -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu17 -DSYSPROF_COMPILATION -D_GNU_SOURCE -D_POSIX_C_SOURCE=200809L -Wcast-align -Wdeclaration-after-statement -Wformat-nonliteral -Wformat-security -Wmissing-include-dirs -Wnested-externs -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wno-cast-function-type -Wpointer-arith -Wredundant-decls -Wswitch-default -Wswitch-enum -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=empty-body -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=int-conversion -Werror=misleading-indentation -Werror=missing-include-dirs -Werror=overflow -Werror=return-type -Werror=shadow -Werror=strict-prototypes -Werror=undef -pthread -DSYSPROF_CAPTURE_COMPILATION -MD -MQ src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-cursor.c.obj -MF src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-cursor.c.obj.d -o src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-cursor.c.obj -c ../src/libsysprof-capture/sysprof-capture-cursor.c
In file included from ../src/libsysprof-capture/sysprof-capture-condition.h:61,
                 from ../src/libsysprof-capture/sysprof-capture-cursor.c:62:
../src/libsysprof-capture/sysprof-capture-types.h:63:11: fatal error: endian.h: No such file or directory
   63 | # include <endian.h>
      |           ^~~~~~~~~~
compilation terminated.
[4/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-collector.c.obj
FAILED: [code=1] src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-collector.c.obj 
x86_64-w64-mingw32-gcc -Isrc/libsysprof-capture/libsysprof-capture-4.a.p -Isrc/libsysprof-capture -I../src/libsysprof-capture -I/build/sysprof-48.0/build -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu17 -DSYSPROF_COMPILATION -D_GNU_SOURCE -D_POSIX_C_SOURCE=200809L -Wcast-align -Wdeclaration-after-statement -Wformat-nonliteral -Wformat-security -Wmissing-include-dirs -Wnested-externs -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wno-cast-function-type -Wpointer-arith -Wredundant-decls -Wswitch-default -Wswitch-enum -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=empty-body -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=int-conversion -Werror=misleading-indentation -Werror=missing-include-dirs -Werror=overflow -Werror=return-type -Werror=shadow -Werror=strict-prototypes -Werror=undef -pthread -DSYSPROF_CAPTURE_COMPILATION -MD -MQ src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-collector.c.obj -MF src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-collector.c.obj.d -o src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-collector.c.obj -c ../src/libsysprof-capture/sysprof-collector.c
../src/libsysprof-capture/sysprof-collector.c:62:10: fatal error: poll.h: No such file or directory
   62 | #include <poll.h>
      |          ^~~~~~~~
compilation terminated.
[5/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-clock.c.obj
FAILED: [code=1] src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-clock.c.obj 
x86_64-w64-mingw32-gcc -Isrc/libsysprof-capture/libsysprof-capture-4.a.p -Isrc/libsysprof-capture -I../src/libsysprof-capture -I/build/sysprof-48.0/build -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu17 -DSYSPROF_COMPILATION -D_GNU_SOURCE -D_POSIX_C_SOURCE=200809L -Wcast-align -Wdeclaration-after-statement -Wformat-nonliteral -Wformat-security -Wmissing-include-dirs -Wnested-externs -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wno-cast-function-type -Wpointer-arith -Wredundant-decls -Wswitch-default -Wswitch-enum -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=empty-body -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=int-conversion -Werror=misleading-indentation -Werror=missing-include-dirs -Werror=overflow -Werror=return-type -Werror=shadow -Werror=strict-prototypes -Werror=undef -pthread -DSYSPROF_CAPTURE_COMPILATION -MD -MQ src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-clock.c.obj -MF src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-clock.c.obj.d -o src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-clock.c.obj -c ../src/libsysprof-capture/sysprof-clock.c
In file included from ../src/libsysprof-capture/sysprof-clock.c:62:
../src/libsysprof-capture/sysprof-clock.h: In function 'sysprof_clock_get_current_time':
../src/libsysprof-capture/sysprof-clock.h:86:13: error: 'CLOCK_MONOTONIC' undeclared (first use in this function)
   86 |     clock = CLOCK_MONOTONIC;
      |             ^~~~~~~~~~~~~~~
../src/libsysprof-capture/sysprof-clock.h:86:13: note: each undeclared identifier is reported only once for each function it appears in
../src/libsysprof-capture/sysprof-clock.h:88:3: error: implicit declaration of function 'clock_gettime' [-Wimplicit-function-declaration]
   88 |   clock_gettime (clock, &ts);
      |   ^~~~~~~~~~~~~
../src/libsysprof-capture/sysprof-clock.h:88:3: warning: nested extern declaration of 'clock_gettime' [-Wnested-externs]
In file included from ../src/libsysprof-capture/sysprof-clock.c:63:
../src/libsysprof-capture/sysprof-macros-internal.h: At top level:
../src/libsysprof-capture/sysprof-macros-internal.h:68:11: fatal error: byteswap.h: No such file or directory
   68 | # include <byteswap.h>
      |           ^~~~~~~~~~~~
compilation terminated.
[6/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-platform.c.obj
FAILED: [code=1] src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-platform.c.obj 
x86_64-w64-mingw32-gcc -Isrc/libsysprof-capture/libsysprof-capture-4.a.p -Isrc/libsysprof-capture -I../src/libsysprof-capture -I/build/sysprof-48.0/build -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu17 -DSYSPROF_COMPILATION -D_GNU_SOURCE -D_POSIX_C_SOURCE=200809L -Wcast-align -Wdeclaration-after-statement -Wformat-nonliteral -Wformat-security -Wmissing-include-dirs -Wnested-externs -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wno-cast-function-type -Wpointer-arith -Wredundant-decls -Wswitch-default -Wswitch-enum -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=empty-body -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=int-conversion -Werror=misleading-indentation -Werror=missing-include-dirs -Werror=overflow -Werror=return-type -Werror=shadow -Werror=strict-prototypes -Werror=undef -pthread -DSYSPROF_CAPTURE_COMPILATION -MD -MQ src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-platform.c.obj -MF src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-platform.c.obj.d -o src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-platform.c.obj -c ../src/libsysprof-capture/sysprof-platform.c
../src/libsysprof-capture/sysprof-platform.c:61:10: fatal error: sys/syscall.h: No such file or directory
   61 | #include <sys/syscall.h>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
[7/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-address.c.obj
[8/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/mapped-ring-buffer.c.obj
FAILED: [code=1] src/libsysprof-capture/libsysprof-capture-4.a.p/mapped-ring-buffer.c.obj 
x86_64-w64-mingw32-gcc -Isrc/libsysprof-capture/libsysprof-capture-4.a.p -Isrc/libsysprof-capture -I../src/libsysprof-capture -I/build/sysprof-48.0/build -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu17 -DSYSPROF_COMPILATION -D_GNU_SOURCE -D_POSIX_C_SOURCE=200809L -Wcast-align -Wdeclaration-after-statement -Wformat-nonliteral -Wformat-security -Wmissing-include-dirs -Wnested-externs -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wno-cast-function-type -Wpointer-arith -Wredundant-decls -Wswitch-default -Wswitch-enum -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=empty-body -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=int-conversion -Werror=misleading-indentation -Werror=missing-include-dirs -Werror=overflow -Werror=return-type -Werror=shadow -Werror=strict-prototypes -Werror=undef -pthread -DSYSPROF_CAPTURE_COMPILATION -MD -MQ src/libsysprof-capture/libsysprof-capture-4.a.p/mapped-ring-buffer.c.obj -MF src/libsysprof-capture/libsysprof-capture-4.a.p/mapped-ring-buffer.c.obj.d -o src/libsysprof-capture/libsysprof-capture-4.a.p/mapped-ring-buffer.c.obj -c ../src/libsysprof-capture/mapped-ring-buffer.c
../src/libsysprof-capture/mapped-ring-buffer.c:62:10: fatal error: sys/mman.h: No such file or directory
   62 | #include <sys/mman.h>
      |          ^~~~~~~~~~~~
compilation terminated.
[9/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-reader.c.obj
FAILED: [code=1] src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-reader.c.obj 
x86_64-w64-mingw32-gcc -Isrc/libsysprof-capture/libsysprof-capture-4.a.p -Isrc/libsysprof-capture -I../src/libsysprof-capture -I/build/sysprof-48.0/build -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu17 -DSYSPROF_COMPILATION -D_GNU_SOURCE -D_POSIX_C_SOURCE=200809L -Wcast-align -Wdeclaration-after-statement -Wformat-nonliteral -Wformat-security -Wmissing-include-dirs -Wnested-externs -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wno-cast-function-type -Wpointer-arith -Wredundant-decls -Wswitch-default -Wswitch-enum -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=empty-body -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=int-conversion -Werror=misleading-indentation -Werror=missing-include-dirs -Werror=overflow -Werror=return-type -Werror=shadow -Werror=strict-prototypes -Werror=undef -pthread -DSYSPROF_CAPTURE_COMPILATION -MD -MQ src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-reader.c.obj -MF src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-reader.c.obj.d -o src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-reader.c.obj -c ../src/libsysprof-capture/sysprof-capture-reader.c
In file included from ../src/libsysprof-capture/sysprof-capture-reader.h:61,
                 from ../src/libsysprof-capture/sysprof-capture-reader.c:69:
../src/libsysprof-capture/sysprof-capture-types.h:63:11: fatal error: endian.h: No such file or directory
   63 | # include <endian.h>
      |           ^~~~~~~~~~
compilation terminated.
[10/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer-cat.c.obj
FAILED: [code=1] src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer-cat.c.obj 
x86_64-w64-mingw32-gcc -Isrc/libsysprof-capture/libsysprof-capture-4.a.p -Isrc/libsysprof-capture -I../src/libsysprof-capture -I/build/sysprof-48.0/build -fvisibility=hidden -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=gnu17 -DSYSPROF_COMPILATION -D_GNU_SOURCE -D_POSIX_C_SOURCE=200809L -Wcast-align -Wdeclaration-after-statement -Wformat-nonliteral -Wformat-security -Wmissing-include-dirs -Wnested-externs -Wno-missing-field-initializers -Wno-sign-compare -Wno-unused-parameter -Wno-cast-function-type -Wpointer-arith -Wredundant-decls -Wswitch-default -Wswitch-enum -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=empty-body -Werror=implicit-function-declaration -Werror=pointer-arith -Werror=init-self -Werror=int-conversion -Werror=misleading-indentation -Werror=missing-include-dirs -Werror=overflow -Werror=return-type -Werror=shadow -Werror=strict-prototypes -Werror=undef -pthread -DSYSPROF_CAPTURE_COMPILATION -MD -MQ src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer-cat.c.obj -MF src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer-cat.c.obj.d -o src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-writer-cat.c.obj -c ../src/libsysprof-capture/sysprof-capture-writer-cat.c
In file included from ../src/libsysprof-capture/sysprof-capture-condition.h:61,
                 from ../src/libsysprof-capture/sysprof-capture.h:62,
                 from ../src/libsysprof-capture/sysprof-capture-writer-cat.c:66:
../src/libsysprof-capture/sysprof-capture-types.h:63:11: fatal error: endian.h: No such file or directory
   63 | # include <endian.h>
      |           ^~~~~~~~~~
compilation terminated.
[11/12] Compiling C object src/libsysprof-capture/libsysprof-capture-4.a.p/sysprof-capture-util.c.obj
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

x86_64-linux

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19 @bobby285271 @hedning @jtojnar @dasj19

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
GitHub: https://github.com/NixOS/nixpkgs/issues/456657
