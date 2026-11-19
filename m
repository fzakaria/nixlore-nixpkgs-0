From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swiftpmHook: support test-specific flags
Date: Thu, 19 Nov 2026 15:21:01 +0000
Message-ID: <590495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590495
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The SwiftPM check phase hook does not support its own, separate flags. While it does require the same flags as the build phase hook, packages may need to add extra, test-specific flags. See https://github.com/NixOS/nixpkgs/pull/580909 for example.

### Steps to reproduce

1. Create a package using SwiftPM with Swift-based tests;
2. Try to add test-specific flags.

### Minimal reproducer

```nix

```

### Expected behaviour

The SwiftPM check phase hook uses the additional flags and does not require manually manipulating `swiftpmFlags` to add them.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/reckenrode/.config/nix/nix.conf:/Users/reckenrode/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/reckenrode/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zk21qywf0bbhiz76vyx1gj3v7zqvg065-lix-2.96.0/share`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@reckenrode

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590495
