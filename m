From: "j-baker" <j-baker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-cli: all versions pre 0.14.5 broken
Date: Sun, 14 Jun 2026 20:14:43 +0000
Message-ID: <531775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531775
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Signal changed its protocol slightly as documented here: https://github.com/AsamK/signal-cli/issues/2059 and as a consequence, receiving messages is broken with the versions of signal-cli currently packaged in 26.05 and unstable. As a consequence, the version of signal-cli currently packaged is quite broken.

### Steps to reproduce

Try to receive a message with signal cli.

### Expected behaviour

Expected: Message received. Actual behaviour: NPE.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

unnecessary on this ticket.

### Notify maintainers


@notklea 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/531775
