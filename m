From: "Xlntaro" <Xlntaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: Build failure: telegram-desktop (zip.h: No such file or directory)
Date: Sat, 07 Mar 2026 12:47:07 +0000
Message-ID: <497549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497549
X-GitHub-Login: Xlntaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

When trying to build telegram-desktop (version 6.4.1) on NixOS , the compilation fails due to a missing Wayland dependency.

### Steps to reproduce

Add telegram-desktop to environment.systemPackages on nixos-unstable.

Run system update (nixos-rebuild switch or nh os switch).

Observe the build failing with the following error:
fatal error: wayland-client-protocol.h: No such file or directory

### Expected behaviour

The package should build successfully or download from the cache.

### Screenshots

https://github.com/user-attachments/assets/57878c7b-f893-47eb-8eff-fd3f04634fa8

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 25.11 (Xantusia), 25.11.20260304.fabb8c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/6506wv90034i61g33h3i7jn1bv2fqm8a-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497549
