From: "jack10011101" <jack10011101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kinfocenter: "Failed to register with host portal QDBusError"
Date: Mon, 22 Dec 2025 18:42:30 +0000
Message-ID: <473385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473385
X-GitHub-Login: jack10011101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I just installed Fedora. I did nothing as configuration or installed any app on system yet. Everything is default.

I installed nix package manager. I installed some GUI apps like Gparted, blivet-gui via nix. They work properly.

But "kdePackages.kinfocenter" package gives error when it starts.

When I start it without sudo:
```
kf.kirigami.platform: Failed to find a Kirigami platform plugin for style "Fusion"
Failed to create Vulkan instance: -9
Failed to create platform Vulkan instance
Failed to create vulkan instance
GPU count mismatch (from vulkan). Are you maybe missing vulkan drivers? 0 1
Looking at QList("/nix/store/nwi62rywk8z9iphqszm7x4wwzkjvxhrr-systemsettings-6.5.4/bin", "/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/libexec", "/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/libexec/kf6", "/nix/store/2nx2wdi4jr3zdf7shyh2rd9bz4isb5i5-kinfocenter-6.5.4/libexec", "/nix/store/2nx2wdi4jr3zdf7shyh2rd9bz4isb5i5-kinfocenter-6.5.4/libexec") "/nix/store/2nx2wdi4jr3zdf7shyh2rd9bz4isb5i5-kinfocenter-6.5.4/libexec/kinfocenter-opengl-helper"
qt.qpa.wayland: EGL not available
Failed create QOpenGLContext
Empty name for device
qt.qpa.wayland: EGL not available
Failed create QOpenGLContext
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QQuickWidget: Failed to get a QRhi from the top-level widget's window
QQuickWidget::resizeEvent() no QRhi
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QQuickWidget: Failed to get a QRhi from the top-level widget's window
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QQuickWidget: Failed to get a QRhi from the top-level widget's window
QQuickWidget::resizeEvent() no QRhi
QRhiGles2: Failed to create temporary context
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QQuickWidget: Failed to get a QRhi from the top-level widget's window
kf.auth: Action "org.kde.kinfocenter.dmidecode.systeminformation" has no parentWindow, assuming QQuickWidgetOffscreenWindow(0x56359f385800, name="QQuickWidgetOffscreenWindow")
QQuickWidget: Attempted to render scene with no rhi
QQuickWidget: Attempted to render scene with no rhi
qt.qpa.services: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Connection already associated with an application ID")
Gtk-Message: 21:29:00.361: Failed to load module "canberra-gtk-module"
Gtk-Message: 21:29:00.361: Failed to load module "pk-gtk-module"
```
When I start it with sudo:
```
kf.kirigami.platform: Failed to find a Kirigami platform plugin for style "Fusion"
Failed to create Vulkan instance: -9
Failed to create platform Vulkan instance
Failed to create vulkan instance
GPU count mismatch (from vulkan). Are you maybe missing vulkan drivers? 0 1
Looking at QList("/nix/store/nwi62rywk8z9iphqszm7x4wwzkjvxhrr-systemsettings-6.5.4/bin", "/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/libexec", "/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/libexec/kf6", "/nix/store/2nx2wdi4jr3zdf7shyh2rd9bz4isb5i5-kinfocenter-6.5.4/libexec", "/nix/store/2nx2wdi4jr3zdf7shyh2rd9bz4isb5i5-kinfocenter-6.5.4/libexec") "/nix/store/2nx2wdi4jr3zdf7shyh2rd9bz4isb5i5-kinfocenter-6.5.4/libexec/kinfocenter-opengl-helper"
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
Failed to read GPU info from opengl helper for device 0
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(ResetNotification), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(ResetNotification), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(ResetNotification), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QColorSpace(), profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
Aborted                    sudo '/nix/store/2nx2wdi4jr3zdf7shyh2rd9bz4isb5i5-kinfocenter-6.5.4/bin/kinfocenter'
```
### Steps to reproduce

Install nix package manager on Fedora workstation 43.

Then install package:

> nix-shell -p kdePackages.kinfocenter

Then run the GUI with sudo:

> sudo '/nix/store/2nx2wdi4jr3zdf7shyh2rd9bz4isb5i5-kinfocenter-6.5.4/bin/kinfocenter'

Or run the GUI without sudo:

> '/nix/store/2nx2wdi4jr3zdf7shyh2rd9bz4isb5i5-kinfocenter-6.5.4/bin/kinfocenter'

### Expected behaviour

Run UI properly.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.12-300.fc43.x86_64, Fedora Linux, 43 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0`
 - nixpkgs: `/nix/store/l7bkb9dinvb2wim6j64l8kajc6hwfaj4-nixpkgs/nixpkgs`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SCOTT-HAMILTON @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/473385
