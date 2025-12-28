From: "rnope-idk-how-to-code" <rnope-idk-how-to-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amnezia-vpn: fails to connect using subscription keys and configuration files
Date: Sun, 28 Dec 2025 08:45:54 +0000
Message-ID: <474746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474746
X-GitHub-Login: rnope-idk-how-to-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Recently I've been having problems with VPN client, I'm unable to
connect using config files or keys for subscriptions (free version or premium version).
In previous versions, I've been unable to use keys for premium version so
I used configuration files (files with connection settings), now this workaround doesn't work.
When trying to connect to either Amnezia Free or Premium, it says
"ErrorCode: 1103. Server response timeout on api request".

When trying to use config files it says "connected" but nothing loads

### Steps to reproduce

Using NixOS 25.11 with GNOME 49.2 install amnezia vpn using option "programs.amnezia-vpn.enable = true" and rebuild
Open client and press connect

### Expected behaviour

VPN connects and works

### Screenshots

https://github.com/user-attachments/assets/3e593dec-207a-4afa-b871-02ca4a415672

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.2222.b3aad468604d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/4xww7x3l7dzya7njihy7bxcfbrsl113p-nixos-25.11/nixos`

### Notify maintainers

@sund3RRR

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474746
