From: "nagyv" <nagyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teleprompter: Fails with AttributeError: module 'locale' has no attribute 'bindtextdomain' on MacOS
Date: Wed, 05 Nov 2025 10:32:36 +0000
Message-ID: <458783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458783
X-GitHub-Login: nagyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Teleprompter fails to launch on MacOS with AttributeError: module 'locale' has no attribute 'bindtextdomain'

This is likely not MacOS specific.

### Steps to reproduce

1. run `nix-shell -p pkgs.teleprompter`
2. launch `teleprompter`

### Expected behaviour

teleprompter launches

### Screenshots

_No response_

### Relevant log output
```console
[nix-shell:~]$ teleprompter 
Traceback (most recent call last):
  File "/nix/store/r0kbyaprwl0kw1whk76dvl721nxm5hjd-teleprompter-1.0.1/bin/.teleprompter-wrapped", line 35, in <module>
    locale.bindtextdomain('teleprompter', localedir)
    ^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'locale' has no attribute 'bindtextdomain'
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/i0chs4nwwsl07zk5925m2zi0qc8j0j4d-source`

### Notify maintainers

@awwpotato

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458783
