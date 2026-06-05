From: "seriouscoder43" <seriouscoder43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seaweedfs: outdated buggy version consumes way too much CPU
Date: Fri, 05 Jun 2026 07:26:54 +0000
Message-ID: <528256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528256
X-GitHub-Login: seriouscoder43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

There are bugs in seaweedfs introduced somewhere between 3.97 and 4.19 causing abnormally high CPU usage:
1. Idle consumes at least 50% CPU, when 3.97 at nixpkgs a672be65651c80d3f592a89b3945466584a22069 version uses 0.5
2.  Regular workload use at least 5x the CPU of the older version in exactly same setup

Current nixpkgs seaweedfs is unusable for me. It looks like this PR fixed those https://github.com/seaweedfs/seaweedfs/pull/9039. Pls bump

### Steps to reproduce

-

### Expected behaviour

Regular CPU usage

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`


### Notify maintainers

@azahi @cmacrae @wozeparrot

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528256
