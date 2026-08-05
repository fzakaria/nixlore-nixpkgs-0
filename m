From: "ow-ben" <ow-ben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scroll-reverser: fails to launch on Darwin
Date: Wed, 05 Aug 2026 16:10:06 +0000
Message-ID: <549575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549575
X-GitHub-Login: ow-ben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Possibly related to #529319 #544743 #544338, maybe this is a code signing thing?

When I build scroll-reverser from nixpkgs master on macOS 25.6.0, the application fails to launch with the error `"Scroll Reverser" is damaged and can't be opened.`

### Steps to reproduce

(on a mac)
```
nix build .#scroll-reverser
open result/Applications/Scroll\ Reverser.app
```
### Expected behaviour

It should run.

### Screenshots

https://github.com/user-attachments/assets/32f9054c-bccc-4fc9-a13c-d5dcac888776

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/benley/.config/nix/nix.conf:/Users/benley/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benley/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ybw2134fy63k0k51bxyjsc61a79zy6wi-lix-2.95.2/share`
 - nixpkgs: `/nix/store/s34b9950xj6wci7l4pjzj3k0hxi62azl-source`
```
### Notify maintainers

@stackptr

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549575
