From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Test failure: opensshTest
Date: Mon, 20 Oct 2025 08:21:43 +0000
Message-ID: <453782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Current `staging-next` branch.

### Steps to reproduce

`nix-build -QA opensshTest`, confirmed regression now on x86_64-linux and aarch64-linux

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/309857228#tabs-buildsteps
https://hydra.nixos.org/build/310245424#tabs-buildsteps

### Logs and additional context

This breakage was triggered by update from 10.0p2 to 10.1p1 and it's still broken with 10.2p1.

Hydra retried many times, and the test seems to fail in different ways
- [7g2rmbfwn0q0wa9wpn0phdjpaq6ndcnp-openssh-test-10.1p1.log](https://github.com/user-attachments/files/22998202/7g2rmbfwn0q0wa9wpn0phdjpaq6ndcnp-openssh-test-10.1p1.log)
- [7g2rmbfwn0q0wa9wpn0phdjpaq6ndcnp-openssh-test-10.1p1-attempt4.log](https://github.com/user-attachments/files/22997718/7g2rmbfwn0q0wa9wpn0phdjpaq6ndcnp-openssh-test-10.1p1-attempt4.log)
- [7g2rmbfwn0q0wa9wpn0phdjpaq6ndcnp-openssh-test-10.1p1-attempt5.log](https://github.com/user-attachments/files/22997730/7g2rmbfwn0q0wa9wpn0phdjpaq6ndcnp-openssh-test-10.1p1-attempt5.log)


### Notify maintainers

@philiptaron @numinit @dasJ @Conni2461 @helsinki-Jo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

This is blocking #449539 merge right now, as it would block the `unstable-small` channel (and openssh is quite important).

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453782
