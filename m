From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: freecad
Date: Wed, 25 Feb 2026 12:52:48 +0000
Message-ID: <494015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494015
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build .#freecad

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/y0lfyp4846aih75xjvl3gbciik83gffq-freecad-1.0.2.drv' failed with exit code 1;
       last 25 log lines:
       > -- Found OCC: /nix/store/l7mpjk5r37g8xdzrc06nichyar22nlhk-opencascade-occt-7.9.3/include/opencascade (found version "7.9.3")
       > -- -- Found OCE/OpenCASCADE version: 7.9.3
       > -- -- OCE/OpenCASCADE include directory: /nix/store/l7mpjk5r37g8xdzrc06nichyar22nlhk-opencascade-occt-7.9.3/include/opencascade
       > -- -- OCE/OpenCASCADE shared libraries directory: /nix/store/l7mpjk5r37g8xdzrc06nichyar22nlhk-opencascade-occt-7.9.3/lib
       > -- Found OpenGL: /nix/store/wwckb31fcbwj479g7qwcb3b7cv6416pf-libglvnd-1.7.0/lib/libOpenGL.so
       > -- Found OpenGLU: /nix/store/bw260qpb95b4md3nffd0cmrinxqdwfwh-glu-9.0.3/lib/libGLU.so
       > CMake Error at /nix/store/0l48q7fbvh5y0p1mrbw4bryzqv159l4y-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:141 (find_package):
       >   Could not find a package configuration file provided by "boost_system"
       >   (requested version 1.89.0) with any of the following names:
       >
       >     boost_systemConfig.cmake
       >     boost_system-config.cmake
       >
       >   Add the installation prefix of "boost_system" to CMAKE_PREFIX_PATH or set
       >   "boost_system_DIR" to a directory containing one of the above files.  If
       >   "boost_system" provides a separate development package or SDK, be sure it
       >   has been installed.
       > Call Stack (most recent call first):
       >   /nix/store/0l48q7fbvh5y0p1mrbw4bryzqv159l4y-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake:262 (boost_find_component)
       >   /nix/store/1m0z4ixir10fg7ba7g131js04bxgv265-cmake-4.1.2/share/cmake-4.1/Modules/FindBoost.cmake:609 (find_package)
       >   cMake/FreeCAD_Helpers/SetupBoost.cmake:7 (find_package)
       >   CMakeLists.txt:72 (SetupBoost)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/y0lfyp4846aih75xjvl3gbciik83gffq-freecad-1.0.2.drv'.
```

### Additional context

_No response_

### System metadata

-

### Notify maintainers

@srounce @LordGrimmauld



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
GitHub: https://github.com/NixOS/nixpkgs/issues/494015
