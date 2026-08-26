From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchutils: editdiff and others have unpatched shebangs
Date: Wed, 26 Aug 2026 18:18:47 +0000
Message-ID: <556799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556799
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Some of the scripts in the patchutils packages don't have appropriate shebangs, leading to errors like "/bin/bash: bad interpreter: No such file or directory"

### Steps to reproduce

```
$ nix shell nixpkgs#patchutils --command editdiff 
/nix/store/n188dds6al07szsv5d6nyir1rv876x4q-patchutils-0.3.4/bin/editdiff: /nix/store/n188dds6al07szsv5d6nyir1rv876x4q-patchutils-0.3.4/bin/.editdiff-wrapped: /bin/bash: bad interpreter: No such file or directory
```

### Expected behaviour

The tools run, or at least fail with a useful error.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.41, NixOS, 26.11 (Zokor), 26.11.20260822.2c423e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/6z7xnswwnq9dw8vvi7gb9cj3szdgasf6-source`

### Notify maintainers

@Artturin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/556799
