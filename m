From: "artsiomkaltovich" <artsiomkaltovich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Installation of system with specified root password but with user with no password lead to inability to use sudo in a system
Date: Fri, 20 Mar 2026 18:38:54 +0000
Message-ID: <501702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501702
X-GitHub-Login: artsiomkaltovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

NixOS: Installation of system with specified root password but with user with no password lead to inability to use sudo in a system

### Steps to reproduce

- Run an Installation of NixOS (in graphic mode)
- Specify use with no password
- Specify root password
- Load in a fresh system

Actual behaviour:
- Root password is not accepted

### Expected behaviour

sudo ... allow to run commands as root

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Unfortunetly I've already uninstall the system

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
GitHub: https://github.com/NixOS/nixpkgs/issues/501702
