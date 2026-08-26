From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pantheon: desktop crashed while doing nixos-rebuild
Date: Wed, 26 Aug 2026 13:35:58 +0000
Message-ID: <556736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556736
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I did an update from 26.05.4659.8f0500b96605 to 26.05.8409.f4f698677b11 and the desktop crashed while doing the rebuild. The login screen was shown.

### Steps to reproduce

1. nixos-rebuild after channel update

### Expected behaviour

Desktop should never crash!

### Screenshots

_No response_

### Relevant log output

[desktop-crash-while-updating-system.txt.zip](https://github.com/user-attachments/files/31473418/desktop-crash-while-updating-system.txt.zip)

### Additional context


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.46, NixOS, 26.05 (Yarara), 26.05.8409.f4f698677b11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"agenix, home-manager-26.05.tar.gz, nixos-26.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/4z3d25r8y8zhs260am6lb9iq8j99nvfp-nixos-26.05/nixos`


### Notify maintainers

@NixOS/pantheon 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556736
