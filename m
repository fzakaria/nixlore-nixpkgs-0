From: "Yukkku" <Yukkku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: golly
Date: Thu, 01 Oct 2026 03:14:39 +0000
Message-ID: <568866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568866
X-GitHub-Login: Yukkku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Run `nix build nixpkgs#golly`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347112501

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/45mjvqd22z0qmdi9ambqddqrvw71q7r0-golly-5.0-src.tar.gz
source root is golly-5.0-src/gui-wx
setting SOURCE_DATE_EPOCH to timestamp 1761479151 of file "golly-5.0-src/gui-wx/makefile-win"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash -f makefile-gtk ENABLE_SOUND=1 G>
mkdir -p ObjGTK
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
In file included from /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/include/python3.14/Python.h:14,
                 from wxpython.cpp:81:
/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/include/python3.14/pyconfig.h:2035:9: warning: '_POSIX_C_>
 2035 | #define _POSIX_C_SOURCE 200809L
      |         ^~~~~~~~~~~~~~~
In file included from /nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/sys/types.h:25,
                 from /nix/store/989yxhf39g103vspvf7d18f7rv0lg2ml-wxwidgets-3.2.11/include/wx-3.2/wx/types.h:328,
                 from /nix/store/989yxhf39g103vspvf7d18f7rv0lg2ml-wxwidgets-3.2.11/include/wx-3.2/wx/defs.h:1035,
                 from /nix/store/989yxhf39g103vspvf7d18f7rv0lg2ml-wxwidgets-3.2.11/include/wx-3.2/wx/wxprec.h:12,
                 from wxpython.cpp:21:
/nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/features.h:319:10: note: this is the location >
  319 | # define _POSIX_C_SOURCE        202405L
      |          ^~~~~~~~~~~~~~~
/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/include/python3.14/pyconfig.h:2074:9: warning: '_XOPEN_SO>
 2074 | #define _XOPEN_SOURCE 700
      |         ^~~~~~~~~~~~~
/nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/features.h:234:10: note: this is the location >
  234 | # define _XOPEN_SOURCE  800
      |          ^~~~~~~~~~~~~
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
(cd ../lua && make all)
make[1]: Entering directory '/build/golly-5.0-src/lua'
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lapi.o lapi.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lcode.o lcode.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lctype.o lctype.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o ldebug.o ldebug.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o ldo.o ldo.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o ldump.o ldump.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lfunc.o lfunc.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lgc.o lgc.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o llex.o llex.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lmem.o lmem.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lobject.o lobject.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lopcodes.o lopcodes.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lparser.o lparser.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lstate.o lstate.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lstring.o lstring.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o ltable.o ltable.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o ltm.o ltm.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lundump.o lundump.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lvm.o lvm.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lzio.o lzio.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lauxlib.o lauxlib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lbaselib.o lbaselib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lcorolib.o lcorolib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o ldblib.o ldblib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o liolib.o liolib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lmathlib.o lmathlib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o loslib.o loslib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lstrlib.o lstrlib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o ltablib.o ltablib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o lutf8lib.o lutf8lib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o loadlib.o loadlib.c
cc -O2 -Wall -Wextra -DLUA_USE_LINUX   -c -o linit.o linit.c
ar rcu liblua.a lapi.o lcode.o lctype.o ldebug.o ldo.o ldump.o lfunc.o lgc.o llex.o lmem.o lobject.o lopcodes.o lpar>
ar: `u' modifier ignored since `D' is the default (see `U')
ranlib liblua.a
make[1]: Leaving directory '/build/golly-5.0-src/lua'
(cd ../lua && make all)
make[1]: Entering directory '/build/golly-5.0-src/lua'
make[1]: Nothing to be done for 'all'.
make[1]: Leaving directory '/build/golly-5.0-src/lua'
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
-Wl,--as-needed -Wl,-rpath,'$ORIGIN/.local/lib'  -lz `/nix/store/989yxhf39g103vspvf7d18f7rv0lg2ml-wxwidgets-3.2.11/b>
c++ -DVERSION=5.0 -DGOLLYDIR="/nix/store/0hzimqqn2sx4mdhqrmqkija8c4ij1a8y-golly-5.0/share/golly" -D_FILE_OFFSET_BITS>
../cmdline/bgolly.cpp:159:58: error: reference to 'popcount' is ambiguous
  159 |   { "",   "--popcount", "Popcount (benchmarking)", 'b', &popcount },
      |                                                          ^~~~~~~~
  • there are 2 candidates
In file included from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bits/stl_algobase.h:>
                 from /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/vector:64,
                 from ../gollybase/lifealgo.h:22,
                 from ../gollybase/qlifealgo.h:9,
                 from ../cmdline/bgolly.cpp:4:
    • candidate 1: 'template<class _Tp>  requires  __unsigned_integer<_Tp> constexpr int std::popcount(_Tp)'
      /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bit:446:5:
        446 |     popcount(_Tp __x) noexcept
            |     ^~~~~~~~
    • candidate 2: 'int popcount'
      ../cmdline/bgolly.cpp:129:29:
        129 | int render, autofit, quiet, popcount, progress ;
            |                             ^~~~~~~~
../cmdline/bgolly.cpp: In function 'int main(int, char**)':
../cmdline/bgolly.cpp:658:11: error: reference to 'popcount' is ambiguous
  658 |       if (popcount)
      |           ^~~~~~~~
  • there are 2 candidates
    • candidate 1: 'template<class _Tp>  requires  __unsigned_integer<_Tp> constexpr int std::popcount(_Tp)'
      /nix/store/5q6bdxkp7lc70gn9mnf4yiybrx8ry5xq-gcc-16.2.0/include/c++/16.2.0/bit:446:5:
        446 |     popcount(_Tp __x) noexcept
            |     ^~~~~~~~
    • candidate 2: 'int popcount'
      ../cmdline/bgolly.cpp:129:29:
        129 | int render, autofit, quiet, popcount, progress ;
            |                             ^~~~~~~~
make: *** [makefile-gtk:132: ObjGTK/bgolly.o] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11.20260929.b4fd65b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/b54nhac0czv6fq1wr72gna7vkjxfnbk9-source`

### Notify maintainers

@7c6f434c @siraben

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
GitHub: https://github.com/NixOS/nixpkgs/issues/568866
