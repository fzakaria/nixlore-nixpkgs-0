From: "shyuen" <shyuen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mindustry or mindustry-wayland: no sound
Date: Wed, 06 Aug 2025 20:06:39 +0000
Message-ID: <431572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431572
X-GitHub-Login: shyuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Mindustry (both both `mindustry` and  `mindustry-wayland`) outputs no sound on my system and I'm able to confirm that other applications output sound normally.

https://github.com/user-attachments/assets/5f78108a-1fd8-4b5d-aeaa-98c2ec4a3421

From the image, the `java - miniaudi0` is from Mindustry running.  You can also see Chromium which has a more saturated blue color fill up the bar depending on the sound output volume.  Mindustry doesn't ever show any output in its bar.

I'm currently using KDE with a wayland session and running in the nixos-unstable branch.

I have the following configuration related to sound:
```
services.pulseaudio.enable = false;

pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
};
```
### Steps to reproduce

Open the game and it runs with no sound.

### Expected behaviour

Expected sound when the game is running.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250803.5b09dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(shyuen): `"nixos"`
 - channels(root): `"home-manager, nixos-24.05, nixpkgs"`
 - nixpkgs: `/nix/store/4danq4f7rxpsax7bx18709c533v9krii-source`

### Notify maintainers

Scott Worley <scottworley@scottworley.com>
Francesco Gazzetta <fgaz@fgaz.me>
Konstantin <anisimovkosta19@gmail.com>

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
GitHub: https://github.com/NixOS/nixpkgs/issues/431572
