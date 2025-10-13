From: "alicebob" <alicebob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: victoriametrics: nixos-25.05-small and nixos-25.05 diverge
Date: Mon, 13 Oct 2025 13:06:43 +0000
Message-ID: <451670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451670
X-GitHub-Login: alicebob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

nixos-25.05-small has victoria metrics version 1.127.0, while the main 25.05 has 1.119.0. It also seems to have the version where the `victorialogs` package is split out from the `victoriametrics` package. I expect -small and the normal one to be more similar, or is that mistaken?


### Steps to reproduce

Compare:

https://github.com/NixOS/nixpkgs/commits/nixos-25.05-small/pkgs/by-name/vi/victoriametrics/package.nix

https://github.com/NixOS/nixpkgs/commits/nixos-25.05/pkgs/by-name/vi/victoriametrics/package.nix

### Expected behaviour

that -small has the same version as main

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
[root@myserver:~]# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.05 (Warbler), 25.05.810807.06b2985f0cc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/wgarwr2y1718k6vn82jw5jnh98h895j6-nixos-25.05/nixos`
```

### Notify maintainers

@yorickvP @ivan @leona-ya @Shawn8901 @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/451670
