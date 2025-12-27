From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rewaita: 1.0.8 ->1.1.0; python3Packages.fortune: init at 1.1.2
Date: Sat, 27 Dec 2025 19:22:53 +0000
Message-ID: <474571.r3614410933@nixpkgs.nixlore.dev>
In-Reply-To: <474571@nixpkgs.nixlore.dev>
References: <474571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474571#pullrequestreview-3614410933
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

fails to start for me with:
```
Traceback (most recent call last):
  File "/nix/store/dn15bv003p0c3vhpa3fiynvm4fmll1z2-rewaita-1.1.0/share/rewaita/rewaita/main.py", line 144, in do_command_line
    win = RewaitaWindow(application=self)
  File "/nix/store/dn15bv003p0c3vhpa3fiynvm4fmll1z2-rewaita-1.1.0/share/rewaita/rewaita/window.py", line 90, in __init__
    self.pref = self.settings.read_uint("org.freedesktop.appearance", "color-scheme")
                ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop (19)
```
