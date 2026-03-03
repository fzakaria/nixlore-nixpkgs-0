From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.plasma-workspace: plasmashell crash on login
Date: Tue, 03 Mar 2026 12:06:10 +0000
Message-ID: <496163.c3990583322@nixpkgs.nixlore.dev>
In-Reply-To: <496163@nixpkgs.nixlore.dev>
References: <496163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496163#issuecomment-3990583322
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kwin_wayland is crashing as well.
```console
är 03 11:29:35 Yon systemd[2867]: Starting KDE Wayland Compositor...
Mär 03 11:29:35 Yon systemd[2867]: Started KDE Wayland Compositor.
Mär 03 11:29:34 Yon kwin_wayland[3161]: No backend specified, automatically choosing drm
Mär 03 11:29:35 Yon kwin_wayland[3161]: could not create a component for  "plasma-manager-commands.desktop"
Mär 03 11:29:42 Yon kwin_wayland_wrapper[3313]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Mär 03 11:29:42 Yon kwin_wayland_wrapper[3313]: > Warning:          Unsupported maximum keycode 708, clipping.
Mär 03 11:29:42 Yon kwin_wayland_wrapper[3313]: >                   X11 cannot support keycodes above 255.
Mär 03 11:29:42 Yon kwin_wayland_wrapper[3313]: > Warning:          Virtual modifier Hyper multiply defined
Mär 03 11:29:42 Yon kwin_wayland_wrapper[3313]: >                   Using 0, ignoring 0
Mär 03 11:29:42 Yon kwin_wayland_wrapper[3313]: > Warning:          Virtual modifier ScrollLock multiply defined
Mär 03 11:29:42 Yon kwin_wayland_wrapper[3313]: >                   Using 0, ignoring 0
Mär 03 11:29:42 Yon kwin_wayland_wrapper[3313]: Errors from xkbcomp are not fatal to the X server
Mär 03 11:29:43 Yon kwin_wayland[3161]: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Unable to open /proc/3161/root")
Mär 03 11:29:43 Yon kwin_wayland[3161]: Failed to register with host portal QDBusError("org.freedesktop.portal.Error.Failed", "Could not register app ID: Unable to open /proc/3161/root")
Mär 03 11:29:47 Yon kwin_wayland[3161]: Libinput: event21 - PIXA3854:00 093A:0274 Touchpad: kernel bug: Touch jump detected and discarded.
                                         See https://wayland.freedesktop.org/libinput/doc/1.29.2/touchpad-jumping-cursors.html for details
Mär 03 11:30:05 Yon kwin_wayland[3161]: Libinput: event21 - PIXA3854:00 093A:0274 Touchpad: kernel bug: Touch jump detected and discarded.
                                         See https://wayland.freedesktop.org/libinput/doc/1.29.2/touchpad-jumping-cursors.html for details
Mär 03 11:30:05 Yon kwin_wayland[3161]: Libinput: event21 - PIXA3854:00 093A:0274 Touchpad: kernel bug: Touch jump detected and discarded.
                                         See https://wayland.freedesktop.org/libinput/doc/1.29.2/touchpad-jumping-cursors.html for details
Mär 03 11:30:09 Yon kwin_wayland[3161]: Libinput: event21 - PIXA3854:00 093A:0274 Touchpad: kernel bug: Touch jump detected and discarded.
                                         See https://wayland.freedesktop.org/libinput/doc/1.29.2/touchpad-jumping-cursors.html for details
Mär 03 11:30:09 Yon kwin_wayland[3161]: Libinput: event21 - PIXA3854:00 093A:0274 Touchpad: kernel bug: Touch jump detected and discarded.
                                         See https://wayland.freedesktop.org/libinput/doc/1.29.2/touchpad-jumping-cursors.html for details
Mär 03 11:30:09 Yon kwin_wayland[3161]: Libinput: event21 - PIXA3854:00 093A:0274 Touchpad: WARNING: log rate limit exceeded (5 msgs per 24h). Discarding future messages.
Mär 03 11:47:38 Yon kwin_wayland[3161]: Libinput: event14 - Framework Laptop 16 Keyboard Module - ISO Keyboard: client bug: event processing lagging behind by 74ms, your system is too slow
Mär 03 11:47:39 Yon kscreenlocker_greet[7303]: pam_warn(kde-smartcard:auth): function=[pam_sm_authenticate] flags=0 service=[kde-smartcard] terminal=[<unknown>] user=[sven] ruser=[<unknown>] rhost=[<u>
Mär 03 11:49:28 Yon kwin_wayland[3161]: PipeWire remote error:  connection error
Mär 03 11:49:28 Yon kwin_wayland[3161]: Atomic modeset test failed! Permission denied
Mär 03 11:49:28 Yon kwin_wayland[3161]: Applying output configuration failed!
Mär 03 11:49:28 Yon systemd[2867]: Stopping KDE Wayland Compositor...
Mär 03 11:49:28 Yon systemd[2867]: Stopped KDE Wayland Compositor.
Mär 03 11:49:28 Yon systemd[2867]: plasma-kwin_wayland.service: Consumed 12.278s CPU time, 1.2G memory peak.
```
