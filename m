From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inetutils: build failure
Date: Mon, 09 Feb 2026 10:38:52 +0000
Message-ID: <488689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488689
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The inetutils package encounters a build failure since 2026-02-08. This is also reproduced on [Hydra](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-25.11-darwin#tabs-jobs), see this build: https://hydra.nixos.org/build/321176066

### Steps to reproduce

Build inetutils 2.7 from the latest nixpkgs 25.11 release.

### Expected behaviour

inetutils builds successfully

### Screenshots

_No response_

### Relevant log output

```console
Log output is the same as in Hydra: https://cache.nixos.org/log/dsq2qkgpgq6nysisychilwx9gwpcg1i1-inetutils-2.7.drv
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/99f9ksfwybf3naavcfs42wjyssqiliq5-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@matthewbauer 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488689
