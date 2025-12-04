From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wiiuse
Date: Thu, 04 Dec 2025 23:21:50 +0000
Message-ID: <467945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467945
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build nixpkgs#wiiuse`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/315080431

### Relevant log output
```console
error: builder for '/nix/store/2nk56c35q2zq7m3jmkskq3fi2ay7ddmp-WiiUse-0.15.6.drv' failed to produce output path for output 'lib' at '/nix/store/ilajlg8cqfmahc6hfjsg3y6j2h3chhjy-WiiUse-0.15.6-lib'
```
### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 24.6.0, macOS 15.7.2`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.32.4`
- nixpkgs: `not found`

---

(it actually is multi-user, it just fails to build the multi-user test because I don't have a <nixpkgs> channel available)
```
❯ nix eval nixpkgs#lib.version
"26.05.19700101.dirty"

❯ nix --version -vvvvv
nix (Nix) 2.32.4
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/andre4ik3/.config/nix/nix.conf:/Users/andre4ik3/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/andre4ik3/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/r7xcla4sjivgpv5w5bppaxzs3bkxgzdv-nix-store-2.32.4/share

❯ nix store info
Store URL: daemon
Version: 2.32.4
Trusted: 1
```
### Notify maintainers

@SCOTT-HAMILTON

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467945
