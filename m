From: "jailedfish" <jailedfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.gtk4-desktop-icons-ng-ding: cannot run apps without execute bit on .desktop
Date: Thu, 06 Nov 2025 22:47:46 +0000
Message-ID: <459293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459293
X-GitHub-Login: jailedfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I made symlink /run/current-system/sw/share/applications/somefile.desktop -> ~/Desktop/somefile.desktop
When I double click to app it throws errors with permissions, which says make entry executable. But it cannot be made 'cause .desktop refers read-only to /nix/store.

### Steps to reproduce

1. install package
2. Enable extension
3. ln -s /run/current-system/sw/share/applications/somefile.desktop -> ~/Desktop/somefile.desktop

### Expected behaviour

Just work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```sh
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.05 (Warbler), 25.05.811874.daf6dc47aa4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/93d27xwd7pmgxwbs88b4ghnyzxv2l7wc-nixos-25.05.811874.daf6dc47aa4b/nixos`
```

### Notify maintainers

@honnip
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
GitHub: https://github.com/NixOS/nixpkgs/issues/459293
