From: "Orisphera" <Orisphera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wf-config
Date: Thu, 04 Jun 2026 07:37:29 +0000
Message-ID: <527875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527875
X-GitHub-Login: Orisphera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

- Add `programs.wayfire.enable = true` to the system configuration module
- Rebuild

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/330199224

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/w5aafjhl43jbi4a78ng870g606kl9rb7-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0 --libdir=/nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/lib --libexecdir=/nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/libexec --bindir=/nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/bin --sbindir=/nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/sbin --includedir=/nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/include --mandir=/nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/share/man --infodir=/nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/share/info --localedir=/nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dtests=enabled
[1mThe Meson build system[0m
Version: 1.10.2
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mwf-config[0m
Project version: [1m0.10.0[0m
C++ compiler for the host machine: [1mg++[0m (gcc 15.2.0 "g++ (GCC) 15.2.0")
C++ linker for the host machine: [1mg++[0m ld.bfd 2.46
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Found pkg-config: [1;32mYES[0m [1m(/nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mglm[0m found: [1;32mYES[0m [36m1.0.2[0m
Run-time dependency [1mlibevdev[0m found: [1;32mYES[0m [36m1.13.6[0m
Run-time dependency [1mlibxml-2.0[0m found: [1;32mYES[0m [36m2.15.2[0m
Found pkg-config: [1;32mYES[0m [1m(/nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mdoctest[0m found: [1;32mYES[0m [36m2.5.0[0m
Build targets in project: [1m12[0m

wf-config [36m0.10.0[0m

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/bin
    buildtype    : plain
    includedir   : /nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/include
    infodir      : /nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/share/info
    libdir       : /nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/lib
    libexecdir   : /nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/libexec
    localedir    : /nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/share/locale
    mandir       : /nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/share/man
    prefix       : /nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0
    sbindir      : /nix/store/pz7177912zkyk8zgvcc84j1gsnnvris9-wf-config-0.10.0/sbin
    tests        : enabled
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/7a235m7crqbb4h49sak20fqxpw3n7hr0-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j2
[1/33] Compiling C++ object libwf-config.so.0.10.0.p/src_option.cpp.o
[2/33] Compiling C++ object libwf-config.so.0.10.0.p/src_section.cpp.o
[3/33] Compiling C++ object libwf-config.so.0.10.0.p/src_types.cpp.o
[4/33] Compiling C++ object libwf-config.so.0.10.0.p/src_log.cpp.o
[5/33] Compiling C++ object libwf-config.so.0.10.0.p/src_config-manager.cpp.o
[6/33] Compiling C++ object libwf-config.so.0.10.0.p/src_xml.cpp.o
[7/33] Compiling C++ object libwf-config.so.0.10.0.p/src_file.cpp.o
[8/33] Compiling C++ object libwf-config.so.0.10.0.p/src_duration.cpp.o
[9/33] Compiling C++ object libwf-config.so.0.10.0.p/src_compound-option.cpp.o
[10/33] Linking target libwf-config.so.0.10.0
[11/33] Generating symbol file libwf-config.so.0.10.0.p/libwf-config.so.0.10.0.symbols
[12/33] Compiling C++ object test/option_base_test.p/option_base_test.cpp.o
[13/33] Compiling C++ object test/types_test.p/types_test.cpp.o
[14/33] Compiling C++ object test/option_wrapper_test.p/option_wrapper_test.cpp.o
[15/33] Compiling C++ object test/option_test.p/option_test.cpp.o
[16/33] Compiling C++ object test/section_test.p/section_test.cpp.o
[17/33] Compiling C++ object test/xml_test.p/xml_test.cpp.o
[18/33] Compiling C++ object test/config_manager_test.p/config_manager_test.cpp.o
[19/33] Compiling C++ object test/log_test.p/log_test.cpp.o
[20/33] Compiling C++ object test/file_test.p/file_test.cpp.o
[21/33] Compiling C++ object test/duration_test.p/duration_test.cpp.o
[22/33] Linking target test/types_test
FAILED: [code=1] test/types_test 
g++  -o test/types_test test/types_test.p/types_test.cpp.o -Wl,--as-needed -Wl,--no-undefined '-Wl,-rpath,$ORIGIN/..' -Wl,--start-group libwf-config.so.0.10.0 -L/nix/store/vxn6qnq86ybm4k2p096sig86p95ynnh5-doctest-2.5.0/lib -ldoctest -Wl,--end-group
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: cannot find -ldoctest: No such file or directory
collect2: error: ld returned 1 exit status
[23/33] Compiling C++ object test/number_locale_test.p/number_locale_test.cpp.o
ninja: build stopped: subcommand failed.
```

### Additional context

I'm not sure if I did the Hydra part right: there are more recent jobs in the search results, but they're for 25.11

The system metatdata says `nix-env`. I don't know what that means, but I currently don't use nix-env. I haven't updated channels because I use a Flakes-based system since I had to install a module that's packaged as a Flake (maybe I could've installed in non-Flake)

I'm trying to install it to get more data about another issue, where the environment variables aren't set

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"bizhawk, emacs, musnix, nixos-25.11, unstable"`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`


### Notify maintainers

@teatwig @wucke13 @wineee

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527875
