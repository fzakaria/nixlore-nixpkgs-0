From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zed-editor
Date: Sun, 07 Sep 2025 09:22:49 +0000
Message-ID: <440850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440850
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. on branch nixos-unstable-small
2. build `zed-editor`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
zed-editor> error: could not find `cargo-about` in registry `crates-io` with version `^0.7`
error: builder for '/nix/store/090xyfkjsykjrn8ihw49r3jgg5c8r157-zed-editor-0.202.7.drv' failed with exit code 101;
       last 21 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/vfws5q0bnjx6k1dmdj97zva43y2gkjsr-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > applying patch /nix/store/j9pcihsbcjnl92g84ag7bll3xk7ypr83-0002-fix-duplicate-reqwest.patch
       > patching file Cargo.lock
       > Hunk #1 succeeded at 13636 (offset 1474 lines).
       > applying patch /nix/store/l8amxzx9dznpgaspwqiq7xmsqm4scxrj-0001-linux-linker.patch
       > patching file .cargo/config.toml
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/zed-editor-0.202.7-vendor/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > Installing cargo-about@^0.7...
       > error: could not find `cargo-about` in registry `crates-io` with version `^0.7`
```

### Additional context

Related to this PR #440417 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250905.5bdcc88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3


### Notify maintainers

@niklaskorz @GaetanLepage @matthiasbeyer (as maintainer of cargo-about)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440850
