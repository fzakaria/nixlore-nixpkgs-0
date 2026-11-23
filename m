From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pureref
Date: Mon, 23 Nov 2026 21:53:23 +0000
Message-ID: <592289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592289
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#pureref
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/fcg1x5dnnbv6rmn3fqqasjcnak6kcphx-PureRef-2.1.3.AppImage.drv':
         specified: sha256-N5iyT/WFOFBZdfjHX6lZD2EqiOmTdYQEf2YIlN2o7/M=
            got:    sha256-7HhONcMLT7/Ntn+cG3jyYsIlvp4dRP8YvlvMRNLX+ZU=
error: Cannot build '/nix/store/0hfqdq600lrr8nriw5a3ji9kxi3n9dir-pureref-2.1.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/06780qk56n15hzy6iyyd6n65xd49v8hh-pureref-2.1.3
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58, NixOS, 26.11 (Zokor), 26.11.20261023.3ec6363`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/6nwzgfvznah5rg192x0hnl5ykchdgi59-source`

### Notify maintainers

@ElnuDev @husjon @lnk3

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
GitHub: https://github.com/NixOS/nixpkgs/issues/592289
