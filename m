From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden-cli: raising awareness of 2026.4.0 compromise (not in nixpkgs)
Date: Thu, 23 Apr 2026 14:56:45 +0000
Message-ID: <512804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512804
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Hello,

I'm opening this issue just to raise awareness of the `2026.4.0` release of `@bitwarden/cli` which was compromised.

https://socket.dev/npm/package/@bitwarden/cli/overview/2026.4.0

From looking at current master and a blame I can see we're on `2026.3.0` and haven't updated past that or reverted back from `2026.4.0` to `2026.3.0` which is great.

I've not found an update PR to comment on and `2026.4.0` appears to have been removed with `2026.4.1` just being raised in the last 10 mins (a re-release of `2026.3.0` just to get people moved off any bad `2026.4.0` release) we should only see updates go to that safe version.

### Steps to reproduce

None

### Expected behaviour

None

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

None

### Notify maintainers

@xiaoxiangmoe @dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512804
