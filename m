From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-pass-cli: Unable to login to new install
Date: Tue, 12 May 2026 03:01:05 +0000
Message-ID: <519229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519229
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I just installed proton-pass-cli, but none of the commands work; instead, all commands throw the same error:

```
vendion on aegir ~
➜ pass-cli login
Error: Error creating client features

Caused by:
    0: Failed to get encryption key for database
    1: Could not get local key from keyring
    2: Error accessing credential on keyring: NoStorageAccess(AccessDenied)
vendion on aegir ~ took 0s
✗ pass-cli support
Error: Error creating client features

Caused by:
    0: Failed to get encryption key for database
    1: Could not get local key from keyring
    2: Error accessing credential on keyring: NoStorageAccess(AccessDenied)
vendion on aegir ~ took 0s
✗ pass-cli test
Error: Error creating client features

Caused by:
    0: Failed to get encryption key for database
    1: Could not get local key from keyring
    2: Error accessing credential on keyring: NoStorageAccess(AccessDenied)
```

### Steps to reproduce

```nix
home.packages = [ pkgs.proton-pass-cli ];
```

### Expected behaviour

The commands to work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.2-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260505.549bd84`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/h9wn92hv33sizprch7fcp16lfs1k3w5j-source`

### Notify maintainers

@delafthi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/519229
