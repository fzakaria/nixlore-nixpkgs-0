From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia: System no longer boots after update, missing kernel modules
Date: Mon, 22 Sep 2025 00:02:50 +0000
Message-ID: <445092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445092
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The system no longer boots
Shows the error in the picture when I reboot my system after updating to nixpkgs
```
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/12bd230118a1901a4a5d393f9f56b6ad7e571d01?narHash=sha256-aBGl3XEOsjWw6W3AHiKibN7FeoG73dutQQEqnd/etR8%3D' (2025-09-19)
  → 'github:nixos/nixpkgs/9d8c0d262306c08ec4b0def2f33fdd1e3f8b095d?narHash=sha256-GUIbG3Kr%2BlxDbTliZgmx3mvSXq8N/uSenaqG0Xzf6EE%3D' (2025-09-21)
```

### Steps to reproduce

1. Update flake.lock to NixOS/nixpkgs@9d8c0d262306c08ec4b0def2f33fdd1e3f8b095d
2. Enable nvidia driver
3. Rebuild system
4. Reboot

### Expected behaviour

The system should just boot

### Screenshots

![Image](https://github.com/user-attachments/assets/11f51874-48cd-4514-b5f6-4af1ad9cfab2)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

Since the system couldnt boot, I couldn't get the nix info for the build, but this is the current one before me updating the flake
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11.20250919.12bd230`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/6s51m4zifs7gi1v7yqhsmgj45k5nvna2-source`



### Notify maintainers

@WilliButz @gbtb @anthonyroussel @moni-dz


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
GitHub: https://github.com/NixOS/nixpkgs/issues/445092
