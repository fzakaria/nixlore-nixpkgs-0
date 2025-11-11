From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: Webcam not starting
Date: Tue, 11 Nov 2025 09:25:42 +0000
Message-ID: <460617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460617
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

My external webcam (USB on dock station) )works fine with every other software on my computer. It also works fine if I make an "Element call" video call within Element-desktop. However, it doesn't start if I start a legacy type of video call.
It does work perfectly fine on Element-web though.
I tried to disconnect, wipe all config files (~/.config/Element) and then restart Element-desktop and reconnect, same thing.
On a legacy call, my external webcam (on my dock station) doesn't start.
Creating a Jitsi widget in the room and using it is fine but really not a pleasant solution though.
And Element call is not yet supported by all my pears and seems to require much more computing ressources.
I really was using Element for all my voip call and not having my webcam camera working is a very hard situation and it was working yesterday still.

The internal webcam of my laptop works fine on legacy call by the way. It is very strange. I can't see anything in console dev tools.

I first opened an issue on element-desktop repo, https://github.com/element-hq/element-desktop/issues/2680 , but they say they won't help as the nixos package isn't maintain by them : https://github.com/element-hq/element-desktop/issues/2680#issuecomment-3515649713

### Steps to reproduce

Start a legacy call with my computer on its dock station with my external webcam plugged in.
The camera isn't starting (Black screen and power LED of the camera remain off).

### Expected behaviour

The camera should start and display a screen

### Screenshots

https://github.com/user-attachments/assets/f3cf6a78-f20e-4eb5-baa3-2666e340f73b

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source'
install: cannot remove '/tmp/env-vars': Operation not permitted
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/thatoo/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/thatoo/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/thatoo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/thatoo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/thatoo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wij7b4h35a98p7glr0fia8ixw5yg5zf9-lix-2.93.0/share`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source`

### Notify maintainers

@Ma27 @fadenb @mguentner @D4ndellion @NickCao @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/460617
