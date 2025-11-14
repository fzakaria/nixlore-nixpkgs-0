From: "xenicle" <xenicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Winboat: Fails to launch since electron update
Date: Fri, 14 Nov 2025 04:36:07 +0000
Message-ID: <461457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461457
X-GitHub-Login: xenicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Updated NixOs today and it seems that something broken Winboat app launch :
```
$ winboat
/nix/store/5bwl52c3cx1l7i-electron-unwrapped-38.6.0/libexec/electron/electron: symbol lookup error: /nix/store/18wva6q3dhvsa9-pango-1.57.0/lib/libpangoft2-1.0.so.0: undefined symbol: FcConfigSetDefaultSubstitute
```

### Steps to reproduce

Update last NixOs packages
Try to launch

### Expected behaviour

Winboat app launch

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"musnix, nixos-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source`


### Notify maintainers

@Rexcrazy804 
@ppom0 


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
GitHub: https://github.com/NixOS/nixpkgs/issues/461457
