From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rewaita: 1.0.8 ->1.1.0; python3Packages.fortune: init at 1.1.2
Date: Wed, 31 Dec 2025 21:35:46 +0000
Message-ID: <474571.c3702930716@nixpkgs.nixlore.dev>
In-Reply-To: <474571@nixpkgs.nixlore.dev>
References: <474571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474571#issuecomment-3702930716
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > fails to start for me with:
> > > ```
> > > Traceback (most recent call last):
> > >   File "/nix/store/dn15bv003p0c3vhpa3fiynvm4fmll1z2-rewaita-1.1.0/share/rewaita/rewaita/main.py", line 144, in do_command_line
> > >     win = RewaitaWindow(application=self)
> > >   File "/nix/store/dn15bv003p0c3vhpa3fiynvm4fmll1z2-rewaita-1.1.0/share/rewaita/rewaita/window.py", line 90, in __init__
> > >     self.pref = self.settings.read_uint("org.freedesktop.appearance", "color-scheme")
> > >                 ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> > > gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop (19)
> > > ```
> > 
> > Are you using Gnome? It's working just fine for me with nixos-unstable's Gnome
> 
> I am not, I'm using hyprland
> 
> > Edit: try enabling dconf, this might be the issue
> 
> I have dconf enabled.

It used to work fine in the previous version?
