From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions.redhat.ansible: depends on ms-python.vscode-python-envs which is not available in nixpkgs
Date: Sat, 16 May 2026 13:27:56 +0000
Message-ID: <520917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520917
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The VS Code extension `redhat.ansible` now depends on the `ms-python.vscode-python-envs` extension which is not available in nixpkgs, hence making the Ansible extension unusable to users wanting all extensions to be loaded from nixpkgs.

### Steps to reproduce

- install `redhat.ansible` extension, e.g. as shown here: https://github.com/Zocker1999NET/server/commit/65f75355573756c463e31ce8a8dc65b35036580d
- start VSCode / VSCodium
- see notification

### Expected behaviour

Also having `ms-python.vscode-python-envs` available via nixpkgs.

And maybe an indication somehow that another extension is required for `redhat.ansible`, if that is possible (through this could be something that could be implemented in home-manager instead).

### Screenshots

https://github.com/user-attachments/assets/cbd35b2b-b2e4-45c3-a214-737e7a5c46ae

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.20260510.8fd9daa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/43jk2n1njqk5hqb043r6rhjriav6fyb2-source`

### Notify maintainers

@TheMaxMur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/520917
