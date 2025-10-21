From: "Halbaroth" <Halbaroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: framac: ivette cannot be initialized
Date: Tue, 21 Oct 2025 14:05:49 +0000
Message-ID: <454211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454211
X-GitHub-Login: Halbaroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

It seems that the new GUI of Frama-C named `ivette` cannot be launched because it tries to modify the Nix store while starting for the first time.

### Steps to reproduce

To reproduce the bug:
```console
nix shell nixpkgs#framac nixpkgs#nodejs_22 nixpkgs#yarn
```
and launch `ivette` without argument. I got the error: 
```
Installing Ivette (Linux)
mv: inter-device move failed: 'dist/linux-unpacked' to '/nix/store/zng9ihja5k5jyr2b6y7cvg7iwdd73s64-frama-c-31.0/lib/frama-c/ivette'; unable to remove target: Read-only file system
make: *** [Makefile:223: install] Error 1
Installation Failed
```

### Expected behaviour

Ivette launched as expected.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.52, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/454211
