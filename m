From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssl: CVE-2026-34182 / CVE-2026-45447 / CVE-2026-7383
Date: Mon, 15 Jun 2026 09:38:06 +0000
Message-ID: <531938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531938
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

all openssl versions have 3 open CVE: CVE-2026-34182 / CVE-2026-45447 / CVE-2026-7383

### Steps to reproduce

version number

### Expected behaviour

[3.0.21](https://github.com/openssl/openssl/releases/tag/openssl-3.0.21) by [this](https://github.com/openssl/openssl/commit/03c1f4d45fb963aee7d5833390c507cd290182bc) commit,
[3.5.7](https://github.com/openssl/openssl/releases/tag/openssl-3.5.7) by [this](https://github.com/openssl/openssl/commit/7947e6a81eb8776802f159fb6762cb7fcf7e34c7) commit,
[3.6.3](https://github.com/openssl/openssl/releases/tag/openssl-3.6.3) by [this](https://github.com/openssl/openssl/commit/439ed7d2c0962ce964482727264668bf277c333f) commit,
[4.0.1](https://github.com/openssl/openssl/releases/tag/openssl-4.0.1) by [this](https://github.com/openssl/openssl/commit/9fd97f8cfdc2c0be214998de3b2b55c8edf6c7ac) commit.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

n/a

### Notify maintainers

@thillux @NixOS/security-review 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531938
