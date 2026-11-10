From: "ascyii" <ascyii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anki
Date: Tue, 10 Nov 2026 09:59:24 +0000
Message-ID: <586024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586024
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Add anki into home.packages
2. Rebuild

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/khf72vh3pkza81yq2jw3zymrdmhqg0c1-anki-26.09.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5033f81v2rimxj90798a70lfc1nmkrrp-anki-26.09.4
         /nix/store/67c71k2nxky20c4hs02g3zqr0ndj077x-anki-26.09.4-lib
         /nix/store/k23b0h8vkh0a0zkbdmmm04dkrmnrrmmg-anki-26.09.4-doc
         /nix/store/qgfxjsh6prm68gaab9kxsi442b5qcvx8-anki-26.09.4-man
       Last 25 log lines:
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/pluggy/
       > DEBUG Searching for a compatible version of packaging (>=24.2)
       > DEBUG Selecting: packaging==26.3 [compatible] (packaging-26.3-py3-none-any.whl)
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/tomlkit/
       > DEBUG Sending fresh GET request for: https://pypi.org/simple/trove-classifiers/
       > INFO add_decision: Id::<PubGrubPackage>(2) @ 26.3 without checking dependencies
       > DEBUG Searching for a compatible version of pathspec (>=0.10.1)
       > DEBUG Selecting: pathspec==1.1.1 [compatible] (pathspec-1.1.1-py3-none-any.whl)
       > INFO add_decision: Id::<PubGrubPackage>(3) @ 1.1.1 without checking dependencies
       > DEBUG Searching for a compatible version of pluggy (>=1.0.0)
       > DEBUG Selecting: pluggy==1.7.0 [compatible] (pluggy-1.7.0-py3-none-any.whl)
       > INFO add_decision: Id::<PubGrubPackage>(4) @ 1.7.0 without checking dependencies
       > DEBUG Searching for a compatible version of tomlkit (>=0.11.1)
       > DEBUG No compatible version found for: tomlkit
       > INFO Start conflict resolution because incompat satisfied:
       >    tomlkit >=0.11.1 is forbidden
       > INFO prior cause: hatchling * is forbidden
       > INFO prior cause: root ==0a0.dev0 is forbidden
       > error: Failed to build `aqt @ file:///build/source/qt`
       >   cause: Failed to resolve requirements from `build-system.requires`
       >   cause: No solution found when resolving: `hatchling`
       >   cause: Because tomlkit was not found in the cache and all versions of hatchling depend on tomlkit>=0.11.1, we can conclude that all versions of hatchling cannot be used.
       >          And because you require hatchling, we can conclude that your requirements are unsatisfiable.
       >
       > hint: Packages were unavailable because the network was disabled. When the network is disabled, registry packages may only be read from the cache.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.05 (Yarara), 26.05.20261108.ac588ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/dz0gmppia7qcndbv578jcrvzlajbxmny-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586024
