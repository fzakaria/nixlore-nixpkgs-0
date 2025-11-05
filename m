From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: laggy interaction
Date: Wed, 05 Nov 2025 19:41:00 +0000
Message-ID: <458911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458911
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When running ssh interactively, the session behaves very strangely laggy. Running commands works fine.

OpenSSH_10.1p1, OpenSSL 3.6.0 1 Oct 2025

### Steps to reproduce

ssh to anywhere

### Expected behaviour

should be smooth

### Screenshots

_No response_

### Relevant log output

```console
OpenSSH_10.1p1, OpenSSL 3.6.0 1 Oct 2025
```

### Additional context

changing the cypher or compression doesn't make a difference.

Version 10.0p2 works fine

I just noticed that 10.2 exists, and that works fine too, so maybe it should be made the default?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.5, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0pre20251104_3ed42cd`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`

### Notify maintainers

@philiptaron 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458911
