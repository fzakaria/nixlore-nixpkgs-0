From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pamixer
Date: Mon, 06 Oct 2025 09:49:06 +0000
Message-ID: <449068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449068
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- build *avizo* (has pamixer as dependency)

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/309053994

### Relevant log output

```console
last 25 log lines:
       > Version: 1.9.0
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: native build
       > Project name: pamixer
       > Project version: 1.6
       > C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
       > C++ linker for the host machine: g++ ld.bfd 2.44
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Configuring config.hh using configuration
       > Found pkg-config: YES (/nix/store/k9s1w95rqfr14lb5xms1lwzrq1yiinzz-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > Run-time dependency libpulse found: YES 17.0
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency cxxopts found: NO
       >
       > meson.build:17:10: ERROR: Dependency lookup for cxxopts with method 'pkgconfig' failed: Could not generate cflags for cxxopts:
       > Package icu-cu was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `icu-cu.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'icu-cu', required by 'cxxopts', not found
       >
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/ihf7w53c991hlp434a8klr2aw1xr1cqx-pamixer-1.6.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.11 (Xantusia), 25.11.20251005.d7f52a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/misile/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/misile/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/misile/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/misile/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nk1i09ppsgs803sy63dx86m4c4kpsfph-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ybmnblw90230yl4p0l18ghwx9ry597bz-source`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449068
