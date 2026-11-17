From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rstcheck
Date: Tue, 17 Nov 2026 10:25:46 +0000
Message-ID: <589448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589448
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-shell -p rstcheck

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
trying https://github.com/rstcheck/rstcheck/archive/refs/tags/v6.3.1.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed

  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0
  0      0   0      0   0      0      0      0                              0

  0      0   0      0   0      0      0      0                              0
100  42356   0  42356   0      0  77061      0                              0
100  42356   0  42356   0      0  77057      0                              0
100  42356   0  42356   0      0  77056      0                              0
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/3mq7mxpkyqkc33rqk9mzl8s6my7zkjj6-source.drv':
         specified: sha256-DvVTgzoLohVmnaLY9UYVILCXL7O474m5m7djvlYPRqE=
            got:    sha256-GAo0JAlpUqdlyZoUMtloHYcI5kDviTDJtZkAmZqUPBQ=
error: Cannot build '/nix/store/nx8hmba2p9rnx4369k57x4yxj90y9h63-python3.14-rstcheck-6.3.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/27zkn9d0bpgfsml0f37l7wlcis1d7q13-python3.14-rstcheck-6.3.1
         /nix/store/y0gfqp4ij3qj5v5l8hl84kn05lgkgzd3-python3.14-rstcheck-6.3.1-dist
```

### Additional context

Hydra seems to fail because of a dependency failure on python-filelock, which AFAICT is unrelated.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11pre1119549.d5cc68339997`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/kgsc7hvz5y5phjsskjgcs3kpc52zdb38-nixos/nixos`


### Notify maintainers

@fabaff did the last version bump last week.
@braaandon listed as maintainer.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/589448
