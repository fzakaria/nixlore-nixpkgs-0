From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: taisei
Date: Tue, 06 Jan 2026 22:29:24 +0000
Message-ID: <477573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477573
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Use one of the following lines of code.
```bash
nix-build "https://github.com/NixOS/nixpkgs/archive/c3a183119ddee3bfea43923260e44fbbc46c89b1.tar.gz" -A taisei
nix-build "https://github.com/NixOS/nixpkgs/archive/refs/heads/master.tar.gz" -A taisei
nix-shell -p taisei
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318288224/nixlog/1

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/87mdws1rxvc99a8407cff686z36vk5mh-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in .
./switch/crossfile.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash"
./scripts/win-gen-nsis.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/version.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/version-template.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/upkeep.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/upkeep/update-glsl-sources.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/upkeep/fixup-source-files.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/upkeep/check-rng-usage.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/unfuck-path.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/smoke-test-standalone-linux-exe.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/sign-release.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/setup-devel-build-dir.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash"
./scripts/res-index-install.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/post-install-remove.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/pack.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/optimize-img.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash"
./scripts/optimize-all-img.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash"
./scripts/on-meson-dist.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/mkbasis.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/macos_setup_universal.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash"
./scripts/macos_configure_env.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash"
./scripts/macos_build_universal.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash"
./scripts/macos-install-dylibs.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/macos-gen-dmg.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/index-resources.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/glob-search.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/gen-dist.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/gen-blur-shader.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/gen-atlases.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/gen-atlas.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/format-array.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/eolconv.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/configure-file.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/check-submodules.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./scripts/automaterials.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./misc/ci/bin/zig-wrapper: interpreter directive changed from "#!/bin/bash" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash"
./external/basis_universal/contrib/single_file_transcoder/create_transcoder.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/sh"
./external/basis_universal/contrib/single_file_transcoder/combine.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/sh -e"
./external/basis_universal/contrib/single_file_transcoder/combine.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3"
./external/basis_universal/format.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/j8645yndikbrvn292zgvyv64xrrmwdcb-bash-5.3p3/bin/bash"
mesonConfigurePhase flags: --prefix=/nix/store/3dl5kxrrsg0d92wzzvgnin94xh038syx-taisei-1.4.4 --libdir=/nix/store/3dl5kxrrsg0d92wzzvgnin94xh038syx-taisei-1.4.4/lib --libexecdir=/nix/store/3dl5kxrrsg0d92wzzvgnin94xh038syx-taisei-1.4.4/libexec --bindir=/nix/store/3dl5kxrrsg0d92wzzvgnin94xh038syx-taisei-1.4.4/bin --sbindir=/nix/store/3dl5kxrrsg0d92wzzvgnin94xh038syx-taisei-1.4.4/sbin --includedir=/nix/store/3dl5kxrrsg0d92wzzvgnin94xh038syx-taisei-1.4.4/include --mandir=/nix/store/3dl5kxrrsg0d92wzzvgnin94xh038syx-taisei-1.4.4/share/man --infodir=/nix/store/3dl5kxrrsg0d92wzzvgnin94xh038syx-taisei-1.4.4/share/info --localedir=/nix/store/3dl5kxrrsg0d92wzzvgnin94xh038syx-taisei-1.4.4/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Db_lto=false -Dinstall_macos_bundle=disabled -Dinstall_relocatable=disabled -Dshader_transpiler=disabled -Dshader_transpiler_dxbc=disabled -Dgamemode=enabled -Dpackage_data=disabled -Dvfs_zip=disabled
The Meson build system
Version: 1.9.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: taisei
Project version: 1.4.4
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program python3 found: YES (/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/bin/python3.13)
Program configure-file.py found: YES (/build/source/scripts/configure-file.py)
Program eolconv.py found: YES (/build/source/scripts/eolconv.py)
Program gen-dist.py found: YES (/build/source/scripts/gen-dist.py)
Program macos-gen-dmg.py found: YES (/build/source/scripts/macos-gen-dmg.py)
Program gen-atlas.py found: YES (/build/source/scripts/gen-atlas.py)
Program gen-atlases.py found: YES (/build/source/scripts/gen-atlases.py)
Program upkeep.py found: YES (/build/source/scripts/upkeep.py)
Program pack.py found: YES (/build/source/scripts/pack.py)
Program glob-search.py found: YES (/build/source/scripts/glob-search.py)
Program check-submodules.py found: YES (/build/source/scripts/check-submodules.py)
Program unfuck-path.py found: YES (/build/source/scripts/unfuck-path.py)
Program format-array.py found: YES (/build/source/scripts/format-array.py)
Program on-meson-dist.py found: YES (/build/source/scripts/on-meson-dist.py)
Program index-resources.py found: YES (/build/source/scripts/index-resources.py)
Program res-index-install.py found: YES (/build/source/scripts/res-index-install.py)
Program macos-install-dylibs.py found: YES (/build/source/scripts/macos-install-dylibs.py)
Program post-install-remove.py found: YES (/build/source/scripts/post-install-remove.py)
Compiler for C supports arguments -Wall: YES 
Compiler for C supports arguments -Werror=assume: NO 
Compiler for C supports arguments -Werror=implicit-function-declaration: YES 
Compiler for C supports arguments -Werror=incompatible-pointer-types: YES 
Compiler for C supports arguments -Werror=return-type: YES 
Compiler for C supports arguments -Wabsolute-value: YES 
Compiler for C supports arguments -Wcast-align: YES 
Compiler for C supports arguments -Wcast-align=strict: YES 
Compiler for C supports arguments -Wcast-function-type: YES 
Compiler for C supports arguments -Wclobbered: YES 
Compiler for C supports arguments -Wduplicated-branches: YES 
Compiler for C supports arguments -Wduplicated-cond: YES 
Compiler for C supports arguments -Wfor-loop-analysis: NO 
Compiler for C supports arguments -Wformat-security: YES 
Compiler for C supports arguments -Wgcc-compat: NO 
Compiler for C supports arguments -Wignored-qualifiers: YES 
Compiler for C supports arguments -Winit-self: YES 
Compiler for C supports arguments -Wlogical-op: YES 
Compiler for C supports arguments -Wmissing-prototypes: YES 
Compiler for C supports arguments -Wno-declaration-after-statement: YES 
Compiler for C supports arguments -Wno-gnu-alignof-expression: NO 
Compiler for C supports arguments -Wno-gnu-folding-constant: NO 
Compiler for C supports arguments -Wno-ignored-optimization-argument: NO 
Compiler for C supports arguments -Wno-implicit-fallthrough: YES 
Compiler for C supports arguments -Wno-long-long: YES 
Compiler for C supports arguments -Wno-missing-braces: YES 
Compiler for C supports arguments -Wno-shadow: YES 
Compiler for C supports arguments -Wno-typedef-redefinition: NO 
Compiler for C supports arguments -Wnull-dereference: YES 
Compiler for C supports arguments -Wparentheses: YES 
Compiler for C supports arguments -Wsometimes-uninitialized: NO 
Compiler for C supports arguments -Wstrict-overflow=0: YES 
Compiler for C supports arguments -Wstrict-prototypes: YES 
Compiler for C supports arguments -Wtype-limits: YES 
Compiler for C supports arguments -Wunneeded-internal-declaration: NO 
Compiler for C supports arguments -Wunreachable-code: YES 
Compiler for C supports arguments -Wunreachable-code-loop-increment: NO 
Compiler for C supports arguments -fexcess-precision=standard: YES 
Compiler for C supports arguments -fmerge-all-constants: YES 
Compiler for C supports arguments -fno-math-errno: YES 
Compiler for C supports arguments -fno-signaling-nans: YES 
Compiler for C supports arguments -fno-trapping-math: YES 
Compiler for C supports arguments -Wconversion -Wno-enum-conversion -Wno-float-conversion -Wfloat-overflow-conversion -Wno-implicit-int-conversion -Wno-implicit-int-float-conversion -Wno-implicit-float-conversion -Wno-shorten-64-to-32 -Wno-sign-conversion -Wno-string-conversion: NO 
Compiler for C supports arguments -msse -mfpmath=sse: YES 
Found pkg-config: YES (/nix/store/ax8fg6rkz3aizf3lpqigqn55rc6bjkqs-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency freetype2 found: YES 26.2.20
Run-time dependency libpng found: YES 1.6.52
Run-time dependency sdl3 found: YES 3.2.28
Run-time dependency libwebpdecoder found: YES 1.6.0
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libzstd found: YES 1.5.7
Dependency libzip skipped: feature vfs_zip disabled
Run-time dependency cglm found: YES 0.9.6
Run-time dependency libcrypto found: YES 3.6.0
Run-time dependency gamemode found: YES 1.8.2
Library m found: YES

Executing subproject basis_universal 

basis_universal| Project name: basisu
basis_universal| Project version: 1.16.4
basis_universal| C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
basis_universal| C linker for the host machine: gcc ld.bfd 2.44
basis_universal| C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
basis_universal| C++ linker for the host machine: g++ ld.bfd 2.44
basis_universal| Library m found: YES
basis_universal| Library m found: YES
basis_universal| Build-time dependency threads found: YES
basis_universal| Library OpenCL found: NO
basis_universal| Dependency libzstd found: YES 1.5.7 (cached)
basis_universal| Compiler for C++ supports arguments -Wall: YES
basis_universal| Compiler for C++ supports arguments -Wno-array-bounds: YES
basis_universal| Compiler for C++ supports arguments -Wno-class-memaccess: YES
basis_universal| Compiler for C++ supports arguments -Wno-misleading-indentation: YES
basis_universal| Compiler for C++ supports arguments -Wno-sign-compare: YES
basis_universal| Compiler for C++ supports arguments -Wno-unused-but-set-variable: YES
basis_universal| Compiler for C++ supports arguments -Wno-unused-function: YES
basis_universal| Compiler for C++ supports arguments -Wno-unused-private-field: NO
basis_universal| Compiler for C++ supports arguments -Wno-unused-value: YES
basis_universal| Compiler for C++ supports arguments -Wno-unused-variable: YES
basis_universal| Compiler for C++ supports arguments -fno-exceptions: YES
basis_universal| Compiler for C++ supports arguments -fno-rtti: YES
basis_universal| Compiler for C++ supports arguments -fno-strict-aliasing: YES
basis_universal| Compiler for C++ supports arguments -mno-avx: YES
basis_universal| Compiler for C++ supports arguments -mno-avx2: YES
basis_universal| Compiler for C++ supports arguments -mno-avx512f: YES
basis_universal| Compiler for C++ supports arguments -mno-sse4.2: YES
basis_universal| Compiler for C++ supports arguments -msse4.1: YES
Traceback (most recent call last):
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/mesonmain.py", line 193, in run
    return options.run_func(options)
           ~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/msetup.py", line 395, in run
    app.generate()
    ~~~~~~~~~~~~^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/msetup.py", line 194, in generate
    return self._generate(env, capture, vslite_ctx)
           ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/msetup.py", line 253, in _generate
    intr.run()
    ~~~~~~~~^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/interpreter.py", line 3059, in run
    super().run()
    ~~~~~~~~~~~^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 178, in run
    self.evaluate_codeblock(self.ast, start=1)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 203, in evaluate_codeblock
    raise e
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 195, in evaluate_codeblock
    self.evaluate_statement(cur)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 213, in evaluate_statement
    self.assignment(cur)
    ~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 650, in assignment
    value = self.evaluate_statement(node.value)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 215, in evaluate_statement
    return self.method_call(cur)
           ~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 550, in method_call
    obj = self.evaluate_statement(invocable)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 209, in evaluate_statement
    return self.function_call(cur)
           ~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 536, in function_call
    res = func(node, func_args, kwargs)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/decorators.py", line 237, in wrapper
    return f(*nargs, **wrapped_kwargs)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/decorators.py", line 556, in wrapper
    return f(*wrapped_args, **wrapped_kwargs)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/interpreter.py", line 866, in func_subproject
    return self.do_subproject(args[0], kw)
           ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/interpreter.py", line 968, in do_subproject
    raise e
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/interpreter.py", line 956, in do_subproject
    return methods_map[method](subp_name, subdir, default_options, kwargs)
           ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/interpreter.py", line 1006, in _do_subproject_meson
    subi.run()
    ~~~~~~~~^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/interpreter.py", line 3059, in run
    super().run()
    ~~~~~~~~~~~^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 178, in run
    self.evaluate_codeblock(self.ast, start=1)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 203, in evaluate_codeblock
    raise e
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 195, in evaluate_codeblock
    self.evaluate_statement(cur)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 227, in evaluate_statement
    return self.evaluate_if(cur)
           ~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 302, in evaluate_if
    result = self.evaluate_statement(i.condition)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 215, in evaluate_statement
    return self.method_call(cur)
           ~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/interpreterbase.py", line 565, in method_call
    res = obj.method_call(method_name, args, kwargs)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/baseobjects.py", line 127, in method_call
    return method(self, args, kwargs)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/decorators.py", line 237, in wrapper
    return f(*nargs, **wrapped_kwargs)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreterbase/decorators.py", line 556, in wrapper
    return f(*wrapped_args, **wrapped_kwargs)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/compiler.py", line 522, in compiles_method
    result, cached = self.compiler.compiles(code, self.environment,
                     ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
                                            extra_args=extra_args,
                                            ^^^^^^^^^^^^^^^^^^^^^^
                                            dependencies=deps)
                                            ^^^^^^^^^^^^^^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/compilers.py", line 1347, in compiles
    with self._build_wrapper(code, env, extra_args, dependencies, mode, disable_cache=disable_cache) as p:
         ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cdaifv92znxy5ai4sawricjl0p5b9sgf-python3-3.13.11/lib/python3.13/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/compilers.py", line 1328, in _build_wrapper
    args = self.build_wrapper_args(env, extra_args, dependencies, mode)
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/mixins/clike.py", line 405, in build_wrapper_args
    extra_args = mesonlib.listify([e(mode) if callable(e) else e for e in extra_args])
                                   ~^^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/interpreter/compiler.py", line 239, in _determine_args
    args += self.compiler.get_option_compile_args(None, self.interpreter.environment, self.subproject)
            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6gaq12vx6n1knsr57iwfnxf4a01zb001-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/cpp.py", line 501, in get_option_compile_args
    assert isinstance(rtti, bool)
           ~~~~~~~~~~^^^^^^^^^^^^
AssertionError

subprojects/basis_universal/meson.build:91:6: ERROR: Unhandled python exception

    This is a Meson bug and should be reported!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.20260103.30a3c51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/theobori/.config/nix/nix.conf:/nix/store/ps5z7q1n6anpc2bhm6darw61qamxdda3-plasma-workspace-6.5.4/etc/xdg/nix/nix.conf:/nix/store/4fy67smfl8wrzj9rck9kyh2pjz3v2xx7-kglobalacceld-6.5.4/etc/xdg/nix/nix.conf:/nix/store/np8l8351y8nlsf3ifxv5cx1yw5dsyf5n-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/theobori/.config/kdedefaults/nix/nix.conf:/nix/store/ps5z7q1n6anpc2bhm6darw61qamxdda3-plasma-workspace-6.5.4/etc/xdg/nix/nix.conf:/nix/store/4fy67smfl8wrzj9rck9kyh2pjz3v2xx7-kglobalacceld-6.5.4/etc/xdg/nix/nix.conf:/nix/store/np8l8351y8nlsf3ifxv5cx1yw5dsyf5n-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/theobori/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/theobori/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/theobori/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/theobori/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/theobori/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zp4ccr3fvndjx0dznjg7yf49xh68bdzw-lix-2.93.3/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@lambda-11235 @Gliczy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477573
