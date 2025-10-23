From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vkquake
Date: Thu, 23 Oct 2025 22:35:55 +0000
Message-ID: <455050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455050
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Attempt to build a system flake containing vkquake

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310772858

### Relevant log output

```console
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/jmwr3s7lhyj8smkdf5kb23zm08fcqnvj-vkquake-1.32.3.1.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vyawxx65pi5a9fy5qhzrij5w0mc9sd8a-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/8ig4srk5rigf9kbpwb1qgz5amb8vcvfw-vkquake-1.32.3.1 --libdir=/nix/store/8ig4srk5rigf9kbpwb1qgz5amb8vcvfw-vkquake-1.32.3.1/lib --libexecdir=/nix/store/8ig4srk5rigf9kbpwb1qgz5amb8vcvfw-vkquake-1.32.3.1/libexe>
The Meson build system
Version: 1.9.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: vkquake
Project version: undefined
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Header "sched.h" has symbol "CPU_ZERO" : YES 
Message: Info: Task affinity support enabled.
Program glslangValidator found: YES (/nix/store/g4fp73103mkj9v6y950cndz6fmf1zgcs-glslang-16.0.0-bin/bin/glslangValidator)
Program spirv-opt found: YES (/nix/store/g4fp73103mkj9v6y950cndz6fmf1zgcs-glslang-16.0.0-bin/bin/spirv-opt)
Program spirv-remap found: NO

meson.build:51:14: ERROR: Program 'spirv-remap' not found or not executable

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/agvantibo/.config/nix/nix.conf:/home/agvantibo/.config/kdedefaults/nix/nix.conf:/nix/store/xkx19jibf87080zzjq5jh2298h50w7sj-plasma-workspace-6.4.5/etc/xdg/nix/nix.conf:/nix/store/g250vlv87qz4mapmappkm63qh0ygjwal-kglobalacceld-6.4.5/etc/xdg/nix/nix.conf:/nix/store/16nwcff119m2mrbgg80mnr44bs89jbkk-baloo-6.18.0/etc/xdg/nix/nix.conf:/home/agvantibo/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/agvantibo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/agvantibo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/agvantibo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/23a2fc0ha64j2ygaq8b9gaqc5sb0whf7-lix-2.93.3/share`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`

### Notify maintainers

@poperigby @ylh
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
GitHub: https://github.com/NixOS/nixpkgs/issues/455050
