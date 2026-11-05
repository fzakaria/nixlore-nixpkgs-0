From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: 2.2.5 fails to build
Date: Thu, 05 Nov 2026 21:49:04 +0000
Message-ID: <583797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583797
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

NixOS:

```
         specified: sha256-xfOVcw1+waLVNhFDwzOtzxrUSQEogvn88YomydOlhwc=
            got:    sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=
error: Cannot build '/nix/store/3yj9jzx7j7rgphgw3vfgb4llhiv8i5yc-opencode-2.2.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lill1ifri3qm4dr928zw1gc3rwh7v8hz-opencode-2.2.5
```

macOS:

```
error: hash mismatch in fixed-output derivation '/nix/store/binknfnrq9y1fp0sswd0sk8xla77ff4f-opencode-node_modules-2.2.5.drv':
         specified: sha256-xfOVcw1+waLVNhFDwzOtzxrUSQEogvn88YomydOlhwc=
            got:    sha256-dIveiaiPFGSItwLyeMuPDxTE9gpvvnlTCB/+nG24qCc=
error: Cannot build '/nix/store/z4fx228m0vsh1kbj7jf51wlfspbgcjwc-opencode-2.2.5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2r456qyvl67zk7qzprys54x6s6l9l4z2-opencode-2.2.5
```

### Steps to reproduce

`nix build nixpkgs#opencode`

### Minimal reproducer

```nix

```

### Expected behaviour

Build succeds. 

opencode 2.2.5 from https://github.com/numtide/llm-agents.nix (not connected to nixpkgs of cource) works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.22.3) 2.35.2`
 - nixpkgs: `/nix/store/6nwzgfvznah5rg192x0hnl5ykchdgi59-source`
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20261104.13e5376`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-25.05, nixos-wsl"`
 - nixpkgs: `/nix/store/v51m883nd2c5r8f59z5j82cf82ps34j6-source`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/583797
