From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bat-extras: batgrep tests fail
Date: Tue, 21 Oct 2025 23:26:46 +0000
Message-ID: <454391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454391
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Tests are failing on Darwin, specifically batgrep's it looks like.

### Steps to reproduce

Just use the package on your system.

### Expected behaviour

Tests pass

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/qk7gs3i339iq393dhq6dbcajikqf69pw-batgrep.drv' failed with exit code 2;
       last 29 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/azkyfvsvamahiw3mc86a8vcgk2qccrfp-bat-extras-2024.08.24
       > source root is bat-extras-2024.08.24
       > Running phase: patchPhase
       > patching script interpreter paths in bin/batgrep
       > bin/batgrep: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: checkPhase
       > --------------------------------------------------------------------------------
       > | Test Suite: batgrep                                                          |
       > --------------------------------------------------------------------------------
       > [PASS] help                 :: 736 ms
       > [FAIL] option_context       :: Mismatched STDOUT snapshot.
       > [SKIP] output_with_color    :: bat-extras does not support  flag
       > [FAIL] output_without_color :: Mismatched STDOUT snapshot.
       > [SKIP] output_without_separator :: bat-extras does not support  flag
       > [FAIL] regular_file         :: Mismatched STDOUT snapshot.
       > [SKIP] respects_bat_style   :: bat-extras does not support  flag
       > [PASS] sanity_rg_works      :: 16 ms
       > [FAIL] search_fixed         :: Mismatched STDOUT snapshot.
       > [FAIL] search_from_stdin    :: Mismatched STDOUT snapshot.
       > [FAIL] search_regex         :: Mismatched STDOUT snapshot.
       > [FAIL] symlink_file         :: Mismatched STDOUT snapshot.
       > [PASS] version              :: 666 ms
       >
       > Totals:
       >     PASS: 3 / 13
       >     FAIL: 7 / 13
       >     SKIP: 3 / 13
       For full logs, run 'nix log /nix/store/qk7gs3i339iq393dhq6dbcajikqf69pw-batgrep.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@bbigras
@PerchunPak

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454391
