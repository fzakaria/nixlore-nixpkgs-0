From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shikane: No man pages
Date: Tue, 25 Nov 2025 23:57:50 +0000
Message-ID: <465095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465095
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The shikane package does not seem to provide [the man pages](https://gitlab.com/w0lff/shikane/-/tree/master/docs) from upstream:
- `shikane(1)`
- `shikane(5)`
- `shikanectl(1)`

### Steps to reproduce

1. Add `shikane` to `environment.systemPackages`
2. 
```
$ man -k shikane
shikane: nothing appropriate.
```

### Expected behaviour

`man 5 shikane` should show the man page (and the other two pages should also be available).

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

`fd shikane /run/current-system/sw/share/man/` finds nothing. I have other man pages from other packages in my environment.systemPackages and they work fine.

### System metadata

I'm using flakes and my nixpkgs revision is 89c2b2330e7

```
$ nix shell nixpkgs#nix-info --command nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/f640ps0hcp7w5jzg18djf8gdhl6r2rnl-source`
```

### Notify maintainers

@MichaelPachec0 
@natsukium 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465095
