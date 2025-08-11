From: "chr314" <chr314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Mon, 11 Aug 2025 13:51:56 +0000
Message-ID: <430230.c3174947239@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3174947239
X-GitHub-Login: chr314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > fwiw I'm using GDM and experiencing the same issue
> 
> What happens when you run `niri-session` in a TTY?

tried it same issue


```
Αυγ 11 16:07:33  systemd[8224]: Starting A scrollable-tiling Wayland compositor...
Αυγ 11 16:07:33  niri[9922]: 2025-08-11T13:07:33.365400Z  WARN niri: running as a session but DISPLAY is set, removing it
Αυγ 11 16:07:33  niri[9922]: 2025-08-11T13:07:33.365443Z  WARN niri: running as a session but WAYLAND_DISPLAY is set, removing it
Αυγ 11 16:07:33  niri[9922]: 2025-08-11T13:07:33.365457Z  INFO niri: starting version 25.05.1 (unknown commit)
Αυγ 11 16:07:33  niri[9922]: 2025-08-11T13:07:33.420036Z DEBUG niri_config: loaded config from "/home/user/.config/niri/config.kdl"
Αυγ 11 16:07:33  niri[9922]: 2025-08-11T13:07:33.541544Z  INFO niri::backend::tty: using as the render node: "/dev/dri/renderD128"
Αυγ 11 16:07:33  niri[9922]: 2025-08-11T13:07:33.626063Z DEBUG niri::backend::tty: device added: 57857 "/dev/dri/card1"
Αυγ 11 16:07:33  niri[9922]: 2025-08-11T13:07:33.711856Z  WARN niri::backend::tty: error adding device: None of the following EGL extensions is supported by the underlying EGL implementation, at least one is require>
Αυγ 11 16:07:33  niri[9922]: 2025-08-11T13:07:33.711882Z DEBUG niri::backend::tty: device added: 57856 "/dev/dri/card0"
Αυγ 11 16:07:34  niri[9922]: 2025-08-11T13:07:34.019807Z  WARN niri::backend::tty: error adding device: Unable to obtain a valid EGL Display.
Αυγ 11 16:07:34  niri[9922]: 2025-08-11T13:07:34.019842Z  INFO niri: listening on Wayland socket: wayland-1
Αυγ 11 16:07:34  niri[9922]: 2025-08-11T13:07:34.019848Z  INFO niri: IPC listening on: /run/user/1000/niri.wayland-1.9922.sock
Αυγ 11 16:07:34  niri[9922]: 2025-08-11T13:07:34.051530Z  WARN niri::dbus: error starting org.gnome.Mutter.ServiceChannel: name already taken on the bus
Αυγ 11 16:07:34  niri[9922]: 2025-08-11T13:07:34.059712Z  WARN niri::dbus: error starting org.freedesktop.ScreenSaver: name already taken on the bus
Αυγ 11 16:07:34  niri[9922]: 2025-08-11T13:07:34.061614Z  WARN niri::dbus: error starting org.gnome.Shell.Screenshot: name already taken on the bus
Αυγ 11 16:07:34  niri[9922]: 2025-08-11T13:07:34.063491Z  WARN niri::dbus: error starting org.gnome.Shell.Introspect: name already taken on the bus
Αυγ 11 16:07:34  niri[9922]: 2025-08-11T13:07:34.064688Z  WARN niri::dbus: error starting org.gnome.Mutter.ScreenCast: name already taken on the bus
Αυγ 11 16:07:34  systemd[8224]: Started A scrollable-tiling Wayland compositor.
Αυγ 11 16:07:36  niri[9922]: 2025-08-11T13:07:36.050583Z  WARN niri::backend::tty: error doing early import: Error::DeviceMissing

```
