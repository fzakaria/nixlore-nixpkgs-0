From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mangojuice
Date: Sat, 27 Dec 2025 02:42:38 +0000
Message-ID: <474486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474486
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

hash not up-to-date it seems?

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/xca1a7z6k0rspskvhc2azj9hq76vmhhf-source.drv':
         specified: sha256-+qcYtUAszfL54vsKkwHfhMamPvWUJkpgK1CktVgsoLA=
            got:    sha256-jlSEPUo2Y84xyIRmUdsIBYzZo7a8wQFOnRbb7oOPeok=
error: Cannot build '/nix/store/7fdaw6b2fwcg9d9xgkpf1kbhsw6aw9kf-mangojuice-0.8.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f5ql18ilznk6xdw5hf98flaah8az48ig-mangojuice-0.8.9
error: Cannot build '/nix/store/4lwl8s82i7dpv7gp5dz3labrkdl1h7js-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mny9pxpm4wl0ibcmm85pxn77n4dwmr2m-user-environment
error: Cannot build '/nix/store/biwwj9mykjrd9rv6aprfahlxmilwfmwc-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dpfinvlfsl0qr9b7g9v1vhasrx99d76v-etc
error: Cannot build '/nix/store/mcnnwhlxmgzcabm452riwcv63kgiysnk-nixos-system-nxbx-dsktp-25.11.1335.09eb77e94fa2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hwv96dx90iigzq2cfyb1s8iyvic38392-nixos-system-nxbx-dsktp-25.11.1335.09eb77e94fa2
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 102.
```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.11 (Xantusia), 25.11.1335.09eb77e94fa2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - channels(adam): `"nixos-23.05-23.05"`
 - nixpkgs: `/nix/store/j4hbw1ws742nmsfhbd9r22k1qgivk7hc-nixos-25.11/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474486
