From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cosmic-comp: incorrect version reported
Date: Wed, 01 Apr 2026 18:43:00 +0000
Message-ID: <505768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505768
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

This is a relatively minor bug, but the version reported by `cosmic-comp --version` is incorrect.

### Steps to reproduce

~ via  
❯ cosmic-comp --version
cosmic-comp 1.0.0 (git commit unknown)

~ via  
❯ which cosmic-comp 
/run/current-system/sw/bin/cosmic-comp

~ via  
❯ ls -la /run/current-system/sw/bin/cosmic-comp
lrwxrwxrwx 1 root root 77 Dec 31  1969 /run/current-system/sw/bin/cosmic-comp -> /nix/store/pww8rcl9kqp5xqc3cmbqqvni4glyapbj-cosmic-comp-1.0.8/bin/cosmic-comp

### Expected behaviour

`cosmic-comp` should report version 1.0.8

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.112-rt63, NixOwOS, 26.05 (Yarara), 26.05.20260328.8110df5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.4`
 - nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`

### Notify maintainers

@NixOS/cosmic 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505768
