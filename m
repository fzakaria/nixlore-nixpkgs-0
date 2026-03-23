From: "tajo48" <tajo48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing: Infinite Crash loop
Date: Mon, 23 Mar 2026 22:08:12 +0000
Message-ID: <502836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502836
X-GitHub-Login: tajo48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

https://github.com/syncthing/syncthing/issues/10611

### Steps to reproduce

enable Synchting -> it manages to survive up to first QUIC handshake

### Expected behaviour

It manages to survive past the first QUIC handshake 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This is the cause: https://github.com/quic-go/quic-go/pull/5462

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.19, NixOS, 26.05 (Yarara), 26.05.20260321.6c9a78c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/s7bvgynzfisna3jdq2cr4jx73xnhxs27-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/502836
