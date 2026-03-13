From: "Quincunx271" <Quincunx271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: `list-generations -p <profile>` does not work
Date: Fri, 13 Mar 2026 05:45:14 +0000
Message-ID: <499476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499476
X-GitHub-Login: Quincunx271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Given a profile "test", `nixos-rebuild list-generations -p test` is empty.

But if I use the `nixos-rebuild` package, it lists generations, just not if I use `nixos-rebuild-ng`.

### Steps to reproduce

```
$ sudo nixos-rebuild boot -p test
$ nixos-rebuild list-generations
# (lists the main profile's generations)
$ nixos-rebuild list-generations -p test
$
```

### Expected behaviour

It should list the generations of the profile (see also `ls -l /nix/var/nix/profiles/system-profiles/`)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I use an alternate profile `-p test` with `nixos-rebuild` to ensure I always have a bootable system. I got tripped up because this feature went away at some point.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.20260311.0590cd3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ds2x1l37fidk2b65c4cwg77vp976fbd4-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/499476
