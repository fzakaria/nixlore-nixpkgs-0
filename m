From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workrave: 1.10.54 -> 1.11.1
Date: Mon, 27 Jul 2026 04:01:06 +0000
Message-ID: <546163.c5087118340@nixpkgs.nixlore.dev>
In-Reply-To: <546163@nixpkgs.nixlore.dev>
References: <546163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546163#issuecomment-5087118340
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the output of `cmakeConfigurePhase`:

```
-- Workrave 1.11.1
--
--                         Workrave : 1.11.1
--                   Install prefix : /home/.../workrave/outputs/out
--                               OS : Unix
--                               UI : Gtk+3
--
--          GSettings configuration : Yes
--                 ActivityMonitors : mutter,wayland,screensaver,record,x11events
--                   Gnome 3 Applet : No
--                  Gnome Shell API : >=45
--                 Indicator Applet : No
--                      XFCE Applet : No
--                      MATE Applet : No
--                     AppIndicator : No
--                Legacy StatusIcon : No
--                       DBus Menus : No
--                        GStreamer : Yes
--                       Pulseaudio : Yes
--                          Wayland : Yes
--                             DBUS : Yes
--                       Debug logs : No
--                            Tests : No

```

I wonder if I should add more dependencies.
