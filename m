From: "umbrageodotus" <umbrageodotus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.graalvm-oracle: hash mismatch
Date: Sun, 26 Oct 2025 07:42:26 +0000
Message-ID: <455740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455740
X-GitHub-Login: umbrageodotus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hey!

There's a hash mismatch for graalvm-oracle:
error: hash mismatch in fixed-output derivation '/nix/store/n6qa4ydyn4gahmcwv2j6szsy0bpy89vw-graalvm-jdk-25_linux-x64_bin.tar.gz.drv':
         specified: sha256-BNuoXdzg33UtbWngR2Z2/a0JmLfaXToPmq0f5uP/ocU=
            got:    sha256-1KsCuhAp5jnwM3T9+RwkLh0NSQeYgOGvGTLqe3xDGDc=

### Steps to reproduce

Just use it...?

### Expected behaviour

Package installing successfully

### Screenshots

_No response_

### Relevant log output
```console
error: hash mismatch in fixed-output derivation '/nix/store/n6qa4ydyn4gahmcwv2j6szsy0bpy89vw-graalvm-jdk-25_linux-x64_bin.tar.gz.drv':
         specified: sha256-BNuoXdzg33UtbWngR2Z2/a0JmLfaXToPmq0f5uP/ocU=
            got:    sha256-1KsCuhAp5jnwM3T9+RwkLh0NSQeYgOGvGTLqe3xDGDc=
error: Cannot build '/nix/store/d8p193fgfgyz8gs37mdp4r7iiybsi64c-graalvm-oracle-25.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mp5m50rq316jlhwppzba3waf5b7gbmq4-graalvm-oracle-25
copying path '/nix/store/fwwbh73vpsk3skzj15bafnhd136ywx9m-python3.13-tomli-2.2.1' from 'https://cache.nixos.org'
error: Cannot build '/nix/store/f6fmwbjxp90ss2cb2q5cyfa62bcmll6q-etc-profile.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jrrc6galqiglikml56l86aam44b3a81l-etc-profile
error: Cannot build '/nix/store/i18v1fg4licscyac0iziz1hqw7l19v02-graalvm-oracle-25_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0yvkv56zhcny91fdxl7i359v6sxa35cy-graalvm-oracle-25_fish-completions
error: Cannot build '/nix/store/31qbzl2h5l12lxcf3ny12haxjyxf2x3x-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/liisnsi1j926jn8zcpf8b2aqkv9q0sjr-man-paths
error: Cannot build '/nix/store/269hh0sipfn90g1ap08pgran7p104zxw-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nfy6y91s08y5qgr116pkqq1i325jx92f-system-path
error: Cannot build '/nix/store/8jfgymxihnwpyk13bldjprkfpmmihm6h-nixos-system-nixie-25.11.20251022.01f116e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yq9j5di1s14zq1vqwmk4fckw4fbrmv9s-nixos-system-nixie-25.11.20251022.01f116e
┏━ 7 Errors:
 ⋮
Error:
   0: Failed to build configuration
   1: Command exited with status Exited(1)

Location:
   src/commands.rs:693

  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ BACKTRACE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
                                 ⋮ 1 frame hidden ⋮
   2: nh::commands::Build::run::h4bbb0b7fc7a6cf7c
      at <unknown source file>:<unknown line>
   3: nh::nixos::<impl nh::interface::OsRebuildArgs>::rebuild::ha91ae75d63eb6ed3
      at <unknown source file>:<unknown line>
   4: nh::nixos::<impl nh::interface::OsArgs>::run::he4b990f0f1352ccb
      at <unknown source file>:<unknown line>
   5: nh::interface::NHCommand::run::hfcacd8446cf1b18a
      at <unknown source file>:<unknown line>
   6: nh::main::h5ce34bda33f7b319
      at <unknown source file>:<unknown line>
   7: std::sys::backtrace::__rust_begin_short_backtrace::h146ab0951e9ca434
      at <unknown source file>:<unknown line>
   8: main<unknown>
      at <unknown source file>:<unknown line>
   9: __libc_start_call_main<unknown>
      at <unknown source file>:<unknown line>
  10: __libc_start_main_alias_1<unknown>
      at <unknown source file>:<unknown line>
  11: _start<unknown>
      at <unknown source file>:<unknown line>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455740
