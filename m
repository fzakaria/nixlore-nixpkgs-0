From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zellij
Date: Thu, 23 Apr 2026 01:39:19 +0000
Message-ID: <512616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512616
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

No special steps needed.

Builds fine on unstable, but it tries to build with the wrong rustc version on stable.

```
error: rustc 1.91.1 is not supported by the following packages:
  zellij@0.44.1 requires rustc 1.92
```


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
From https://hydra.nixos.org/build/326746059/nixlog/2:


Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/rjsbrwyhjmb8kn5cdvrqiahviwk71cn4-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/zellij-0.44.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release
error: rustc 1.91.1 is not supported by the following packages:
  zellij@0.44.1 requires rustc 1.92
  zellij@0.44.1 requires rustc 1.92
  zellij@0.44.1 requires rustc 1.92
```

### Additional context

_No response_

### System metadata

(not relevant)

### Notify maintainers

@therealansh @0x4A6F @wahjava @matthiasbeyer @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512616
