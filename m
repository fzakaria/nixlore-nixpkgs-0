From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin (149.0): constantly crashing
Date: Mon, 06 Apr 2026 03:55:57 +0000
Message-ID: <507167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507167
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Firefox is constantly crashing for me when doing basic things like opening a new window, moving a window, making a playing video fullscreen, opening a game on steam in fullscreen. I'm loosing data like another issue i have written here.

### Steps to reproduce

One reliable way to reproduce it is

1. open https://www.reddit.com/r/PKMS/comments/1sctp20/obsidian_medical_school/
2. start the video
3. and making it fullscreen

### Expected behaviour

Software should not crash.

### Screenshots

https://github.com/user-attachments/assets/673f0e3b-883e-43cc-9161-e40b9daa063d

### Relevant log output
```console

```
### Additional context

This could be related to Pantheon Desktop, Wayland or Nvidia GPU.

https://crash-stats.mozilla.org/report/index/d39b5fe9-9a19-4fa1-ac4a-989940260406

`(pantheon) [destroyed object]: error 7: failed to import supplied dmabufs: One or more argument values are invalid.`

https://crash-stats.mozilla.org/report/index/6831c7aa-a569-465f-b5e8-da8200260406

`(pantheon) wp_linux_drm_syncobj_manager_v1#62: error 1: Failed to import DRM syncobj: Failed to import DRM syncobj`

https://crash-stats.mozilla.org/report/index/a659a6ee-67e6-44ed-b076-278510260403

`(pantheon) wl_display#1: error 1: invalid arguments for zwp_linux_buffer_params_v1#875.add`

https://crash-stats.mozilla.org/report/index/916b3c6a-ad01-4bad-a7aa-3d2dc0260330

`SIGSEGV / SEGV_MAPERR`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.8478.bcd464ccd2a1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"agenix, home-manager-25.11.tar.gz, nixos-25.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/fw9rhiia31gc5v2dnrb36bqfsiadkyr7-nixos-25.11/nixos`

### Notify maintainers

@taku0 @lovesegfault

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507167
