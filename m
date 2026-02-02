From: "ckiyme" <ckiyme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freetube: Freetube exports empty subscriptions
Date: Mon, 02 Feb 2026 21:53:18 +0000
Message-ID: <486389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486389
X-GitHub-Login: ckiyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Exporting subscriptions export an empty file.

### Steps to reproduce

1. Go to Settings
1. Go to Data
1. Click Export Subscriptions
1. Choose any format
1. The app exports an empty 0B file.

### Expected behaviour

Export a file populated with subscriptions in the format chosen.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 26.05 (Yarara), 26.05.20260130.62c8382`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/cherub/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/cherub/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/cherub/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/cherub/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ns9ird7j1kbvjlz2fv2xsrkk8n9y0dsi-lix-2.93.3/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/9ddbmv9s0h6092m1fi85rv2vv32165lp-source`
```

### Notify maintainers

@ryneeverett @cyclic-pentane @ryand56 @SigmaSquadron @ddogfoodd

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486389
