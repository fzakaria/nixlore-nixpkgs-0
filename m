From: "nyx-lyb3ra" <nyx-lyb3ra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rpcs3
Date: Mon, 08 Jun 2026 23:22:22 +0000
Message-ID: <529700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529700
X-GitHub-Login: nyx-lyb3ra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

just build the `rpcs3` package

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/jdhirf2r1y57c9h8jhshzklw951sq4af-rpcs3-0.0.40-unstable-2026-04-25.drv' failed with exit code 2;
       last 25 log lines:
       > [ 97%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/__/Input/sdl_camera_handler.cpp.o
       > [ 97%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/__/Input/sdl_camera_video_sink.cpp.o
       > [ 97%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/__/Input/sdl_instance.cpp.o
       > [ 97%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/__/Input/sdl_pad_handler.cpp.o
       > [ 97%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/__/Input/skateboard_pad_handler.cpp.o
       > [ 97%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/__/Input/xinput_pad_handler.cpp.o
       > [ 97%] Building CXX object rpcs3/rpcs3qt/CMakeFiles/rpcs3_ui.dir/rpcs3_ui_autogen/G744SNA36W/qrc_resources.cpp.o
       > [ 98%] Linking CXX static library librpcs3_ui.a
       > [ 98%] Built target rpcs3_ui
       > [ 98%] Built target rpcs3_lib_autogen_timestamp_deps
       > [ 98%] Automatic MOC and UIC for target rpcs3_lib
       > [ 98%] Built target rpcs3_lib_autogen
       > [ 98%] Building CXX object rpcs3/CMakeFiles/rpcs3_lib.dir/rpcs3_lib_autogen/mocs_compilation.cpp.o
       > [ 99%] Linking CXX static library librpcs3_lib.a
       > [ 99%] Built target rpcs3_lib
       > [100%] Building CXX object rpcs3/CMakeFiles/rpcs3.dir/main.cpp.o
       > [100%] Linking CXX executable ../bin/rpcs3
       > /nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: /build/ccjYUeqE.ltrans105.ltrans.o: in function `GLGSRender::update_swap_interval()':
       > <artificial>:(.text+0xd45a): undefined reference to `__glewXSwapIntervalEXT'
       > /nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: <artificial>:(.text+0xd4df): undefined reference to `__glewXSwapIntervalEXT'
       > /nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: <artificial>:(.text+0xd4e9): undefined reference to `__glewXGetCurrentDisplay'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [rpcs3/CMakeFiles/rpcs3.dir/build.make:244: bin/rpcs3] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1166: rpcs3/CMakeFiles/rpcs3.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run:
        nix log /nix/store/jdhirf2r1y57c9h8jhshzklw951sq4af-rpcs3-0.0.40-unstable-2026-04-25.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nyx/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nyx/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/nyx/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nyx/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nyx/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@ilian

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529700
