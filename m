From: "smarrk" <smarrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: Tray icon missing
Date: Wed, 08 Oct 2025 06:23:49 +0000
Message-ID: <449783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449783
X-GitHub-Login: smarrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The tray icon is just empty - at least in i3wm, maybe also in other WMs.
The last known working version is before https://github.com/element-hq/element-desktop/pull/2497.

### Steps to reproduce

`nix run github:nixos/nixpkgs/nixos-25.05#element-desktop`

### Expected behaviour

Tray icon shown.

### Screenshots

_No response_

### Relevant log output

```console
strace nix run github:nixos/nixpkgs/nixos-25.05#element-desktop 2>&1 | grep -i icon
[...]
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@2x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@3x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@4x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@5x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.25x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.33x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.4x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.5x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.8x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@2.5x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@2x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@3x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@4x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@5x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.25x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.33x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.4x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.5x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@1.8x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/icw581vv9vvfdzvjn974zc84926m1g4q-element-desktop-1.12.0/share/element/build/icon@2.5x.png", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[...]
```

### Additional context

A simple (and maybe ugly) fix is:

```diff
diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 6ca097e5a2ab..5aa7dc17d80e 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -114,6 +114,7 @@ stdenv.mkDerivation (
       # icon
       mkdir -p "$out/share/icons/hicolor/512x512/apps"
       ln -s "$out/share/element/electron/build/icon.png" "$out/share/icons/hicolor/512x512/apps/element.png"
+      ln -s "$out/share/element/electron/build/" "$out/share/element/"

       # desktop item
       mkdir -p "$out/share"
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.05 (Warbler), 25.05.20251006.20c4598`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/d7s7pkgp0shkac0qwf2f9w956fi6rh1i-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449783
