From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify_player: Unable to emit sound
Date: Tue, 18 Nov 2025 01:59:50 +0000
Message-ID: <462752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462752
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Unsure when this began as I don't use spotify_player on my desktop or laptop every time I update, but at some point spotify_player stopped being able to emit sound.

Firefox and Steam games can emit sound just fine. It says it is playing a song (or atleast thinks it is), but  nothing actually is output.

### Steps to reproduce

1. Download spotify_player
2. Login
3. Try to play a song

### Expected behaviour

Songs heard via my headphones

### Screenshots

spotify_player thinking it is playing:
https://github.com/user-attachments/assets/17faa3b5-8d53-4260-ac26-20665c4e8bec

Wiremix showing that nothing is even being emitted by the application itself
https://github.com/user-attachments/assets/1d971ec3-65fc-4cfe-bd77-f1a8ae548bba

### Relevant log output
```console
Poked around and didn't see any relevant logs
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/rsmyth/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/rsmyth/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/rsmyth/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/rsmyth/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/d9d2r215np2vpii8nyc9px0g878a5g4v-lix-2.94.0-pre-20251018_6e2edbff930d/share`
 - nixpkgs: `/nix/store/rszjv6p6ljig777g7zaf1ii3wcb0q0w4-source`

### Notify maintainers

@dit7ya  @xyven1 @71zenith @caperren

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462752
