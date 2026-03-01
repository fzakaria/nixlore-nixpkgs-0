From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: noto-fonts-subset, due to libreoffice
Date: Sun, 01 Mar 2026 22:39:08 +0000
Message-ID: <495635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495635
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

using `pkgs.libreoffice` I get a build error since latest unstable.

using `pkgs.libreoffice-fresh` instead fixes the problem so I'm pretty sure the crash happens on line 194 of `pkgs/applications/office/libreoffice/default.nix`, but I'm not sure how to fix it.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset
       Last 2 log lines:
       > cp: missing destination file operand after '/nix/store/hn67b6y8yyznqr5kric02qnji8crppzv-noto-fonts-subset/share/fonts/noto/'
       > Try 'cp --help' for more information.
       For full logs, run:
         nix log /nix/store/b6zwm1i9r6m1lh23p7a8jp1vmm4rydkx-noto-fonts-subset.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05.20260301.e8d8ab3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/96img1hg34wdyrd8a3i9qb1xyx41az5v-source`

### Notify maintainers

@raskin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495635
