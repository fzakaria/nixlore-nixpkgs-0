From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre-web
Date: Sat, 25 Apr 2026 20:28:28 +0000
Message-ID: <513456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513456
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build calibre-web

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Successfully built calibreweb-0.6.27b0-py3-none-any.whl                                 Finished creating a wheel...                                                            /build/source/dist /build/source                                                        Unpacking to: unpacked/calibreweb-0.6.27b0...OK
Repacking wheel as ./calibreweb-0.6.27b0-py3-none-any.whl...OK
/build/source                                                                           Finished executing pypaBuildPhase                                                       buildPhase completed in 3 minutes 12 seconds                                            Running phase: pythonRuntimeDepsCheckHook                                               @nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }                    Executing pythonRuntimeDepsCheck                                                        Checking runtime dependencies for calibreweb-0.6.27b0-py3-none-any.whl
  - requests<2.33.0,>=2.32.0 not satisfied by version 2.33.1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`                                                              - host os: `Linux 7.0.0-cachyos-lto, NixOS, 26.05 (Yarara), 26.05pre-git`               - multi-user?: `yes`                                                                    - sandbox: `yes`                                                                        - version: `nix-env (Nix) 2.34.6`                                                       - channels(root): `"nixos"`                                                             - nixpkgs: `/nix/store/x6sw6hx2yrnvj1hiixaj5gcvxbsjpbcx-nixos/nixos

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/513456
