From: "kakapt" <kakapt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/libvirtd: Cannot build '/nix/store/hfvzz9ln9wq40c56624jvh4l0h3wg1cy-security-wrapper-qemu-bridge-helper-x86_64-unknown-linux-musl.drv'
Date: Sun, 03 May 2026 02:42:50 +0000
Message-ID: <516021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516021
X-GitHub-Login: kakapt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

error: Cannot build '/nix/store/hfvzz9ln9wq40c56624jvh4l0h3wg1cy-security-wrapper-qemu-bridge-helper-x86_64-unknown-linux-musl.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fsw6vllsflia4ck87wqvbl5rn5gysr70-security-wrapper-qemu-bridge-helper-x86_64-unknown-linux-musl
       Last 13 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > /nix/store/chrslx87s23yv28ax9ysb747g22qrkfz-wrapper.c:43:22: warning: 'assert_failure' defined but not used [-Wunused-function]
       >    43 | static noreturn void assert_failure(const char *assertion) {
       >       |                      ^~~~~~~~~~~~~~
       > x86_64-unknown-linux-musl-gcc: fatal error: cannot execute '/nix/store/z8pdjmqcgdpa17ixifyd291v85apdpfk-x86_64-unknown-linux-musl-binutils-wrapper-2.46/bin/x86_64-unknown-linux-musl-as': posix_spawn: Exec format error
       > compilation terminated.
       For full logs, run:
         nix log /nix/store/hfvzz9ln9wq40c56624jvh4l0h3wg1cy-security-wrapper-qemu-bridge-helper-x86_64-unknown-linux-musl.drv
error: Cannot build '/nix/store/z15r831mlvkj6zr26dl1zrdlabgsy6nv-unit-script-suid-sgid-wrappers-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c8k0d17jl9bs550a72dkgb1i289msf0v-unit-script-suid-sgid-wrappers-start
error: Build failed due to failed dependency
error: Cannot build '/nix/store/waxf6dz65z5yqsmyg8hnc78lm88w5jbv-unit-suid-sgid-wrappers.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4jbsvw0fpxn1l1m6jsyldasvycrgimfj-unit-suid-sgid-wrappers.service
error: Build failed due to failed dependency
error: Cannot build '/nix/store/fh6yzip4nkxhbykzhb5cfckx30qhm9s9-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qgjbir8x23paig0v7s398hrpc27wxnkj-system-units
error: Build failed due to failed dependency
error: Cannot build '/nix/store/rfc5rb8ad05m95ig64q42iz7fsa0yyzg-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/csrmzpnq3y1hl3z8m794fizspyvv7vbm-etc
error: Build failed due to failed dependency
error: Cannot build '/nix/store/3n52474nzmdkqdk4jkppczy1wqfhpd54-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/453jsciwkqnkwvjiywc0kaliafxln6jd-activate
error: Cannot build '/nix/store/ii7h8q0znxwlxvz355ca185pfihy0fnc-nixos-system-krypton-26.05.20260430.15f4ee4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c77xr0wikvqdhjhrqpj590h4g51am9f1-nixos-system-krypton-26.05.20260430.15f4ee4

### Steps to reproduce

Enable virtualization with this snippet

### Expected behaviour

Should rebuild the system successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11-zen1, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516021
