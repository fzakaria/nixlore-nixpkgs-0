From: "proItheus" <proItheus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mihomo: Config file copied to global store?
Date: Mon, 13 Jul 2026 05:26:41 +0000
Message-ID: <541317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541317
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I'm trying to port this module to nix-darwin, while discovered a discrepancy: we say
https://github.com/NixOS/nixpkgs/blob/8f0500b9660505dc3cb647775fe9a978a74b5283/nixos/modules/services/networking/mihomo.nix#L1-L3

But I assume string interpolating a path will actually copy it into store:
https://github.com/NixOS/nixpkgs/blob/8f0500b9660505dc3cb647775fe9a978a74b5283/nixos/modules/services/networking/mihomo.nix#L88

But I may well be wrong, feel free to close this if so.

Thanks for the hardwork of you all!

### Steps to reproduce

N/A

### Expected behaviour

not copy the conffile to store

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I checked the nixpkgs master branch but the mihomo module is the same.

### Notify maintainers


@Guanran928 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541317
