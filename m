From: "eeveelution1313" <eeveelution1313@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bind: port being ignored
Date: Sun, 15 Feb 2026 00:52:21 +0000
Message-ID: <490547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490547
X-GitHub-Login: eeveelution1313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When trying to setup bind with a non standard port, the option is just ignored

### Steps to reproduce

Set services.bind.listenOnPort to anything, switch to that config, see that it's not set in the resulting bind config file

### Expected behaviour

Bind listens on different port

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Option was added in 454aecb8c6f9514066f814e0d9127640490f3256 and then 1020145d49afaccb4fc2ab99d3486503e1c97883 seems to have reverted part of the first commit

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.15.2) 2.33.1`
 - nixpkgs: `/nix/store/41mbr9yw4bw2byh4m0fj5k4kmmvbzkml-nixos-25.05.20250910.8cd5ce8/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490547
