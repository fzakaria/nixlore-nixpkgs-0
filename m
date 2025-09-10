From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scx.full
Date: Wed, 10 Sep 2025 13:22:05 +0000
Message-ID: <441768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441768
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

on `nixos-unstable-small`, `nix build github:nixos/nixpkgs/f9e9d45a64c8ff4e9906260804a1679a28819b4e#scx.full -vL`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/0755ik98a0swjr0azaryv8zdrdhjxkfx-scx_full-1.0.15.drv' failed with exit code 127;
       last 25 log lines:
       >     libdir       : /nix/store/1njvprry44awyhqhshbxz33p819y672k-scx_full-1.0.15/lib
       >     libexecdir   : /nix/store/1njvprry44awyhqhshbxz33p819y672k-scx_full-1.0.15/libexec
       >     localedir    : /nix/store/1njvprry44awyhqhshbxz33p819y672k-scx_full-1.0.15/share/locale
       >     mandir       : /nix/store/m0fkvyd48nnb9kg7almk6cwjmsjc93l0-scx_full-1.0.15-bin/share/man
       >     offline      : true
       >     openrc       : disabled
       >     prefix       : /nix/store/1njvprry44awyhqhshbxz33p819y672k-scx_full-1.0.15
       >     sbindir      : /nix/store/m0fkvyd48nnb9kg7almk6cwjmsjc93l0-scx_full-1.0.15-bin/sbin
       >     systemd      : disabled
       >     wrap_mode    : nodownload
       >
       > Found ninja-1.13.1 at /nix/store/7bgiqc706pzzb1gmwgpzdfg491w4a8nx-ninja-1.13.1/bin/ninja
       > mesonConfigurePhase: enabled\ parallel\ building
       > Running phase: buildPhase
       > build flags: -j16
       > [1/46] Generating copy stress wrapper with a custom command
       > [2/46] Generating bpftool_target with a custom command
       > FAILED: [code=127] bpftool_dummy.c.__PHONY__
       > /nix/store/ddx7976jyll30xjbasghv9jailswprcp-bash-interactive-5.3p3/bin/bash /bin/bash /build/source/meson-scripts/build_bpftool /nix/store/7jvwwz45qap70i6asxzcnbshhz88a5sv-jq-1.8.1-bin/bin/jq /nix/store/aqdvlkh0jdwkc22hh5vr9sl6qlw5ha74-gnumake-4.4.1/bin/make /build/source/build/bpftool/src 16
       > /nix/store/ddx7976jyll30xjbasghv9jailswprcp-bash-interactive-5.3p3/bin/bash: /bin/bash: No such file or directory
       > [3/46] Generating copy dsq_lat with a custom command
       > [4/46] Generating copy runq_lat with a custom command
       > [5/46] Compiling C object cc_cflags_probe.p/meson-scripts_cc_cflags_probe.c.o
       > [6/46] Generating libbpf with a custom command
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/0755ik98a0swjr0azaryv8zdrdhjxkfx-scx_full-1.0.15.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250905.5bdcc88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3

### Notify maintainers

@Gliczy @JohnRTitor 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441768
