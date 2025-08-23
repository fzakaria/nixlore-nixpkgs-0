From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gimp3
Date: Sat, 23 Aug 2025 09:41:46 +0000
Message-ID: <436140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436140
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build nixpkgs/master#gimp3

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gzjxs49wh18a1dfjb2ih5dvqsww6xnps-gimp-3.0.4.tar.xz
source root is gimp-3.0.4
setting SOURCE_DATE_EPOCH to timestamp 1747523843 of file "gimp-3.0.4/git-version.h"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/yk83y9cz6fzc6s8xv3g164hq054673h6-remove-cc-reference.patch
patching file app/gimp-version.c
applying patch /nix/store/s1v40b62byid5khcp3jdsb76pfw1vizq-hardcode-plugin-interpreters.patch
patching file plug-ins/python/pygimp.interp.in
applying patch /nix/store/7v46bb4yc6vjscasxmfw6rwqbf10gx5y-tests-dbus-conf.patch
patching file build/meson/run_test_env.sh
applying patch /nix/store/mjqyxac5jrdy6n1v96nc97kb75s3wj46-1685c86af5d6253151d0056a9677ba469ea10164.diff
patching file app/widgets/gimpcolorselectorpalette.c
patching script interpreter paths in tools/gimp-mkenums
tools/gimp-mkenums: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ysqbkcbpn3p6yjvrn2vq2zkyn4611y3f-perl-5.40.0/bin/perl"
patching script interpreter paths in plug-ins/python/colorxhtml.py plug-ins/python/file-openraster.py plug-ins/python/foggify.py plug-ins/python/gradients-save-as-css.py plug-ins/python/histogram-export.py plug-ins/python/palette-offset.py plug-ins/python/palette-sort.py plug-ins/python/palette-to-gradient.py plug-ins/python/python-eval.py plug-ins/python/spyro-plus.py
plug-ins/python/colorxhtml.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
plug-ins/python/file-openraster.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
plug-ins/python/foggify.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
plug-ins/python/gradients-save-as-css.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
plug-ins/python/histogram-export.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
plug-ins/python/palette-offset.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
plug-ins/python/palette-sort.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
plug-ins/python/palette-to-gradient.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
plug-ins/python/python-eval.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
plug-ins/python/spyro-plus.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/p52qwv47fjzg7ci4qhp3aj3dyxfl2dx9-python3-3.13.6-env/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/x54n6r73hvkfgv8gzqyb8rlzprv9ism1-gimp-3.0.4 --libdir=/nix/store/x54n6r73hvkfgv8gzqyb8rlzprv9ism1-gimp-3.0.4/lib --libexecdir=/nix/store/x54n6r73hvkfgv8gzqyb8rlzprv9ism1-gimp-3.0.4/libexec --bindir=/nix/store/x54n6r73hvkfgv8gzqyb8rlzprv9ism1-gimp-3.0.4/bin --sbindir=/nix/store/x54n6r73hvkfgv8gzqyb8rlzprv9ism1-gimp-3.0.4/sbin --includedir=/nix/store/hxgrbx57l81wm7l2cdvv79yjjg3sc14s-gimp-3.0.4-dev/include --mandir=/nix/store/x54n6r73hvkfgv8gzqyb8rlzprv9ism1-gimp-3.0.4/share/man --infodir=/nix/store/x54n6r73hvkfgv8gzqyb8rlzprv9ism1-gimp-3.0.4/share/info --localedir=/nix/store/x54n6r73hvkfgv8gzqyb8rlzprv9ism1-gimp-3.0.4/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dbug-report-url=https://github.com/NixOS/nixpkgs/issues/new -Dicc-directory=/run/current-system/sw/share/color/icc -Dcheck-update=no -Dgudev=enabled -Dheadless-tests=enabled -Dlinux-input=enabled -Dappdata-test=disabled
[1mThe Meson build system[0m
Version: 1.8.3
Source dir: [1m/build/gimp-3.0.4[0m
Build dir: [1m/build/gimp-3.0.4/build[0m
Build type: [1mnative build[0m
Project name: [1mgimp[0m
Project version: [1m3.0.4[0m
C compiler for the host machine: [1mgcc[0m (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.44
C++ compiler for the host machine: [1mg++[0m (gcc 14.3.0 "g++ (GCC) 14.3.0")
C++ linker for the host machine: [1mg++[0m ld.bfd 2.44
Host machine cpu family: [1maarch64[0m
Host machine cpu: [1maarch64[0m
meson.build:132: [1;33mWARNING:[0m Module SIMD has no backwards or forwards compatibility and might not exist in future releases.
[1mMessage:[0m Host machine cpu family: aarch64
[1mMessage:[0m Host os: linux
Compiler for C supports arguments -mmmx: [1;31mNO[0m 
Compiler for C supports arguments -msse: [1;31mNO[0m 
Compiler for C supports arguments -msse2: [1;31mNO[0m 
Compiler for C supports arguments -msse4.1: [1;31mNO[0m 
Compiler for C supports arguments -fdiagnostics-show-option: [1;32mYES[0m 
Compiler for C supports arguments -fno-common: [1;32mYES[0m 
Compiler for C supports arguments -Wformat: [1;32mYES[0m 
Compiler for C supports arguments -Wformat-security: [1;32mYES[0m 
Compiler for C supports arguments -Winit-self: [1;32mYES[0m 
Compiler for C supports arguments -Wlogical-op: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-declarations: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-format-attribute: [1;32mYES[0m 
Compiler for C supports arguments -Wpointer-arith: [1;32mYES[0m 
Compiler for C supports arguments -Wreturn-type: [1;32mYES[0m 
Compiler for C supports arguments -Wtype-limits: [1;32mYES[0m 
Compiler for C supports arguments -Wabsolute-value: [1;32mYES[0m 
Compiler for C supports arguments -Wdeclaration-after-statement: [1;32mYES[0m 
Compiler for C supports arguments -Wenum-conversion: [1;32mYES[0m 
Compiler for C supports arguments -Wliteral-conversion: [1;31mNO[0m 
Compiler for C supports arguments -Wno-strict-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Wold-style-definition: [1;32mYES[0m 
Compiler for C supports arguments -Wparentheses-equality: [1;31mNO[0m 
Compiler for C supports arguments -W#pragma-messages: [1;31mNO[0m 
Compiler for C supports arguments -Wsometimes-uninitialized: [1;31mNO[0m 
Compiler for C supports arguments -Wtautological-unsigned-enum-zero-compare: [1;31mNO[0m 
Compiler for C supports arguments -Wunneeded-internal-declaration: [1;31mNO[0m 
Compiler for C supports arguments -Wunused-function: [1;32mYES[0m 
Compiler for C supports arguments -Wunused-value: [1;32mYES[0m 
Compiler for C supports arguments -Werror=implicit-function-declaration: [1;32mYES[0m 
Compiler for C supports arguments -gcodeview: [1;32mYES[0m 
Compiler for C supports link arguments -Wl,--pdb=: [1;31mNO[0m 
Library [1mm[0m found: [1;32mYES[0m
Library [1mdl[0m found: [1;32mYES[0m
Found pkg-config: [1;32mYES[0m [1m(/nix/store/7x6d0hvbv87cxr0y0xxx133z1nsqn7rs-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1matk[0m found: [1;32mYES[0m [36m2.56.2[0m
Run-time dependency [1mbabl-0.1[0m found: [1;32mYES[0m [36m0.1.114[0m
Run-time dependency [1mcairo[0m found: [1;32mYES[0m [36m1.18.4[0m
Run-time dependency [1mfontconfig[0m found: [1;32mYES[0m [36m2.16.2[0m
Run-time dependency [1mfreetype2[0m found: [1;32mYES[0m [36m26.2.20[0m
Run-time dependency [1mgdk-pixbuf-2.0[0m found: [1;32mYES[0m [36m2.42.12[0m
Run-time dependency [1mgegl-0.4[0m found: [1;32mYES[0m [36m0.4.62[0m
Run-time dependency [1mexiv2[0m found: [1;32mYES[0m [36m0.28.5[0m
Run-time dependency [1mgexiv2[0m found: [1;32mYES[0m [36m0.14.5[0m
Run-time dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.84.3[0m
Run-time dependency [1mgio-unix-2.0[0m found: [1;32mYES[0m [36m2.84.3[0m
Run-time dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.84.3[0m
Run-time dependency [1mgobject-introspection-1.0[0m found: [1;32mYES[0m [36m1.84.0[0m
Run-time dependency [1mgobject-2.0[0m found: [1;32mYES[0m [36m2.84.3[0m
Run-time dependency [1mgmodule-no-export-2.0[0m found: [1;32mYES[0m [36m2.84.3[0m
Run-time dependency [1mgtk+-3.0[0m found: [1;32mYES[0m [36m3.24.49[0m
Run-time dependency [1mharfbuzz[0m found: [1;32mYES[0m [36m11.2.1[0m
Run-time dependency [1mjson-glib-1.0[0m found: [1;32mYES[0m [36m1.10.6[0m
Run-time dependency [1mlcms2[0m found: [1;32mYES[0m [36m2.17[0m
Run-time dependency [1mlibmypaint[0m found: [1;32mYES[0m [36m1.6.1[0m
Run-time dependency [1mmypaint-brushes-1.0[0m found: [1;32mYES[0m [36m1.3.1[0m
Run-time dependency [1mpango[0m found: [1;32mYES[0m [36m1.56.3[0m
Run-time dependency [1mpangocairo[0m found: [1;32mYES[0m [36m1.56.3[0m
Run-time dependency [1mpangoft2[0m found: [1;32mYES[0m [36m1.56.3[0m
Run-time dependency [1mlibrsvg-2.0[0m found: [1;32mYES[0m [36m2.60.0[0m
Library [1msocket[0m found: [1;31mNO[0m
Run-time dependency [1mappstream-glib[0m found: [1;32mYES[0m [36m0.8.2[0m
Run-time dependency [1mlibarchive[0m found: [1;32mYES[0m [36m3.8.1[0m
Library [1mbacktrace[0m found: [1;31mNO[0m
Did not find CMake 'cmake'
Found CMake: [1;31mNO[0m
Run-time dependency [1mlibunwind[0m found: [1;31mNO[0m (tried pkgconfig and cmake)
Has header "[1mexecinfo.h[0m" : [1;32mYES[0m 
Library [1mexecinfo[0m found: [1;31mNO[0m
Has header "[1mexecinfo.h[0m" : [1;32mYES[0m [1;34m(cached)[0m
Run-time dependency [1mx11[0m found: [1;32mYES[0m [36m1.8.12[0m
Run-time dependency [1mxmu[0m found: [1;32mYES[0m [36m1.2.1[0m
Run-time dependency [1mxext[0m found: [1;32mYES[0m [36m1.3.6[0m
Run-time dependency [1mxfixes[0m found: [1;32mYES[0m [36m6.0.1[0m
Has header "[1mX11/Xmu/WinUtil.h[0m" with dependencies xext, xmu: [1;32mYES[0m 
Has header "[1mX11/extensions/shape.h[0m" with dependencies xext, xmu: [1;32mYES[0m 
Checking for function "[1mXmuClientWindow[0m" with dependencies xext, xmu: [1;32mYES[0m 
Checking for function "[1mXShapeGetRectangles[0m" with dependencies xext, xmu: [1;32mYES[0m 
Has header "[1mX11/extensions/shape.h[0m" : [1;32mYES[0m 
Has header "[1mX11/Xmu/WinUtil.h[0m" : [1;32mYES[0m 
Run-time dependency [1mlibtiff-4[0m found: [1;32mYES[0m [36m4.7.0[0m
Run-time dependency [1mlibjpeg[0m found: [1;32mYES[0m [36m3.1.1[0m
Run-time dependency [1mzlib[0m found: [1;32mYES[0m [36m1.3.1[0m
Library [1mbz2[0m found: [1;32mYES[0m
Run-time dependency [1mliblzma[0m found: [1;31mNO[0m (tried pkgconfig)

meson.build:798:10: [1;31mERROR:[0m Dependency "liblzma" not found, tried pkgconfig

A full log can be found at [1m/build/gimp-3.0.4/build/meson-logs/meson-log.txt[0m
```

### Additional context

_No response_

### System metadata


 - system: `"aarch64-linux"`
 - host os: `Linux 6.16.1-asahi, NixOS, 25.11 (Xantusia), 25.11.20250822.501e5f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250822-7553d0a
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: [...]
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/davac8gjixm295sdx8aqwbz6h30254g8-lix-2.94.0-dev-pre20250822-7553d0a/share`
 - nixpkgs: `/nix/store/vszp9jwc2a9bhrgihd7xkcpzj9pxcxgb-source`

### Notify maintainers

@jtojnar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436140
