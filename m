From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: typstPackages.meander: Does not have hy-dro-gen dependency
Date: Tue, 07 Apr 2026 18:36:58 +0000
Message-ID: <507682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507682
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Meander should have a dependency on hy-dro-gen:
https://github.com/Vanille-N/meander.typ/blob/691b30ea329a9564b418973788eb3a967e2bdc93/src/bisect.typ#L163

### Steps to reproduce

Try to use meander within the sandbox. Fails with "error: failed to download package"

### Expected behaviour

Should be listed in `typstDeps`

### Screenshots

https://github.com/user-attachments/assets/9696e2f3-db76-4e68-812c-0656bcbf02c3

### Relevant log output
```console

```
### Additional context

I may fix this, but I'm writing it down now before I forget about it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 26.05 (Yarara), 26.05pre972949.6201e203d095`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rsmyth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rsmyth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rsmyth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rsmyth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p84k0n7wnak8cndji7fr52irh9gnmsgp-lix-2.96.0-pre-20260317_96db7c79cf2a/share`
 - nixpkgs: `/etc/nixos/nixpkgs`

### Notify maintainers

@cherrypiejam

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507682
