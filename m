From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bambu-studio: crash when dragging .stl onto plate (hyprland)
Date: Wed, 03 Jun 2026 18:10:46 +0000
Message-ID: <527678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527678
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When I try to drag a .stl or .svg file onto the plate, the program first hangs, then crashes in ~10 seconds. If I use the button to add the file, everything works fine

### Steps to reproduce

1. Open  bambu-studio
2. Drag any file onto the plate

### Expected behaviour

The file appears on the plate

### Screenshots

_No response_

### Relevant log output

```console
❯  bambu-studio                                on  master [!] took 7s330ms 󱎫 at 21:08 󰃰 
[2026-06-03 21:08:49.702820] [0x00007b38540fe9c0] [trace]   Initializing StaticPrintConfigs

(bambu-studio:41665): Gtk-WARNING **: 21:08:50.173: Theme parsing error: gtk.css:1048:16: 'border-spacing' is not a valid property name

(bambu-studio:41665): Gtk-CRITICAL **: 21:08:52.475: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:41665): Gtk-CRITICAL **: 21:08:52.480: gtk_window_resize: assertion 'width > 0' failed

(bambu-studio:41665): Gtk-CRITICAL **: 21:08:52.480: gtk_window_resize: assertion 'width > 0' failed
1. lo    : 127.0.0.1
2. eno1  : 192.168.0.106
3. docker0: 10.10.0.1
4. amn0  : 10.8.1.4

use_count = 4
[1]    41665 segmentation fault (core dumped)  bambu-studio
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@zhaofengli @dsluijk @MiniHarinn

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527678
