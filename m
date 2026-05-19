From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.pymc
Date: Tue, 19 May 2026 11:44:00 +0000
Message-ID: <521907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521907
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

There seems to be a hash mismatch of the source code which can be reproduced by running:
```
$ nix-build '<nixpkgs>' -A python313Packages.pymc.src
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
this derivation will be built:
  /nix/store/a94yi5ygq8x2jp8jllvrkbbgajkgjcyx-source.drv
building '/nix/store/a94yi5ygq8x2jp8jllvrkbbgajkgjcyx-source.drv'...

trying https://github.com/pymc-devs/pymc/archive/refs/tags/v5.26.1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100  6.59M   0  6.59M   0      0  1.98M      0           00:03          2.07M
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/a94yi5ygq8x2jp8jllvrkbbgajkgjcyx-source.drv':
         specified: sha256-j1v8MzAFfOmkN7pDcF91dS5Xprls8qfTQHWdaFUO4GU=
            got:    sha256-IPrmY1L176tuQO32U8m0NKecRNXWWmgFxIOavZgZDgQ=
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.6, NixOS, 25.11 (Xantusia), 25.11.10830.d7a713c0b7e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/hgdvk97xaahxgmxjb3h8svx9zrmn508c-nixos-25.11/nixos`

### Notify maintainers

@nidabdella @ferrine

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
GitHub: https://github.com/NixOS/nixpkgs/issues/521907
