From: "alexandrucaraus" <alexandrucaraus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio: Failing to install anything but the stable version, trying to install canary
Date: Sun, 15 Feb 2026 12:05:33 +0000
Message-ID: <490645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490645
X-GitHub-Login: alexandrucaraus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

trying to install the canary version with no success.

android-studio -> success installs the stable

when trying

android-studio.canary -> error
android-studio-canary -> error

not sure how otherwise to do it, please help/advise.

### Steps to reproduce

Add android-studio.canary to the home.packages.

### Expected behaviour

Expect to be able to install the canary version or indicate the version I want.

### Screenshots

_No response_

### Relevant log output

```console
error: attribute 'canary' missing
       at /etc/nixos/home-alex.nix:34:7:
           33|
           34|       android-studio.canary
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 25.11 (Xantusia), 25.11.5776.6c5e707c6b53`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/00jyv3p5ixqjdamk8lbszk0nmdy4y1zw-nixos-25.11/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490645
