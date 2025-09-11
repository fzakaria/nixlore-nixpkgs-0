From: "reality-exe" <reality-exe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: Add project dialog crashes unityhub
Date: Thu, 11 Sep 2025 01:56:15 +0000
Message-ID: <441939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441939
X-GitHub-Login: reality-exe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Whenever I try to add an existing project UnityHub crashes

### Steps to reproduce

1. Open UnityHub
2. Go to Projects and click "Add > Add project from disk"

### Expected behaviour

A file picker to open to select my project folder

### Screenshots

https://github.com/user-attachments/assets/f4b5b6a4-cbab-41ee-83c3-cf750f8d8628

### Relevant log output

```console
[291458:0910/215059.378226:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[291458:0910/215059.378244:ERROR:electron/shell/browser/ui/file_dialog_linux_portal.cc:78] Failed to read portal version property
(node:291458) [DEP0180] DeprecationWarning: fs.Stats constructor is deprecated.
(Use `unityhub-bin --trace-deprecation ...` to show where the warning was created)
APPIMAGE env is not defined, current application is not an AppImage
[291458:0910/215101.438359:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[291458:0910/215101.438471:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[291458:0910/215101.438571:ERROR:dbus/object_proxy.cc:590] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files

(unityhub-bin:291458): Gtk-WARNING **: 21:51:03.795: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /etc/profiles/per-user/reality/share/icons/rose-pine/16x16/actions/image-missing.svg: Unable to load image-loading module: /nix/store/r9b8msfm0kdns42cskpbrvjiv4vad9r9-librsvg-2.60.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so: /nix/store/r9b8msfm0kdns42cskpbrvjiv4vad9r9-librsvg-2.60.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so: undefined symbol: rsvg_handle_get_pixbuf_and_error (gdk-pixbuf-error-quark, 5)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /etc/profiles/per-user/reality/share/icons/rose-pine/16x16/actions/image-missing.svg: Unable to load image-loading module: /nix/store/r9b8msfm0kdns42cskpbrvjiv4vad9r9-librsvg-2.60.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so: /nix/store/r9b8msfm0kdns42cskpbrvjiv4vad9r9-librsvg-2.60.0/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so: undefined symbol: rsvg_handle_get_pixbuf_and_error (gdk-pixbuf-error-quark, 5)
```

### Additional context

Currently running Hyprland

### System metadata

[reality@sgcnix:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.11 (Xantusia), 25.11.20250908.b599843`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/5izw1shpjxb9qhlf67bx427cih5czj8w-source`

### Notify maintainers

@huantianad 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441939
