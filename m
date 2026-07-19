From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openscad-unstable
Date: Sun, 19 Jul 2026 00:51:58 +0000
Message-ID: <543373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543373
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs
nix build .#openscad-unstable -L

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/338418015

### Relevant log output

```console
ld.lld: error: OpenSCADUnitTests.lto.libopenscadinternal.a(openscad.cc.o at 31755504).o:(.debug_gdb_scripts): string is not null terminated
ld.lld: error: OpenSCADUnitTests.lto.libopenscadinternal.a(manifold-applyops.cc.o at 8714672).o:(.debug_gdb_scripts): string is not null terminated
ld.lld: error: OpenSCADUnitTests.lto.libopenscadinternal.a(roof_ss.cc.o at 57499456).o:(.debug_gdb_scripts): string is not null terminated
clang++: error: linker command failed with exit code 1 (use -v to see invocation)

ld.lld: error: openscad.lto.libopenscadinternal.a(openscad.cc.o at 31755504).o:(.debug_gdb_scripts): string is not null terminated
ld.lld: error: openscad.lto.libopenscadinternal.a(manifold-applyops.cc.o at 8714672).o:(.debug_gdb_scripts): string is not null terminated
ld.lld: error: openscad.lto.libopenscadinternal.a(roof_ss.cc.o at 57499456).o:(.debug_gdb_scripts): string is not null terminated
clang++: error: linker command failed with exit code 1 (use -v to see invocation)

ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260715.753cc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/curious/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/curious/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/curious/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/curious/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zmg5ayp5qpin0v4y6hfg684kvixldq0x-lix-2.95.2/share`
 - nixpkgs: `/nix/store/7hlsbdxjq2mgczhlipabzn52sarzx0yd-source`

### Notify maintainers


 @hzeller @pca006132 @7c6f434c 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/543373
