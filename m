From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libXpresent: add dev output
Date: Thu, 28 Aug 2025 03:46:40 +0000
Message-ID: <437732.c3231736992@nixpkgs.nixlore.dev>
In-Reply-To: <437732@nixpkgs.nixlore.dev>
References: <437732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437732#issuecomment-3231736992
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437732`

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/17282405083

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- jellyfin-media-player
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- stremio

  :x: 1 package failed to build:

- ytui-music

  :white_check_mark: 197 packages built:

- adl
- ani-cli
- anilibria-winmaclinux
- anime-downloader
- anime-downloader.dist
- anki
- anki.doc
- anki.man
- ayatana-indicator-display
- blueberry
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- castero
- castero.dist
- celluloid
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- finamp
- finamp.debug
- finamp.pubcache
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- hydrus
- hydrus.doc
- hypnotix
- invidtui
- jellyfin-tui
- jellyflix
- jellyflix.debug
- jellyflix.pubcache
- jellytui
- jftui
- kazumi
- kazumi.debug
- kazumi.pubcache
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.mpvqt
- kdePackages.mpvqt.debug
- kdePackages.mpvqt.dev
- kdePackages.mpvqt.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- kdePackages.wallpaper-engine-plugin
- kdePackages.wallpaper-engine-plugin.debug
- kdePackages.wallpaper-engine-plugin.dev
- kdePackages.wallpaper-engine-plugin.devtools
- ki
- ki.dist
- kikoplay
- klipperscreen
- linux-wallpaperengine
- looking-glass-client
- mangayomi
- mangayomi.debug
- mangayomi.pubcache
- mate.marco
- mate.mate-applets
- mate.mate-control-center
- mate.mate-gsettings-overrides
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-netbook
- mate.mate-notification-daemon
- mate.mate-panel
- mate.mate-panel-with-applets
- mate.mate-power-manager
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-session-manager
- mate.mate-settings-daemon-wrapped
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-utils
- mate.mate-wayland-session
- memento
- metacity
- minitube
- mnemosyne
- mnemosyne.dist
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-handler
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- mpvScripts.inhibit-gnome
- mpvScripts.mpris
- mpvpaper
- musicpod
- musicpod.debug
- musicpod.pubcache
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- oneanime
- oneanime.debug
- oneanime.pubcache
- photoqt
- piliplus
- piliplus.debug
- piliplus.pubcache
- pipe-viewer
- pipe-viewer.devdoc
- pix
- plata-theme
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
- python312Packages.flet-cli
- python312Packages.flet-cli.dist
- python312Packages.flet-desktop
- python312Packages.flet-desktop.dist
- python312Packages.flet-web
- python312Packages.flet-web.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.python-xapp
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.python-xapp
- qimgv
- qtgreet
- radio-cli
- radioboat
- rssguard
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotube
- sticky
- sublime-music
- sublime-music.dist
- subtitleedit
- supersonic
- supersonic-wayland
- svp
- termusic
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- tomato-c
- tsukimi
- vidcutter
- vidcutter.dist
- warpinator
- wiliwili
- wtwitch
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xfce.xfwm4
- xfce.xfwm4.dev
- xmonad_log_applet_mate
- xorg.libXpresent
- xorg.libXpresent.dev
- xreader
- xviewer
- youtube-tui
- ytfzf

---

Error logs: `x86_64-linux`

ytui-music
<pre>219 |                     playlist_state = &mut (&mut (*state_ptr)).playlistbar.1;
    |                                           +++++             +

error: implicit autoref creates a reference to the dereference of a raw pointer
   --> front-end/src/ui/mod.rs:220:41
    |
220 |                     artist_state = &mut (*state_ptr).artistbar.1;
    |                                         ^^---------^^^^^^^^^^^
    |                                           |
    |                                           this raw pointer has type `*mut std::sync::MutexGuard<'_, State<'_>>`
    |
    = note: creating a reference requires the pointer target to be valid and imposes aliasing requirements
    = note: references are created through calls to explicit `Deref(Mut)::deref(_mut)` implementations
help: try using a raw pointer method instead; or if this reference is intentional, make it explicit
    |
220 |                     artist_state = &mut (&mut (*state_ptr)).artistbar.1;
    |                                         +++++             +

warning: `ytui_music` (bin "ytui_music") generated 3 warnings
error: could not compile `ytui_music` (bin "ytui_music") due to 3 previous errors; 3 warnings emitted</pre>

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- jellyfin-media-player
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- stremio

  :x: 1 package failed to build:

- ytui-music

  :white_check_mark: 190 packages built:

- ani-cli
- anilibria-winmaclinux
- anime-downloader
- anime-downloader.dist
- anki
- anki.doc
- anki.man
- ayatana-indicator-display
- blueberry
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- castero
- castero.dist
- celluloid
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- flet-client-flutter
- flet-client-flutter.debug
- flet-client-flutter.pubcache
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- hydrus
- hydrus.doc
- hypnotix
- invidtui
- jellyfin-tui
- jellyflix
- jellyflix.debug
- jellyflix.pubcache
- jellytui
- jftui
- kazumi
- kazumi.debug
- kazumi.pubcache
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.mpvqt
- kdePackages.mpvqt.debug
- kdePackages.mpvqt.dev
- kdePackages.mpvqt.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- kdePackages.wallpaper-engine-plugin
- kdePackages.wallpaper-engine-plugin.debug
- kdePackages.wallpaper-engine-plugin.dev
- kdePackages.wallpaper-engine-plugin.devtools
- ki
- ki.dist
- kikoplay
- klipperscreen
- mangayomi
- mangayomi.debug
- mangayomi.pubcache
- mate.marco
- mate.mate-applets
- mate.mate-control-center
- mate.mate-gsettings-overrides
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-netbook
- mate.mate-notification-daemon
- mate.mate-panel
- mate.mate-panel-with-applets
- mate.mate-power-manager
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-session-manager
- mate.mate-settings-daemon-wrapped
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-utils
- mate.mate-wayland-session
- memento
- metacity
- minitube
- mnemosyne
- mnemosyne.dist
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-handler
- mpv-unwrapped
- mpv-unwrapped.dev
- mpv-unwrapped.doc
- mpv-unwrapped.man
- mpvScripts.inhibit-gnome
- mpvScripts.mpris
- mpvpaper
- musicpod
- musicpod.debug
- musicpod.pubcache
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- oneanime
- oneanime.debug
- oneanime.pubcache
- photoqt
- piliplus
- piliplus.debug
- piliplus.pubcache
- pipe-viewer
- pipe-viewer.devdoc
- pix
- plata-theme
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
- python312Packages.flet-cli
- python312Packages.flet-cli.dist
- python312Packages.flet-desktop
- python312Packages.flet-desktop.dist
- python312Packages.flet-web
- python312Packages.flet-web.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.python-xapp
- python313Packages.flet-cli
- python313Packages.flet-cli.dist
- python313Packages.flet-desktop
- python313Packages.flet-desktop.dist
- python313Packages.flet-web
- python313Packages.flet-web.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.python-xapp
- qimgv
- qtgreet
- radio-cli
- radioboat
- rssguard
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotube
- sticky
- sublime-music
- sublime-music.dist
- subtitleedit
- supersonic
- supersonic-wayland
- termusic
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- tomato-c
- tsukimi
- vidcutter
- vidcutter.dist
- warpinator
- wiliwili
- wtwitch
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xfce.xfwm4
- xfce.xfwm4.dev
- xmonad_log_applet_mate
- xorg.libXpresent
- xorg.libXpresent.dev
- xreader
- xviewer
- youtube-tui
- ytfzf

---

Error logs: `aarch64-linux`

ytui-music
<pre>219 |                     playlist_state = &mut (&mut (*state_ptr)).playlistbar.1;
    |                                           +++++             +

error: implicit autoref creates a reference to the dereference of a raw pointer
   --> front-end/src/ui/mod.rs:220:41
    |
220 |                     artist_state = &mut (*state_ptr).artistbar.1;
    |                                         ^^---------^^^^^^^^^^^
    |                                           |
    |                                           this raw pointer has type `*mut std::sync::MutexGuard<'_, State<'_>>`
    |
    = note: creating a reference requires the pointer target to be valid and imposes aliasing requirements
    = note: references are created through calls to explicit `Deref(Mut)::deref(_mut)` implementations
help: try using a raw pointer method instead; or if this reference is intentional, make it explicit
    |
220 |                     artist_state = &mut (&mut (*state_ptr)).artistbar.1;
    |                                         +++++             +

warning: `ytui_music` (bin "ytui_music") generated 3 warnings
error: could not compile `ytui_music` (bin "ytui_music") due to 3 previous errors; 3 warnings emitted</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- xorg.libXpresent
- xorg.libXpresent.dev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- xorg.libXpresent
- xorg.libXpresent.dev
