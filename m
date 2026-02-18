From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixos-install-tools.passthru.tests.nixos-install-help
Date: Wed, 18 Feb 2026 15:23:15 +0000
Message-ID: <491791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491791
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/a82ccc39b39b621151d6732718e3e250109076fa#legacyPackages.x86_64-linux.nixos-install-tools.passthru.tests.nixos-install-help`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
$ nix log /nix/store/337ssfnz1gqwwys9r4060c6fs1sgm0ii-test-nixos-install-help.drv
troff:<standard input>:22: warning [p 1, 1.7i]: cannot adjust line
```
### Additional context

I *think* Hydra doesn't attempt to build this package, but I'm not certain. I couldn't find it manually browsing the build results, and the search function was getting 500 errors for me.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491791
