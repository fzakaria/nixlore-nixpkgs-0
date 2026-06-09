From: "fboundp" <fboundp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s6: s6-log: fatal: unable to iopause: Invalid argument (macOS)
Date: Tue, 09 Jun 2026 14:09:30 +0000
Message-ID: <529958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529958
X-GitHub-Login: fboundp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The update 2.14.0.1 -> 2.15.0.0 broke `s6-log`, at least on macOS. It exits immediately with “unable to iopause: invalid argument”.


### Steps to reproduce


```
% nix shell 'nixpkgs/471086481a99836216e11e92991fdd7ec1d5a5f0#s6' --command sh -c 'mkdir -p /tmp/log-test && echo OK | s6-log t /tmp/log-test'
% nix shell 'nixpkgs/baeb831e165a8a910ee8cde3223d1a500ebd0679#s6' --command sh -c 'mkdir -p /tmp/log-test && echo OK | s6-log t /tmp/log-test'
s6-log: fatal: unable to iopause: Invalid argument
```

### Expected behaviour

`s6-log` logs stuff

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/snzg7swkp0vsd2qch9izsbmxnyb13ca0-source`


### Notify maintainers

@pmahoney @alyssais @Profpatsch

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529958
