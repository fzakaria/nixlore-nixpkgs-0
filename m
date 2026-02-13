From: "MrSn0wy" <MrSn0wy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tauon: missing lrclib-solver
Date: Fri, 13 Feb 2026 14:22:42 +0000
Message-ID: <490125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490125
X-GitHub-Login: MrSn0wy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When in the lyric edit view, you can [right click to upload a lyric to lrclib](https://tauonmusicbox.rocks/manual/lyrics-editor/#uploading), however when pressing it I get the following error:
```
the following file is missing:
/nix/store/xxx-tauon-8.2.2/lib/python3.13/site-packages/tauon/lrclib-solver
```
I tried to see if this dependency was in nixpkgs, but it doesn't seem it is...

### Steps to reproduce

1. Go to a song in your library
2. On the right side where the cover art is, right click and go to lyrics editor.
3. Modify and save lyrics :P
4. Right click on lyrics and do "Upload to LRCLIB".

https://tauonmusicbox.rocks/manual/lyrics-editor/#uploading
Here is the official documentation on this feature.

### Expected behaviour

The lyric would get uploaded to lrclib

### Screenshots

https://github.com/user-attachments/assets/7d60fec7-aafc-43fb-a314-8b65eeba344c

### Relevant log output
```console
15:12:14 [DEBUG] Starting new HTTPS connection (1): lrclib.net:443
15:12:19 [DEBUG] https://lrclib.net:443 "POST /api/request-challenge HTTP/1.1" 200 121
15:12:19 [ INFO  ] LRCLIB upload: step 1 (of 3) complete
15:12:19 [ ERROR ] Message: Something went wrong The following file is missing: /nix/store/9vxnyba4awxmxzflcxaiin2ilhcjiflh-tauon-8.2.2/lib/python3.13/site-packages/tauon/lrclib-solver
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8-lqx1, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /mnt/SnowData/snowy/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/mnt/SnowData/snowy/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/mnt/SnowData/snowy/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/mnt/SnowData/snowy/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/snowy/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0rg35jcbwjcim8di5d97fqvxa3mzjcqp-lix-2.95.0-pre-20260103_d387c9113c73/share`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

@jansol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490125
