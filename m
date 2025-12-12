From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.urllib3 & awscli2: CVE-2025-66418 + CVE-2025-66471
Date: Fri, 12 Dec 2025 13:41:50 +0000
Message-ID: <470151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470151
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

CVE-2025-66418 + CVE-2025-66471

https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/aw/awscli2/package.nix#L59
https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/development/python-modules/urllib3/default.nix#L83

### Steps to reproduce

checkout CVE-2025-66418 + CVE-2025-66471

### Expected behaviour

fixed CVE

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

@fab

@bhipple
@davegallant
@bryanasdev000
@devusb
@anthonyroussel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470151
