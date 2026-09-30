From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: eternal-terminal
Date: Wed, 30 Sep 2026 15:33:14 +0000
Message-ID: <568705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568705
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix run nixpkgs/nixos-unstable#eternal-terminal

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347102504/step/1/log

### Relevant log output

```console
Same as hydra
```

### Additional context

https://github.com/NixOS/nixpkgs/pull/548459

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.11 (Zokor), 26.11.20260916.b1b8759`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/bgxq0a75z1gzy3x90x0bp6bx2ayigj1j-source`


### Notify maintainers


@jshort 
@tomasriveral 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/568705
