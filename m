From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.brltty
Date: Tue, 14 Oct 2025 15:28:49 +0000
Message-ID: <451978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451978
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build .#pkgsCross.aarch64-multiplatform.brltty

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> checking for gawk... gawk
       > checking whether ln -s works... yes
       > checking for pkg-config... no
       > configure: error: pkg-config not found
       > configurePhase completed in 34 seconds
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash PYTHON_PREFIX=\$\(out\) SYSTEMD_UNITS_DIRECTORY=\$\(out\)/lib/systemd/system SYSTEMD_USERS_DIRECTORY=\$\(out\)/lib/sysusers.d SYSTEMD_FILES_DIRECTORY=\$\(out\)/lib/tmpfiles.d UDEV_PARENT_LOCATION=\$\(out\)/lib INSTALL_COMMANDS_DIRECTORY=\$\(out\)/libexec/brltty UDEV_RULES_TYPE=all POLKIT_POLICY_DIR=\$\(out\)/share/polkit-1/actions POLKIT_RULE_DIR=\$\(out\)/share/polkit-1/rules.d TCL_DIR=\$\(out\)/lib
       > common.mk:24: forbuild.mk: No such file or directory
       > make: *** No rule to make target 'forbuild.mk'.  Stop.
```

### Additional context

master and nixos-unstable

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.0`
 - nixpkgs: `/nix/store/3mpwmcgcjld1jxr5r0allm3c0qkxvcfx-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/451978
