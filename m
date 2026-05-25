From: "Mershl" <Mershl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell 50: dbus-broker-launch errors "Ignoring duplicate name X in service file Y"
Date: Mon, 25 May 2026 18:25:02 +0000
Message-ID: <524126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524126
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

updated nixos to 26.05. Gnome 50.1.

on startup the dbus-broker-launch executable shows the following errors multiple times (probably once for GDM and once on login). the dbus-broker-launch is shortly visible in the systemd startup as "waiting" (possibly prolonging boot).

### Steps to reproduce

install nixos 26.05, enable GDM+Gnome

### Expected behaviour

no errors are logged on startup

### Screenshots

_No response_

### Relevant log output

```console
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.ColorHelper' in service file '/nix/store/5gndkw05j5j478i74asyfwwkmr4lppxk-colord-1.4.8/share/dbus-1/services/org.freedesktop.ColorHelper.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'ca.desrt.dconf-editor' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/ca.desrt.dconf-editor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'ca.desrt.dconf' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/ca.desrt.dconf.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'com.feralinteractive.GameMode' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/com.feralinteractive.GameMode.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'com.intel.dleyna-renderer' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/com.intel.dleyna-renderer.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'com.intel.dleyna-server' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/com.intel.dleyna-server.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.a11y.Bus' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.a11y.Bus.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.bluez.obex' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.bluez.obex.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.ColorHelper' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.ColorHelper.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.FileManager1' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.FileManager1.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.LocalSearch3.Control' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.LocalSearch3.Control.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.LocalSearch3.Writeback' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.LocalSearch3.Writeback.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.LocalSearch3' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.LocalSearch3.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.Tracker3.Miner.Files.Control' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.Tracker3.Miner.Files.Control.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.Tracker3.Miner.Files' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.Tracker3.Miner.Files.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.Tracker3.Writeback' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.Tracker3.Writeback.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.impl.portal.PermissionStore' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.impl.portal.PermissionStore.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.impl.portal.Secret' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.impl.portal.Secret.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.impl.portal.desktop.gnome' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.impl.portal.desktop.gnome.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.impl.portal.desktop.gtk' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.impl.portal.desktop.gtk.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.import1' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.import1.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.machine1' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.machine1.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.portable1' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.portable1.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.portal.Desktop' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.portal.Desktop.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.portal.Documents' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.portal.Documents.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.portal.Tracker' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.portal.Tracker.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.secrets' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.secrets.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.systemd1' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.freedesktop.systemd1.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Calculator.SearchProvider' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Calculator.SearchProvider.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Calendar' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Calendar.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Characters' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Characters.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Contacts.SearchProvider' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Contacts.SearchProvider.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Contacts' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Contacts.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.DiskUtility' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.DiskUtility.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Extensions' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Extensions.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Identity' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Identity.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Logs' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Logs.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Loupe' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Loupe.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Maps' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Maps.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Nautilus' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Nautilus.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.OnlineAccounts' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.OnlineAccounts.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Ptyxis' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Ptyxis.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Rygel1' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Rygel1.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.ScreenSaver' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.ScreenSaver.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Settings.GlobalShortcutsProvider' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Settings.GlobalShortcutsProvider.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Settings.SearchProvider' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Settings.SearchProvider.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Settings' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Settings.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Shell.CalendarServer' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Shell.CalendarServer.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Shell.Extensions' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Shell.Extensions.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Shell.HotplugSniffer' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Shell.HotplugSniffer.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Shell.Notifications' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Shell.Notifications.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Shell.PortalHelper' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Shell.PortalHelper.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Shell.Screencast' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Shell.Screencast.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Snapshot' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Snapshot.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.SystemMonitor' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.SystemMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Weather.BackgroundService' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Weather.BackgroundService.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Weather' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.Weather.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.baobab' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.baobab.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.clocks' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.clocks.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.evolution.dataserver.AddressBook10' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.evolution.dataserver.AddressBook10.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.evolution.dataserver.Calendar8' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.evolution.dataserver.Calendar8.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.evolution.dataserver.Sources5' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.evolution.dataserver.Sources5.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.evolution.dataserver.UserPrompter0' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.evolution.dataserver.UserPrompter0.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.font-viewer' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.font-viewer.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.keyring.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.seahorse.Application' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.seahorse.Application.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.tweaks' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gnome.tweaks.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.AfcVolumeMonitor' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gtk.vfs.AfcVolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.Daemon' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gtk.vfs.Daemon.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.GPhoto2VolumeMonitor' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gtk.vfs.GPhoto2VolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.GoaVolumeMonitor' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gtk.vfs.GoaVolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.MTPVolumeMonitor' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gtk.vfs.MTPVolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.Metadata' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gtk.vfs.Metadata.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.UDisks2VolumeMonitor' in service file '/nix/store/jn21b3ndzxgknp3jm5zad42vanfi25ga-system-path/share/dbus-1/services/org.gtk.vfs.UDisks2VolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.bluez.obex' in service file '/nix/store/m3hi0c84kp8way88qhjff5mnzhgfzagy-bluez-5.86/share/dbus-1/services/org.bluez.obex.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.AfcVolumeMonitor' in service file '/nix/store/jjahrvp46dcsnyy0r5daciv25rpx2bid-gvfs-1.60.0/share/dbus-1/services/org.gtk.vfs.AfcVolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.Daemon' in service file '/nix/store/jjahrvp46dcsnyy0r5daciv25rpx2bid-gvfs-1.60.0/share/dbus-1/services/org.gtk.vfs.Daemon.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.GPhoto2VolumeMonitor' in service file '/nix/store/jjahrvp46dcsnyy0r5daciv25rpx2bid-gvfs-1.60.0/share/dbus-1/services/org.gtk.vfs.GPhoto2VolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.GoaVolumeMonitor' in service file '/nix/store/jjahrvp46dcsnyy0r5daciv25rpx2bid-gvfs-1.60.0/share/dbus-1/services/org.gtk.vfs.GoaVolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.MTPVolumeMonitor' in service file '/nix/store/jjahrvp46dcsnyy0r5daciv25rpx2bid-gvfs-1.60.0/share/dbus-1/services/org.gtk.vfs.MTPVolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.Metadata' in service file '/nix/store/jjahrvp46dcsnyy0r5daciv25rpx2bid-gvfs-1.60.0/share/dbus-1/services/org.gtk.vfs.Metadata.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gtk.vfs.UDisks2VolumeMonitor' in service file '/nix/store/jjahrvp46dcsnyy0r5daciv25rpx2bid-gvfs-1.60.0/share/dbus-1/services/org.gtk.vfs.UDisks2VolumeMonitor.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.portal.Tracker' in service file '/nix/store/l3j5fql7983mqzjf08h9fw75p2k8vqmj-tinysparql-3.11.1/share/dbus-1/services/org.freedesktop.portal.Tracker.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Rygel1' in service file '/nix/store/4byw913gmjv6iihxn29823hs5w6ydidv-rygel-45.1/share/dbus-1/services/org.gnome.Rygel1.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.LocalSearch3.Control' in service file '/nix/store/jyvpkc1w0j4vsxrh47nsmmm4j25c7n9h-localsearch-3.11.1/share/dbus-1/services/org.freedesktop.LocalSearch3.Control.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.LocalSearch3.Writeback' in service file '/nix/store/jyvpkc1w0j4vsxrh47nsmmm4j25c7n9h-localsearch-3.11.1/share/dbus-1/services/org.freedesktop.LocalSearch3.Writeback.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.LocalSearch3' in service file '/nix/store/jyvpkc1w0j4vsxrh47nsmmm4j25c7n9h-localsearch-3.11.1/share/dbus-1/services/org.freedesktop.LocalSearch3.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.Tracker3.Miner.Files.Control' in service file '/nix/store/jyvpkc1w0j4vsxrh47nsmmm4j25c7n9h-localsearch-3.11.1/share/dbus-1/services/org.freedesktop.Tracker3.Miner.Files.Control.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.Tracker3.Miner.Files' in service file '/nix/store/jyvpkc1w0j4vsxrh47nsmmm4j25c7n9h-localsearch-3.11.1/share/dbus-1/services/org.freedesktop.Tracker3.Miner.Files.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.Tracker3.Writeback' in service file '/nix/store/jyvpkc1w0j4vsxrh47nsmmm4j25c7n9h-localsearch-3.11.1/share/dbus-1/services/org.freedesktop.Tracker3.Writeback.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.Identity' in service file '/nix/store/iw4nd3ixd6f2fkg4iw6h1q20275x2qyp-gnome-online-accounts-3.58.1/share/dbus-1/services/org.gnome.Identity.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.OnlineAccounts' in service file '/nix/store/iw4nd3ixd6f2fkg4iw6h1q20275x2qyp-gnome-online-accounts-3.58.1/share/dbus-1/services/org.gnome.OnlineAccounts.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.impl.portal.Secret' in service file '/nix/store/dah18kvxqm2yqjwh9fpq3axs09mhi12x-gnome-keyring-50.0/share/dbus-1/services/org.freedesktop.impl.portal.Secret.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.secrets' in service file '/nix/store/dah18kvxqm2yqjwh9fpq3axs09mhi12x-gnome-keyring-50.0/share/dbus-1/services/org.freedesktop.secrets.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/dah18kvxqm2yqjwh9fpq3axs09mhi12x-gnome-keyring-50.0/share/dbus-1/services/org.gnome.keyring.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.evolution.dataserver.AddressBook10' in service file '/nix/store/hzrsl5si085vwx2h6bl7rs46n141qb46-evolution-with-plugins/share/dbus-1/services/org.gnome.evolution.dataserver.AddressBook10.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.evolution.dataserver.Calendar8' in service file '/nix/store/hzrsl5si085vwx2h6bl7rs46n141qb46-evolution-with-plugins/share/dbus-1/services/org.gnome.evolution.dataserver.Calendar8.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.evolution.dataserver.Sources5' in service file '/nix/store/hzrsl5si085vwx2h6bl7rs46n141qb46-evolution-with-plugins/share/dbus-1/services/org.gnome.evolution.dataserver.Sources5.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.evolution.dataserver.UserPrompter0' in service file '/nix/store/hzrsl5si085vwx2h6bl7rs46n141qb46-evolution-with-plugins/share/dbus-1/services/org.gnome.evolution.dataserver.UserPrompter0.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.a11y.Bus' in service file '/nix/store/s3knizlhir254y56l6kdd85dq8pm8xb1-at-spi2-core-2.60.1/share/dbus-1/services/org.a11y.Bus.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'com.intel.dleyna-renderer' in service file '/nix/store/inwj258p73cc83sbnfpscgrk79xyzfrg-dleyna-0.8.3/share/dbus-1/services/com.intel.dleyna-renderer.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'com.intel.dleyna-server' in service file '/nix/store/inwj258p73cc83sbnfpscgrk79xyzfrg-dleyna-0.8.3/share/dbus-1/services/com.intel.dleyna-server.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.seahorse.Application' in service file '/nix/store/06qhqkr36d2q62bp2033djxc9xs4jykp-seahorse-47.0.1/share/dbus-1/services/org.gnome.seahorse.Application.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.DiskUtility' in service file '/nix/store/hr3jxb6skihcjpzqc0jf15f8ldfblfg8-gnome-disk-utility-46.1/share/dbus-1/services/org.gnome.DiskUtility.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'ca.desrt.dconf' in service file '/nix/store/f0xjii7970sxgfz2qca66v530j99xwgv-dconf-0.49.0/share/dbus-1/services/ca.desrt.dconf.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.impl.portal.PermissionStore' in service file '/nix/store/vzkn1a38x6fg66qkn29pbfbvrlznjmjn-xdg-desktop-portal-1.20.4/share/dbus-1/services/org.freedesktop.impl.portal.PermissionStore.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.portal.Desktop' in service file '/nix/store/vzkn1a38x6fg66qkn29pbfbvrlznjmjn-xdg-desktop-portal-1.20.4/share/dbus-1/services/org.freedesktop.portal.Desktop.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.portal.Documents' in service file '/nix/store/vzkn1a38x6fg66qkn29pbfbvrlznjmjn-xdg-desktop-portal-1.20.4/share/dbus-1/services/org.freedesktop.portal.Documents.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.impl.portal.desktop.gnome' in service file '/nix/store/ff7ylgalc5j72bqr3nnpf4x0znfa4a7h-xdg-desktop-portal-gnome-50.0/share/dbus-1/services/org.freedesktop.impl.portal.desktop.gnome.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.impl.portal.desktop.gtk' in service file '/nix/store/c4qd650jyr7vgnwnspjg12nr30xyjhs0-xdg-desktop-portal-gtk-1.15.3/share/dbus-1/services/org.freedesktop.impl.portal.desktop.gtk.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.impl.portal.Secret' in service file '/nix/store/dah18kvxqm2yqjwh9fpq3axs09mhi12x-gnome-keyring-50.0/share/dbus-1/services/org.freedesktop.impl.portal.Secret.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.freedesktop.secrets' in service file '/nix/store/dah18kvxqm2yqjwh9fpq3axs09mhi12x-gnome-keyring-50.0/share/dbus-1/services/org.freedesktop.secrets.service'
Mai 25 20:13:45 mershl-t495 dbus-broker-launch[2203]: Ignoring duplicate name 'org.gnome.keyring' in service file '/nix/store/dah18kvxqm2yqjwh9fpq3axs09mhi12x-gnome-keyring-50.0/share/dbus-1/services/org.gnome.keyring.service'
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05beta1.705e9929918b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05"`
 - nixpkgs: `/nix/store/xp5vxfv5q51y32kvm8fy7vcn9g6pjvrc-nixos-26.05/nixos`
```

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar
@peterhoeg @R-VdP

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
GitHub: https://github.com/NixOS/nixpkgs/issues/524126
