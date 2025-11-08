From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kiro: fails to launch
Date: Sat, 08 Nov 2025 17:39:17 +0000
Message-ID: <459817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459817
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I can't launch kiro application due to "permission denied" error.

### Steps to reproduce

1. Install package via `environment.systemPackages` or vscode module.
2. Launch from terminal (`kiro` or `kiro %F`).

### Expected behaviour

Package launches correctly via cli or desktop launcher

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/9kyhgxpkkjr9qbchhg0xqvryrlwz8jy0-kiro-0.4.0/bin/.kiro-wrapped: line 63: /nix/store/9kyhgxpkkjr9qbchhg0xqvryrlwz8jy0-kiro-0.4.0/lib/kiro/kiro: Permission denied
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251107.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.12.2) 2.32.2`
 - nixpkgs: `/nix/store/n3y1agsxk00472a1f0jwyp9jmzpy7xl8-source`

### Notify maintainers

@Vuks69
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
GitHub: https://github.com/NixOS/nixpkgs/issues/459817
