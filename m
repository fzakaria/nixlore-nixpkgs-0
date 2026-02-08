From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: move NIX_LDFLAGS into env for structuredAttrs (t-z)
Date: Sun, 08 Feb 2026 19:30:44 +0000
Message-ID: <486082.c3868051112@nixpkgs.nixlore.dev>
In-Reply-To: <486082@nixpkgs.nixlore.dev>
References: <486082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486082#issuecomment-3868051112
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486082`
Commit: `49e3eb51bdcfcca09ac464340b230e86ff7b532e`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 8 packages failed to build:

- midivisualizer
- obs-studio-plugins.distroav
- obs-studio-plugins.obs-color-monitor
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python314Packages.pytmx
- python314Packages.pytmx.dist
- python314Packages.sss

  :white_check_mark: 626 packages built:

- adapta-gtk-theme
- adenum
- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- almanah
- alpaca
- anilibria-winmaclinux
- animeko
- ankama-launcher
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- astal.mpris
- audiobookshelf
- auto-editor
- autofs5
- ayatana-indicator-datetime
- bottles
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- calls
- calls.devdoc
- cantata
- castero
- castero.dist
- cat9-wrapped
- cheese
- cheese.devdoc
- cheese.man
- cifs-utils
- cifs-utils.bin
- cifs-utils.dev
- cifs-utils.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- ctune
- devmode
- durden-wrapped
- eaglemode
- endeavour
- enum4linux
- enum4linux-ng
- enum4linux-ng.dist
- escrotum
- escrotum.dist
- escrotum.man
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- exactaudiocopy
- far2l
- ffcast
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg-full.bin (ffmpeg_8-full.bin)
- ffmpeg-full.data (ffmpeg_8-full.data)
- ffmpeg-full.dev (ffmpeg_8-full.dev)
- ffmpeg-full.doc (ffmpeg_8-full.doc)
- ffmpeg-full.lib (ffmpeg_8-full.lib)
- ffmpeg-full.man (ffmpeg_8-full.man)
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.lib
- ffmpeg_6-full
- ffmpeg_6-full.bin
- ffmpeg_6-full.data
- ffmpeg_6-full.dev
- ffmpeg_6-full.doc
- ffmpeg_6-full.lib
- ffmpeg_6-full.man
- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- ffsubsync
- ffsubsync.dist
- folks
- folks.dev
- folks.devdoc
- freeipa
- geary
- gef
- gemrb
- git-sim
- git-sim.dist
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-commander
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-flashback
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-online-accounts.debug
- gnome-online-accounts.dev
- gnome-online-accounts.devdoc
- gnome-online-accounts.man
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-photos
- gnome-photos.installedTests
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.gvfs
- gnome.gvfs.debug
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gopro-tool
- grilo-plugins
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- gvfs
- gvfs.debug
- handbrake
- hyprpanel
- imagination
- immich
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- kaffeine
- kdePackages.dolphin
- kdePackages.dolphin-plugins
- kdePackages.dolphin-plugins.debug
- kdePackages.dolphin-plugins.dev
- kdePackages.dolphin-plugins.devtools
- kdePackages.dolphin.debug
- kdePackages.dolphin.dev
- kdePackages.dolphin.devtools
- kdePackages.elisa
- kdePackages.elisa.debug
- kdePackages.elisa.dev
- kdePackages.elisa.devtools
- kdePackages.kasts
- kdePackages.kasts.debug
- kdePackages.kasts.dev
- kdePackages.kasts.devtools
- kdePackages.kdenetwork-filesharing
- kdePackages.kdenetwork-filesharing.debug
- kdePackages.kdenetwork-filesharing.dev
- kdePackages.kdenetwork-filesharing.devtools
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.khelpcenter
- kdePackages.khelpcenter.debug
- kdePackages.khelpcenter.dev
- kdePackages.khelpcenter.devtools
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- kdePackages.kio-extras
- kdePackages.kio-extras-kf5
- kdePackages.kio-extras.debug
- kdePackages.kio-extras.dev
- kdePackages.kio-extras.devtools
- kdePackages.kio-fuse
- kdePackages.kio-fuse.debug
- kdePackages.kio-fuse.dev
- kdePackages.kio-fuse.devtools
- kdePackages.koi
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.phonon-vlc
- kdePackages.phonon-vlc.debug
- kdePackages.phonon-vlc.dev
- kdePackages.phonon-vlc.devtools
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.xdg-desktop-portal-kde
- kdePackages.xdg-desktop-portal-kde.debug
- kdePackages.xdg-desktop-portal-kde.dev
- kdePackages.xdg-desktop-portal-kde.devtools
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- kphotoalbum
- lacus
- lacus.dist
- ldb
- ldb.dev
- legba
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libsForQt5.phonon-backend-vlc (plasma5Packages.phonon-backend-vlc)
- libvlc
- libvlcpp
- liquidsoap
- lomiri.lomiri-filemanager-app
- ltspice
- lutris
- lutris-free
- manim
- manim-slides
- manim-slides.dist
- manim.dist
- marble-shell-theme
- matrix-gtk-theme
- megaglest
- mfaomp
- minitube
- mojave-gtk-theme
- mpd
- mpd.doc
- mpd.man
- mpvScripts.autosubsync-mpv
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- newelle
- nordic
- nordic.sddm
- ns-usbloader
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio.debug
- open-webui
- open-webui.dist
- owncast
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- peek
- phosh
- phosh-mobile-settings
- php82Extensions.smbclient
- php83Extensions.smbclient
- phpExtensions.smbclient (php84Extensions.smbclient)
- php85Extensions.smbclient
- pipelight
- pipeworld-wrapped
- planify
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- plasticity
- playonlinux
- printrun
- printrun.dist
- prio-wrapped
- pwntools (python313Packages.pwntools)
- pwntools.dist (python313Packages.pwntools.dist)
- pympress
- pympress.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pysmbc
- python313Packages.pysmbc.dist
- python313Packages.python-vlc
- python313Packages.python-vlc.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.sss
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torch-pitch-shift
- python313Packages.torch-pitch-shift.dist
- python313Packages.torchaudio
- python313Packages.torchaudio.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unicorn
- python313Packages.unicorn-angr
- python313Packages.unicorn-angr.dist
- python313Packages.unicorn.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.aigpy
- python314Packages.aigpy.dist
- python314Packages.auditok
- python314Packages.auditok.dist
- python314Packages.encodec
- python314Packages.encodec.dist
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.gradio.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.manimgl
- python314Packages.manimgl.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.moderngl-window
- python314Packages.moderngl-window.dist
- python314Packages.pwntools
- python314Packages.pwntools.dist
- python314Packages.pydub
- python314Packages.pydub.dist
- python314Packages.pyglet
- python314Packages.pyglet.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.pysmbc
- python314Packages.pysmbc.dist
- python314Packages.python-vlc
- python314Packages.python-vlc.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.speechbrain
- python314Packages.speechbrain.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torch-pitch-shift
- python314Packages.torch-pitch-shift.dist
- python314Packages.torchaudio
- python314Packages.torchaudio.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unicorn
- python314Packages.unicorn-angr
- python314Packages.unicorn-angr.dist
- python314Packages.unicorn.dist
- q4wine
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rapidraw
- realmd
- reaper
- rembg
- rembg.dist
- restream
- rmount
- rofi-screenshot
- roon-server
- samba (samba4)
- samba.dev (samba4.dev)
- samba.man (samba4.man)
- smbnetfs
- sssd
- swaynotificationcenter
- system-config-printer
- szurubooru.server
- szurubooru.server.dist
- termscp
- tests.home-assistant-component-tests.tami4
- tevent
- thc-hydra
- themechanger
- tidal-dl
- tidal-dl.dist
- tokyonight-gtk-theme
- tone
- totem
- tts
- tts.dist
- unicorn
- unicorn-angr
- utterly-nord-plasma
- valent
- vimix-gtk-themes
- vkd3d
- vkd3d-proton
- vkd3d-proton.dev
- vkd3d.dev
- vkd3d.lib
- vlc
- vlc-bittorrent
- vllm
- vllm.dist
- watchexec
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wine (winePackages.full, winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64 (wine64Packages.full, wine64Packages.stableFull)
- wine64Packages.stagingFull
- wine64Packages.unstableFull
- wine64Packages.waylandFull
- winePackages.unstableFull
- wineWow64Packages.full (wineWow64Packages.stableFull)
- wineWow64Packages.stagingFull
- wineWow64Packages.unstableFull
- wineWow64Packages.waylandFull
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.stagingFull
- wineWowPackages.unstableFull
- wineWowPackages.waylandFull
- wlr-layout-ui
- wlr-layout-ui.dist
- xarcan
- zrythm

---

Error logs: `x86_64-linux`

midivisualizer
<pre>/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_result_get_error_message&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_compiler_release&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_compile_options_initialize&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_result_get_compilation_status&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_compile_options_set_target_env&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_compile_options_set_optimization_level&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_result_release&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_compile_options_set_target_spirv&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_result_get_bytes&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_result_get_num_warnings&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_compile_options_set_generate_debug_info&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_compiler_initialize&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_result_get_num_errors&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_compile_into_spv&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_result_get_length&#x27;
/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: /nix/store/dnqwnwwfhy28b535pvlvna9rr44ici0d-ffmpeg-full-8.0.1-lib/lib/libavcodec.so: undefined reference to `shaderc_compile_options_release&#x27;
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/MIDIVisualizer.dir/build.make:735: MIDIVisualizer] Error 1
make[1]: *** [CMakeFiles/Makefile2:246: CMakeFiles/MIDIVisualizer.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

obs-studio-plugins.obs-color-monitor
<pre>
    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
