From: "AhuracMusic" <AhuracMusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ananicy-cpp
Date: Mon, 24 Aug 2026 00:18:34 +0000
Message-ID: <555904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555904
X-GitHub-Login: AhuracMusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- In a NixOS config, set `services.ananicy.enable` to `true` and `services.ananicy.package` to `pkgs.ananicy-cpp`
- Rebuild

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342443948

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/mwq46vdps061dl4raxlllmak3kfwisv8-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/ygnzmpz15j185n09r6gmc9hfd1c5dmb6-match-wrappers.patch
patching file src/worker.cpp
Hunk #1 succeeded at 77 (offset 48 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/share/doc/ananicy-cpp -DCMAKE_INSTALL_INFODIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0/lib -DCMAKE_STRIP=/nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/k31nmkbzrzdhr1b96h7235xdyj9fdn1l-ananicy-cpp-1.2.0 -DBPF_BUILD_LIBBPF:BOOL=FALSE -DENABLE_REGEX_SUPPORT:BOOL=TRUE -DENABLE_SYSTEMD:BOOL=TRUE -DUSE_BPF_PROC_IMPL:BOOL=TRUE -DUSE_EXTERNAL_FMTLIB:BOOL=TRUE -DUSE_EXTERNAL_JSON:BOOL=TRUE -DUSE_EXTERNAL_SPDLOG:BOOL=TRUE -DVERSION:STRING=1.2.0
[0mVersion: 1.2.0[0m
-- version for cmake: 1.2.0
-- The CXX compiler identification is Clang 21.1.8
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Checking compiler flags support
-- Performing Test CXX_ACCEPTS_G3
-- Performing Test CXX_ACCEPTS_G3 - Success
-- Performing Test CXX_ACCEPTS_G
-- Performing Test CXX_ACCEPTS_G - Success
-- Performing Test CXX_ACCEPTS_OG
-- Performing Test CXX_ACCEPTS_OG - Success
-- Performing Test CXX_ACCEPTS_MARCH_NATIVE
-- Performing Test CXX_ACCEPTS_MARCH_NATIVE - Success
-- Performing Test CXX_ACCEPTS_THIN_LTO
-- Performing Test CXX_ACCEPTS_THIN_LTO - Failed
-- Performing Test CXX_ACCEPTS_WHPR_VTABLE
-- Performing Test CXX_ACCEPTS_WHPR_VTABLE - Failed
-- Performing Test CXX_ACCEPTS_STRICT_VTABLE
-- Performing Test CXX_ACCEPTS_STRICT_VTABLE - Success
-- [ccache] Disabled.
-- [cppcheck] Disabled.
-- [clang-tidy] Disabled.
-- [iwyu] Disabled.
[33mCMake Warning at cmake/CPM.cmake:80 (message):
  CPM: Your project is using an unstable development version of CPM.cmake.
  Please update to a recent release if possible.  See
  https://github.com/cpm-cmake/CPM.cmake for details.
Call Stack (most recent call first):
  CMakeLists.txt:18 (include)

[0m
-- Linux system detected, adding specific sources files
-- Configuring threads
-- [threads] Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- [threads] Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- [threads] Found Threads: TRUE
-- Configuring nlohmann_json
-- [nlohmann_json] Found nlohmann_json: /nix/store/ymc296bfq75wwf7n44gzz8xng7xrsaci-nlohmann_json-3.12.0/share/cmake/nlohmann_json/nlohmann_jsonConfig.cmake (found suitable version "3.12.0", minimum required is "3.9")
-- [fmtlib] Configuring fmtlib
[0m[fmtlib] Using external fmtlib[0m
-- [pcre2] Configuring pcre2
-- [pcre2] Found PkgConfig: /nix/store/0v0raqk1qw5g2a21km4xa1hwhaq4s976-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- [pcre2] Checking for module 'libpcre2-8'
-- [pcre2]   Found libpcre2-8, version 10.47
-- [spdlog] Configuring spdlog
[0m[spdlog] Using external spdlog[0m
-- Configuring systemd
-- The C compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Found clang version: 21.1.8
-- Found LibBpf: /nix/store/q1fm2834p6cp954r9fdchagi4gwkkmrx-libbpf-1.7.0/lib/libbpf.so
-- Found BpfObject: /nix/store/dlwdvbwf2gf819c1wbahz9c0wq4s2yn1-bpftools-7.1/bin/bpftool
-- BPF system include flags: -idirafter /nix/store/jzcvjw2j8hpfjyxlycjcyjkzs78wqj4z-compiler-rt-libc-21.1.8-dev/include -idirafter /nix/store/mbpay596p0j87b50jbid0ay6bkzwhsq8-pcre2-10.47-dev/include -idirafter /nix/store/npyzhbszilsfm8nfwds5w03hm0g7370y-spdlog-1.17.0-dev/include -idirafter /nix/store/sjlqnf8xh3y1ckrqmimjf2svk5syw3ml-fmt-12.2.0-dev/include -idirafter /nix/store/ymc296bfq75wwf7n44gzz8xng7xrsaci-nlohmann_json-3.12.0/include -idirafter /nix/store/ypwdj29yda936x8s770l6w2h0ggr9mlk-systemd-261.1-dev/include -idirafter /nix/store/dfb5jybg1sakjy1zahpgrxfqmz5rfwmc-zlib-1.3.2-dev/include -idirafter /nix/store/q1fm2834p6cp954r9fdchagi4gwkkmrx-libbpf-1.7.0/include -idirafter /nix/store/d0v13qn5kd2dwipwnpdsrjxb24519ab0-elfutils-0.195-dev/include -idirafter /nix/store/xy32w323i90dlgscl5zbac0dyvgk7lig-clang-wrapper-21.1.8/resource-root/include -idirafter /nix/store/m300ngckdmal8wnl3bjbpwca3a5bn74c-glibc-2.42-67-dev/include
-- BPF target arch: x86
-- Configuring done (2.4s)
-- Generating done (0.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash
[  3%] [1m[34m[clang] Building BPF object: ananicy_cpp[0m
Warning: supplying the --target bpf != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/7sh9061yj9yl20ndc00rqw4d0bd80m1j-gcc-15.3.0' [-Wunused-command-line-argument][0m
[  6%] [1m[34m[skel]  Building BPF skeleton: ananicy_cpp[0m
[ 20%] [32mBuilding C object libananicycpp_bpf/CMakeFiles/ananicy_cpp_bpf_c.dir/src/uprobe_helpers.c.o[0m
[ 20%] [32mBuilding C object libananicycpp_bpf/CMakeFiles/ananicy_cpp_bpf_c.dir/src/trace_helpers.c.o[0m
[ 20%] [32mBuilding C object libananicycpp_bpf/CMakeFiles/ananicy_cpp_bpf_c.dir/src/btf_helpers.c.o[0m
[ 20%] [32mBuilding C object libananicycpp_bpf/CMakeFiles/ananicy_cpp_bpf_c.dir/src/bpf_program_utils.c.o[0m
[ 24%] [1m[32mLinking C static library libananicy_cpp_bpf_c.a[0m
[ 24%] Built target ananicy_cpp_bpf_c
[ 31%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/rules.cpp.o[0m
[ 31%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/main.cpp.o[0m
[ 34%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/utils.cpp.o[0m
[ 37%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/process.cpp.o[0m
[ 41%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/config.cpp.o[0m
[ 44%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/regex_utils.cpp.o[0m
[ 48%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/utility/argument_parsing/argument.cpp.o[0m
[ 51%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/worker.cpp.o[0m
[ 58%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/utility/argument_parsing/argument_parser.cpp.o[0m
[ 58%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/priority.cpp.o[0m
[ 62%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/cpuset.cpp.o[0m
[ 65%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/backtrace.cpp.o[0m
[ 68%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/cgroups.cpp.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/sysfs.cpp.o[0m
[ 75%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/x3d.cpp.o[0m
[ 79%] [32mBuilding CXX object CMakeFiles/ananicy-cpp.dir/src/platform/linux/topology.cpp.o[0m
[1m/build/source/src/platform/linux/backtrace.cpp:12:18: [0m[0;1;31merror: [0m[1mno type named 'int32_t' in namespace 'std'; did you mean simply 'int32_t'?[0m
   12 | [0;34mstatic[0m [0;34mconstexpr[0m std::int32_t BACKTRACE_LENGTH = [0;32m20[0m;[0m
      | [0;1;32m                 ^~~~~~~~~~~~
[0m      | [0;32m                 int32_t
[0m[1m/nix/store/m300ngckdmal8wnl3bjbpwca3a5bn74c-glibc-2.42-67-dev/include/bits/stdint-intn.h:26:19: [0m[0;1;36mnote: [0m'int32_t' declared here[0m
   26 | [0;34mtypedef[0m __int32_t int32_t;[0m
      | [0;1;32m                  ^
[0m1 error generated.
make[2]: *** [CMakeFiles/ananicy-cpp.dir/build.make:219: CMakeFiles/ananicy-cpp.dir/src/platform/linux/backtrace.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[1m/build/source/src/utility/argument_parsing/argument.cpp:24:3: [0m[0;1;31merror: [0m[1mno member named 'memset' in namespace 'std'; did you mean simply 'memset'?[0m
   24 |   std::memset(buffer.get(), [0;32m0[0m, sz);[0m
      | [0;1;32m  ^~~~~~~~~~~
[0m      | [0;32m  memset
[0m[1m/nix/store/m300ngckdmal8wnl3bjbpwca3a5bn74c-glibc-2.42-67-dev/include/bits/string_fortified.h:57:8: [0m[0;1;36mnote: [0m'memset' declared here[0m
   57 | __NTH (memset ([0;34mvoid[0m *__dest, [0;34mint[0m __ch, size_t __len))[0m
      | [0;1;32m       ^
[0m1 error generated.
make[2]: *** [CMakeFiles/ananicy-cpp.dir/build.make:163: CMakeFiles/ananicy-cpp.dir/src/utility/argument_parsing/argument.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:109: CMakeFiles/ananicy-cpp.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Additional context

Two of my systems can reproduce this failure: `ahrc-pc` and `ahrc-laptop`. You can find the configs of these hosts at this repo: https://git.ahur.ac/ahurac/hosts

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-zen1, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ahurac/.config/nix/nix.conf:/nix/store/14dnqfxbq4lim2rdvbgh33s80b83cryn-stylix-kde-config/nix/nix.conf:/home/ahurac/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ahurac/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ahurac/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ahurac/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8blrma7l3qk6qf1jp45cxrnfsh8siyhg-lix-2.94.2/share`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`



### Notify maintainers

@Artturin @JohnRTitor 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/555904
