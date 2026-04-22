From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst_all_1.gst-plugins-bad: not built with separateDebugInfo
Date: Wed, 22 Apr 2026 15:41:35 +0000
Message-ID: <512439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512439
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Some gstreamer plugins, e.g. gst-plugins-bad aren't built with debugging symbols.

The gstreamer core itself is: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/gstreamer/core/default.nix#L51

### Steps to reproduce

Build the package

### Expected behaviour

Debug symbols, rebuilding like the manual https://nixos.org/manual/nixpkgs/stable/#stdenv-separateDebugInfo suggests takes a long time for these packages.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`

### Notify maintainers

@ttuegel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/512439
