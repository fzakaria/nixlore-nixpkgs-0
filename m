From: "marwing" <marwing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.reuse
Date: Wed, 21 Oct 2026 01:11:04 +0000
Message-ID: <576624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576624
X-GitHub-Login: marwing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:nixos/nixpkgs/07d363370177d2b7e91f9031e52317c6f72316eb#python314Packages.reuse`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349755313

### Relevant log output

```console
error: builder for '/nix/store/j2ggvyi3rgnv9xw40czig1pfb90xbk5m-python3.14-reuse-6.2.0.drv' failed to produce output path for output 'man' at "/nix/store/j2ggvyi3rgnv9xw40czig1pfb90xbk5m-python3.14-reuse-6.2.0.drv.chroot/root/nix/store/cv79li1fsy19bsbdx80ddagxrqnalas6-python3.14-reuse-6.2.0-man"
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261015.3536189`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/g2r2yqxc61ly7xgp4zlakkj719glcbav-source`

### Notify maintainers

@FlorianFranzen @Luflosi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576624
