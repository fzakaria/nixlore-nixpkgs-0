From: "life00" <life00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice
Date: Sat, 19 Sep 2026 15:33:45 +0000
Message-ID: <564963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564963
X-GitHub-Login: life00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Hydra build failed for libreoffice on unstable for **aarch64** architecture.

I did not try to build it on my system because the build is too large.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345880760

### Relevant log output
```console
file:///build/libreoffice-26.8.0.3/sw/qa/extras/uiwriter/data/tdf143320.odt:
private:factory/swriter:
testTdf143320::TestBody finished in: 534ms
xmltesttools.cxx:235:Assertion
Test name: testMsWordCompTrailingBlanks_false::TestBody
equality assertion failed
- Expected: 5
- Actual  : 7
- In <>, XPath '/root/page/body/txt[2]/SwParaPortion/SwLineLayout/child::*' number of nodes is incorrect

Failures !!!
Run: 80   Failure total: 1   Failures: 1   Errors: 0

Error: a unit test failed, please do one of:
```
### Additional context

_No response_

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 7.1.13, NixOS, 26.11 (Zokor), 26.11.20260917.e554fab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/b8xf6hsi4wfakzvn6lsi040bh9n8djcc-source`

### Notify maintainers

@7c6f434c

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
GitHub: https://github.com/NixOS/nixpkgs/issues/564963
