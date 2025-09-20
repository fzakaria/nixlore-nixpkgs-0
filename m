From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kcc: Fails to launch on aarch64, KDE Plasma, Stable
Date: Sat, 20 Sep 2025 17:23:56 +0000
Message-ID: <444708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444708
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Attempted to add kcc to my system but it does not show in plasma's entries. Running "kcc" in terminal gives this error:

Traceback (most recent call last):
  File "/nix/store/n7bqc5zcwd02b0slflk2a5h4dyqmmy7d-kcc-5.5.1/bin/.kcc-wrapped", line 6, in <module>
    from kindlecomicconverter.startup import start
  File "/nix/store/n7bqc5zcwd02b0slflk2a5h4dyqmmy7d-kcc-5.5.1/lib/python3.12/site-packages/kindlecomicconverter/startup.py", line 24, in <module>
    from .shared import dependencyCheck
  File "/nix/store/n7bqc5zcwd02b0slflk2a5h4dyqmmy7d-kcc-5.5.1/lib/python3.12/site-packages/kindlecomicconverter/shared.py", line 24, in <module>
    from distutils.version import StrictVersion
ModuleNotFoundError: No module named 'distutils'

### Steps to reproduce

- Be using KDE Plasma, stable NixOS release
- Add "kcc" to packages
- Attempt to search for kcc in plasma, to no avail
- Attempt to launch from command line via "kcc", to no avail

### Expected behaviour

kcc shows up in plasma and is launchable without error

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/n7bqc5zcwd02b0slflk2a5h4dyqmmy7d-kcc-5.5.1/bin/.kcc-wrapped", line 6, in <module>
    from kindlecomicconverter.startup import start
  File "/nix/store/n7bqc5zcwd02b0slflk2a5h4dyqmmy7d-kcc-5.5.1/lib/python3.12/site-packages/kindlecomicconverter/startup.py", line 24, in <module>
    from .shared import dependencyCheck
  File "/nix/store/n7bqc5zcwd02b0slflk2a5h4dyqmmy7d-kcc-5.5.1/lib/python3.12/site-packages/kindlecomicconverter/shared.py", line 24, in <module>
    from distutils.version import StrictVersion                
ModuleNotFoundError: No module named 'distutils'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.05 (Warbler), 25.05.809619.d179d77c139e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, nixpkgs-25.05"`
 - nixpkgs: `/nix/store/3r0h6x7nl95fik5sqw5y9m9w6137kp8k-nixos-25.05/nixos`

### Notify maintainers

@dawidsowa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/444708
