From: "Re4mstr" <Re4mstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: faugus-launcher: Missing pciutils
Date: Wed, 28 Oct 2026 13:09:18 +0000
Message-ID: <580045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580045
X-GitHub-Login: Re4mstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Without pciutils in systempkgs, the new dropdown in faugus show PCIe addresses, instead of GPU labels.

### Steps to reproduce

Remove or run faugus-launcher without available pciutils package on unstable.
Options -> GPU dropdown

### Minimal reproducer
```nix

```
### Expected behaviour

The dropdown should show the names of the GPU

### Screenshots

https://github.com/user-attachments/assets/773e0b06-6e2f-43e6-b7d7-9e8602c6e7e6

### Relevant log output
```console

```
### Additional context

[github comment from faugus](https://github.com/Faugus/faugus-launcher/issues/1061#issuecomment-6468925851)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261027.31ecbac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/sxb2ijsbdhi8s1lvc6ph692nm84vms3y-source`

### Notify maintainers

@RoGreat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/580045
