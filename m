From: "defini-tiv" <defini-tiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openshot-qt: depends on (insecure) "qtwebengine-5.15.19", inhibits upgrade to 25.11
Date: Sun, 30 Nov 2025 21:38:25 +0000
Message-ID: <466670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466670
X-GitHub-Login: defini-tiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When upgrading from 25.05. to 25.11 with this package:
`error: Package ‘qtwebengine-5.15.19’ in (...) is marked as insecure, refusing to evaluate.`

Its not mentioned that openshot is the problem, which might confuse and frustrate people...

### Steps to reproduce

upgrading from 25.05. to 25.11

### Expected behaviour

not prohibit the upgrade or give clear information about this package beeing the problem

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.612.d542db745310`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(ford): `"nixos-23.05, nixos-unstable"`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/f3qxxqkp3z2nbr2r16gdw95ynaqla7zn-nixos-25.11/nixos
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/466670
