From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-networkd: Allow three value variant in ipv6AcceptRAConfig.RouteMetric option
Date: Sat, 25 Apr 2026 06:02:12 +0000
Message-ID: <513277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513277
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The three value variants cannot be set anymore:

https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#RouteMetric=3

### Steps to reproduce

`systemd.network.networks."some net".ipv6AcceptRAConfig.RouteMetric = "512:1024:2048";`

Fails on assertions

### Expected behaviour

This configuration should be accepted.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

#507540 Already implements a fix

Ideally this would be merged or another fix before the next release.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wvvqx2r8yn69wzafxmcdavjyixl2fnvw-source`

### Notify maintainers

@NixOS/systemd 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/513277
