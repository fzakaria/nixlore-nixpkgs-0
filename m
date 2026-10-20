From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darktable: Fail to launch on version in nixpkgs unstable
Date: Tue, 20 Oct 2026 17:59:24 +0000
Message-ID: <576492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576492
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Upon switching Darktable from Nixpkgs Stable to Unstable, it fails to launch. It displays the splash screen for a second and then dumps the following to the console:

```
ERROR: something wrong with flag 'flagfile' in file '/build/source/src/gflags.cc'.  One possibility: file '/build/source/src/gflags.cc' is being linked both statically and dynamically into this executable.
```

### Steps to reproduce

1. Install darktable from Nixpkgs stable
2. Launch and notice no errors
3. Install Darktable from Nixpkgs unstable
4. Launch and notice the programme does not launch with the aforementioned error

### Minimal reproducer

```nix

```

### Expected behaviour

Darktable should launch correctly with no errors

### Screenshots

_No response_

### Relevant log output

```console
ERROR: something wrong with flag 'flagfile' in file '/build/source/src/gflags.cc'.  One possibility: file '/build/source/src/gflags.cc' is being linked both statically and dynamically into this executable.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.20261018.8ce7336`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/jp4c6jcd6sr11az6r2754d2ycify5ph1-source`

### Notify maintainers

@flosse @mrVanDalo @paperdigits @freyacodes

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576492
