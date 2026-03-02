From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: cache missing
Date: Mon, 02 Mar 2026 23:29:13 +0000
Message-ID: <496008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496008
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Which time when updating the input, inkscape is compiled from the source code, instead of using the cache


### Steps to reproduce

I don't know how to call this other than directly installing the system with flake or `nixos-rebuild build --flake .#pc`

### Expected behaviour

The package should be pulled from the cache

### Screenshots

_No response_

### Relevant log output (with nom)

```console
xournalpp> [ 41%] Building CXX object src/core/CMakeFiles/xournalpp-core.dir/control/tools/LaserPointerHandler.cpp.o
xournalpp> [ 42%] Building CXX object src/core/CMakeFiles/xournalpp-core.dir/control/tools/PdfElemSelection.cpp.o
xournalpp> [ 42%] Building CXX object src/core/CMakeFiles/xournalpp-core.dir/control/tools/RectangleHandler.cpp.o
xournalpp> [ 42%] Building CXX object src/core/CMakeFiles/xournalpp-core.dir/control/tools/RulerHandler.cpp.o
xournalpp> /build/source/src/core/control/tools/EraseHandler.cpp:27:50: warning: 'LegacyRedrawable' is deprecated [-Wdeprecated-declarations]
xournalpp>    27 |                            LegacyRedrawable* view):
xournalpp>       |                                                  ^
xournalpp> In file included from /build/source/src/core/control/tools/EraseHandler.cpp:12:
xournalpp> /build/source/src/core/gui/LegacyRedrawable.h:31:22: note: declared here
xournalpp>    31 | class [[deprecated]] LegacyRedrawable {
xournalpp>       |                      ^~~~~~~~~~~~~~~~
xournalpp> [ 42%] Building CXX object src/core/CMakeFiles/xournalpp-core.dir/control/tools/Selector.cpp.o
xournalpp> [ 42%] Building CXX object src/core/CMakeFiles/xournalpp-core.dir/control/tools/SnapToGridInputHandler.cpp.o
xournalpp> [ 43%] Building CXX object src/core/CMakeFiles/xournalpp-core.dir/control/tools/SplineHandler.cpp.o
inkscape> [64/1167] Building CXX object src/3rdparty/adaptagrams/libavoid/CMakeFiles/avoid_LIB.dir/hyperedge.cpp.o
inkscape> [65/1167] Building CXX object src/3rdparty/adaptagrams/libavoid/CMakeFiles/avoid_LIB.dir/geomtypes.cpp.o
inkscape> [66/1167] Building CXX object src/3rdparty/adaptagrams/libavoid/CMakeFiles/avoid_LIB.dir/hyperedgeimprover.cpp.o
inkscape> [67/1167] Building CXX object src/3rdparty/adaptagrams/libavoid/CMakeFiles/avoid_LIB.dir/timer.cpp.o
inkscape> [68/1167] Building CXX object src/3rdparty/adaptagrams/libavoid/CMakeFiles/avoid_LIB.dir/obstacle.cpp.o
inkscape> [69/1167] Building CXX object src/3rdparty/adaptagrams/libavoid/CMakeFiles/avoid_LIB.dir/shape.cpp.o
neovim> making symlink relative: /nix/store/l03qvmwxn9v3rc3cv20p26m6l97j61if-neovim-0.11.6/bin/vi

```

### Additional context


My flake: https://github.com/ReStranger/nixos-config

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 26.05 (Yarara), 26 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/restranger/.config/nix/nix.conf:/nix/store/jxyl5nsadw06c4z4j7hi1lylpqnbhilh-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/restranger/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/restranger/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/restranger/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qjr1fm8hzppvjmmhk4slxxpa9iv3djfd-lix-2.94.0/share`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496008
