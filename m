From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unity-test: fix unstable patch hashes
Date: Sun, 02 Aug 2026 10:49:19 +0000
Message-ID: <548347.c5157303975@nixpkgs.nixlore.dev>
In-Reply-To: <548347@nixpkgs.nixlore.dev>
References: <548347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548347#issuecomment-5157303975
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548347`
Commit: `c67586f7d32c945ea0209731d118cee2ebbcf029`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- CuboCore.corestuff
- xmonad_log_applet

  :x: 120 packages failed to build:

- CuboCore.coreaction
- CuboCore.corearchiver
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepdf
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.coretime
- CuboCore.coretoppings
- CuboCore.coreuniverse
- CuboCore.libcsys
- almanah
- apacheHttpdPackages.mod_tile
- astal.mpris
- ayatana-indicator-datetime
- bashmount
- bubblemail
- budgie-control-center
- calls
- cantata
- cheese
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-ews
- evolutionWithPlugins
- exaile
- folks
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-panel
- gnome-panel-with-modules
- gnome-photos
- gnome-session
- gnome-shell
- gnome-tweaks
- gnome.gvfs
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- grilo-plugins
- gvfs
- hardinfo2
- isle-portable
- kurve
- libmsgraph
- lomiri-qt6.mediascanner2
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- marble-shell-theme
- mate-control-center
- mate-panel-with-applets
- mate-settings-daemon-wrapped
- mate-utils
- mediawriter
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- planify
- plasticity
- rapid-photo-downloader
- rapidraw
- stamp
- swaynotificationcenter
- swaysettings
- themechanger
- totem
- udiskie
- udisks
- usbimager
- usermount
- valent
- vifm-full

  :white_check_mark: 21 packages built:

- astal.cava
- blivet-gui
- cava
- cavalcade
- cavalier
- cavasik
- hyprlauncher
- hyprpaper
- hyprpwcenter
- hyprshutdown
- hyprtoolkit
- iniparser
- libblockdev
- libcava
- libndctl
- mpd-notification
- netatalk
- python313Packages.blivet
- python314Packages.blivet
- unity-test
- waybar

---

apacheHttpdPackages.mod_tile
<pre>The following tests FAILED:
	 13 - render_expired_sock_file (Timeout)
	 14 - render_expired_config_sock_file (Timeout)
	 17 - render_list_sock_file (Timeout)
	 18 - render_list_config_sock_file (Timeout)
	 19 - render_list_stdin_sock_file (Timeout)
	 20 - render_list_stdin_config_sock_file (Timeout)
	146 - render_expired_tcp_memcached_custom (Timeout)
	147 - render_expired_config_tcp_memcached_custom (Timeout)
	150 - render_list_tcp_memcached_custom (Timeout)
	151 - render_list_config_tcp_memcached_custom (Timeout)
	152 - render_list_stdin_tcp_memcached_custom (Timeout)
	153 - render_list_stdin_config_tcp_memcached_custom (Timeout)
	154 - render_old_tcp_memcached_custom (Timeout)
	155 - render_old_config_tcp_memcached_custom (Timeout)
	156 - render_old_config_timestamp_tcp_memcached_custom (Timeout)
	219 - render_expired_sock_memcached_default (Timeout)
	220 - render_expired_config_sock_memcached_default (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>
