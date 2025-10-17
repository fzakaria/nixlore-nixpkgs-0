From: "reilandeubank" <reilandeubank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: Application crashes when an image is received in the chat
Date: Fri, 17 Oct 2025 00:37:57 +0000
Message-ID: <452768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452768
X-GitHub-Login: reilandeubank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

While using the zoom client normally in a meeting, other users sending an image in the chat causes the application to briefly freeze and then crash entirely.

### Steps to reproduce

1. Join zoom meeting with multiple users
2. Receive image in the chat from another user

### Expected behaviour

The  app should not crash and should display the image in the chat

### Screenshots

A normal image shows fine in the web client, but crashes the x86 Linux client
https://github.com/user-attachments/assets/d98533fe-e28d-4800-827e-1aa9241921fa

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20251012.cf3f5c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/la80d03vcf555bkcjp84cij5c4i63m5n-source`

### Notify maintainers

@philiptaron @ryan4yin @Yarny0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452768
