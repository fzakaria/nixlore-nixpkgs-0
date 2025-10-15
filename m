From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lite-xl
Date: Wed, 15 Oct 2025 15:17:53 +0000
Message-ID: <452284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452284
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix build nixpkgs#lite-xl`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309917942

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/k8zwjac6z4n86vwdji53a6pm1c8dhi0f-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/fp9n6xxcc1nbz8z5qdr1ss63l6i3p7z8-lite-xl-2.1.8 --libdir=/nix/store/fp9>
The Meson build system
Version: 1.9.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: lite-xl
Project version: 2.1.8
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program git found: NO
Message:
Configuring start.lua using configuration
...skipping...
Project version: 2.1.8
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program git found: NO
Message:
Configuring start.lua using configuration
Library m found: YES
Library dl found: YES
Found pkg-config: YES (/nix/store/k9s1w95rqfr14lb5xms1lwzrq1yiinzz-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency lua5.4 found: YES 5.4.7
Run-time dependency libpcre2-8 found: YES 10.46
Run-time dependency freetype2 found: YES 26.2.20
Found CMake: /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/bin/cmake (4.1.1)
Run-time dependency sdl3 found: NO 

src/meson.build:62:10: ERROR: Dependency lookup for sdl3 with method 'pkgconfig' failed: Could not generate libs for >
Package alsa was not found in the pkg-config search path.
Perhaps you should add the directory containing `alsa.pc'
to the PKG_CONFIG_PATH environment variable
Package 'alsa', required by 'sdl3', not found
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.11 (Xantusia), 25.11.20251010.0b4defa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32pre20250919_07b96c1d`
 - nixpkgs: `/nix/store/nbbcr40rk108j1pckbn3g09php4j1r32-source`

### Notify maintainers

@luftmensch-luftmensch 
@sefidel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452284
