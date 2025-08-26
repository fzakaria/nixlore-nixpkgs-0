From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: invoiceplane
Date: Tue, 26 Aug 2025 08:36:08 +0000
Message-ID: <437054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437054
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build of invoiceplane 1.6.3 is failing for both unstable and 25.05:
hydra 25.05: https://hydra.nixos.org/build/305271234

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305598324

### Relevant log output

```console
- Installing vlucas/phpdotenv (v5.6.2): Extracting archive
Generating optimized autoload files
Finished composerVendorBuildHook
Running phase: checkPhase
Executing composerVendorCheckHook

ERROR: composer files validation failed

The validation of the composer.json failed.
Make sure that the file composer.json is valid.

To address the issue efficiently, follow one of these steps:
  1. File an issue in the project's issue tracker with detailed information, and apply any available remote patches as a temporary solution (with fetchpatch).
  2. If an immediate fix is needed or if reporting upstream isn't suitable, develop a temporary local patch.


This check is blocking, set the attribute composerStrictValidation to false to make it not blocking.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.102, NixOS, 25.05 (Warbler), 25.05.20250823.b1b3291`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/teutat3s/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/teutat3s/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/teutat3s/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/teutat3s/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/s8hvkqy2xsja0ymb9vxnjmi3vlbnafmy-lix-2.93.2/share`
 - nixpkgs: `/nix/store/x2k3b38vdbrpxsf262lpwlmpf8nggbxj-source`

### Notify maintainers

@onny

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437054
