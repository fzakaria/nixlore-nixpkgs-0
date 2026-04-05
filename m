From: "Samoonfire" <Samoonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-authenticator: application hangs when attempting to link proton account.
Date: Sun, 05 Apr 2026 21:21:52 +0000
Message-ID: <507072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507072
X-GitHub-Login: Samoonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

proton-authenticator launches fine when launching via the below command as I have an Nvidia card:
`WEBKIT_DISABLE_DMABUF_RENDERER=1 proton-authenticator`
When I try and link my proton account I get to the point where i enter my TOTP code and once I enter that it just hangs, no obvious error code in the terminal.
Interestingly this works fine on a secondary device running the same version of nix, suggesting it could be hardware related?

### Steps to reproduce

1. Run proton-authenticator via WEBKIT_DISABLE_DMABUF_RENDERER=1 proton-authenticator
2. Attempt to link proton account to sync codes, using TOTP from Android proton authenticator app.

### Expected behaviour

TOTP Code is accepted and sync codes appear.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.8478.bcd464ccd2a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/fw9rhiia31gc5v2dnrb36bqfsiadkyr7-nixos-25.11/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507072
