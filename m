From: "TheSunCat" <TheSunCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nheko: unusably slow scrolling
Date: Tue, 06 Oct 2026 14:39:39 +0000
Message-ID: <570910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570910
X-GitHub-Login: TheSunCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When using nheko with a mouse that provides high-resolution scroll events, scrolling is extremely slow (100x slower than expected). This issue is known upstream, but there doesn't appear to be a fix for it: https://github.com/Nheko-Reborn/nheko/issues/1819

There is an available workaround pull request: https://github.com/Nheko-Reborn/nheko/pull/1838
This is packaged in Archlinux as `nheko-scrollfix`. It might make sense to package this in nixpkgs as well, as it doesn't appear a proper fix will land downstream anytime soon.

### Steps to reproduce

1. Launch nheko
2. Scroll any view using a trackpad or a mouse that provides high-resolution scrolling

### Expected behaviour

Scrolling is normal

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (18.7 KiB download, 60.0 KiB unpacked):
  /nix/store/rplwbx3hgs4wzc9hcs6r3cgp9r048fgl-stdenv-linux
copying path '/nix/store/rplwbx3hgs4wzc9hcs6r3cgp9r048fgl-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261005.494ce7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/pgp7knjgswsdv1mzgdhx21v8zmdkbisy-source`

### Notify maintainers

@fpletz @rebmit @rnhmjoj 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/570910
