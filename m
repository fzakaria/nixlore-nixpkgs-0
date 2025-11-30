From: "blurgyy" <blurgyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: markdown is rendered as plain text
Date: Sun, 30 Nov 2025 03:19:54 +0000
Message-ID: <466468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466468
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The opencode in nixpkgs renders markdown as plain text, but the same version downloaded from https://github.com/sst/opencode/releases is fine.

### Steps to reproduce

`nix run nixpkgs/c507e053a25734117e9a79cc8d34b0626110f480#opencode`

Select any model and instruct it to write some sample messages in markdown.

### Expected behaviour

opencode packaged by nixpkgs should be able to render markdown like the offical release does.

### Screenshots

opencode from nixpkgs: https://github.com/user-attachments/assets/5f142691-07ae-4970-aa19-329d6d2799aa

opencode downloaded from sst/opencode: https://github.com/user-attachments/assets/181a0843-688b-4409-b1f8-908dd91e4887

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251121.2ac8b8e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rqigshwjn8kaj3g472gv0jk99xw85m40-source`

### Notify maintainers

Looks like opencode does not have a maintainer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466468
