From: "GodTamIt" <GodTamIt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webull-desktop: .desktop entry not being picked up
Date: Wed, 28 Jan 2026 13:27:07 +0000
Message-ID: <484730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484730
X-GitHub-Login: GodTamIt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The installation of the `webull-desktop` package works (and exists on the system) but launchers aren't able to see its desktop entry.

### Steps to reproduce

1. Add `webull-desktop` to packages. For me, it was home packages.
2. Try to find `webull-desktop` via launcher to no avail.
3. Also try `echo $XDG_DATA_DIRS | tr ':' '\n' | xargs -I{} find {} -name "*webull*" 2>/dev/null` with no results

### Expected behaviour

The entry should be seen inside `XDG_DATA_DIRS`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/0i1b8af3xxds0bj19wwmx951byj3qnrs-source`

### Notify maintainers

@fauxmight 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484730
