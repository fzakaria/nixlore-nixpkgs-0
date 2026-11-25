From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diffoscope
Date: Wed, 25 Nov 2026 08:18:15 +0000
Message-ID: <592922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592922
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Steps to reproduce

`git checkout nixos-26.11-small && nix build .#diffoscope`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/355486177

### Relevant log output

```console
> =========================== short test summary info ============================
       > ERROR tests/comparators/test_haskell.py::test_identification - ValueError: too many values to unpack (expected 3, got 4)
       > ERROR tests/comparators/test_haskell.py::test_no_differences - ValueError: too many values to unpack (expected 3, got 4)
       > ERROR tests/comparators/test_haskell.py::test_diff - ValueError: too many values to unpack (expected 3, got 4)
       > = 753 passed, 38 skipped, 6 deselected, 1 xfailed, 2 xpassed, 3 errors in 53.57s =
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 26.05 (Yarara), 26.05.20261121.94c3211`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/0j3mwnl5n7xfl45ar8nn4z08iq5l34qq-source`

### Notify maintainers

@danielfullmer @mdaniels5757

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
GitHub: https://github.com/NixOS/nixpkgs/issues/592922
