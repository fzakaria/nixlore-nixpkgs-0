From: "Piturnah" <Piturnah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scid
Date: Sun, 06 Sep 2026 19:26:05 +0000
Message-ID: <560651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560651
X-GitHub-Login: Piturnah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

scid package fails to build with `nix-shell -p`



### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Sourcing tcl-requires-check-hook.sh
Using tclRequiresCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/20jjbbmvb403kvpnyvabr4hy6qc52wbb-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation scid-5.0.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file>
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/rzl7zd3zx56vl7m55x1l49sr4xx2bb7y-bash-5.3p9/>
configure flags: --prefix=/nix/store/qpbvhhwa0kgw5i4vbb0x3mcapm5wh029-scid-5.0.2 BINDIR=\$\(out\)/bin SHAREDIR=\$\(out\>
configure: Makefile configuration program for Scid
Invalid argument: --enable-stubs
Valid options are:
  BINDIR       The location for scid executables for "make install".
  COMPILE      Your C++ compiler. Default: "g++".
  DEBUG        Debugging flags. Defaut: "-DNDEBUG"
  LANGUAGES    Multi-language support. Use LANGUAGES="" for English only.
  LINK         Your C++ linker. Default: "g++".
  OPTIMIZE     C++ optimizations. Default: "-O3 -fno-rtti -fno-exceptions".
  PROFILE      Used for profiling the source code. Default: none.
  SCIDFLAGS    Scid customization flags. Default: none.
  SHAREDIR     Location of Scid data (ECO, spelling) files for "make install".
  TCL_INCLUDE  Compiler directives for including Tcl.
  TCL_LIBRARY  Compiler directives for linking Tcl.
  TCL_VERSION  Your Tcl/Tk version. Example: TCL_VERSION="8.3".
  THREADS      Flags for c++11 threads. Default: "-pthread".
  WARNINGS     C++ compiler warnings. Default: "-Wall".
  MAKEFILE     Makefile configuration file. Default: "Makefile.conf".

  This configure program should find the proper values for the options
  starting with TCL_ and TK_ automatically, so you should only use those
  options if it fails to find your Tcl/Tk installation.

Example usage:
  ./configure LANGUAGES="tcl/francais.tcl" BINDIR="/usr/local/bin"
```

### Additional context

_No response_

### System metadata

 ```
 - - system: `"x86_64-linux"`
 - host os: `Linux 6.18.47, NixOS, 26.05 (Yarara), 26.05.8538.d57af924f160`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(pit): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/50nplkvczzi7ib47azf3xzjkf5j3sqin-nixos-26.05/nixos`
 ```

### Notify maintainers

@agbrooks 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/560651
