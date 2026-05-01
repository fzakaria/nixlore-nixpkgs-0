From: "adam-tj" <adam-tj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trgui-ng: Slow and not functional
Date: Fri, 01 May 2026 19:40:31 +0000
Message-ID: <515584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515584
X-GitHub-Login: adam-tj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The app opens but it's laggy, text is small (can be due to resolution scaling), the list of torrents in the app doesn't get loaded, trying to add a torrent causes it to crash. You can see the weird green dots under the search bar which is trying to load the list of torrents. This package is very broken.

### Steps to reproduce

Launch trgui-ng in the terminal as "TrguiNG"

### Expected behaviour

The app should not be laggy, the list of torrents should appear, the text should be scaled correctly, adding a torrent shouldn't cause it to crash.

The Flatpak works as expected.

### Screenshots

https://github.com/user-attachments/assets/7ade1535-dbf7-4123-8935-6bb476683fe0

### Relevant log output
```console
[nix-shell:~]$ TrguiNG 
Gtk-Message: 21:19:26.071: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libwindow-decorations-gtk-module.so: undefined symbol: gtk_module_display_init
Got response: TrguiNG OK

(TrguiNG:215602): GLib-GIO-ERROR **: 21:25:41.166: No GSettings schemas are installed on the system
Trace/breakpoint trap      (core dumped) TrguiNG
```
### Additional context

The log output is when the app crashing when adding a torrent.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.24-cachyos, NixOS, 26.05 (Yarara), 26.05.20260427.1c3fe55`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source`

### Notify maintainers

@ambroisie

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515584
