From: "h4rldev" <h4rldev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ckdl v1.0: linking issues.
Date: Sat, 14 Feb 2026 17:26:39 +0000
Message-ID: <490450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490450
X-GitHub-Login: h4rldev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

ckdl on nixpkgs fails to link on -lkdl due to missing symbols.

### Steps to reproduce

1. Use the ckdl package in a c file.
2. try to link with -lkdl
3. find linking failure

### Expected behaviour

Successful linking to actually be able to use the library.

### Screenshots

https://github.com/user-attachments/assets/4d4cbf3b-7349-49c1-a96a-c8bc2cd95c60

### Relevant log output
```console

```
### Additional context

the issue was mentioned upstream here: https://github.com/tjol/ckdl/issues/15, and was promptly fixed later on.

The problem being is that the nixpkgs version depend on the 1.0 tag, and the v1.0 tag doesnt include the fix, keeping the linking issue alive.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490450
