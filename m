From: "snrubthinks" <snrubthinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wivrn: missing multilib support
Date: Fri, 03 Oct 2025 02:53:26 +0000
Message-ID: <448128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448128
X-GitHub-Login: snrubthinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

WiVRn can be compiled as a 32-bit package, allowing 32-bit VR games to work such as HL2: VR mod (provided xrizer is also updated with multilib support).



### Steps to reproduce

Not applicable

### Expected behaviour

Not applicable

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Example of implementation on Gentoo:  https://gitweb.gentoo.org/repo/proj/guru.git/commit/?id=4a9caca17cf3ab7d0a6cbcc74ec995b0806768d8

Monado and xrizer should also be updated.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.7-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250910.d531456`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/w4bq2yd7mn12wmivbigx2dgayq9invqb-source`

### Notify maintainers

@ImSapphire 
@PassiveLemon 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/448128
