From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.19.1 -> 7.0
Date: Mon, 11 May 2026 12:48:03 +0000
Message-ID: <518634.r4263738955@nixpkgs.nixlore.dev>
In-Reply-To: <518634@nixpkgs.nixlore.dev>
References: <518634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518634#pullrequestreview-4263738955
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/da5ad661ba4e5ef59ba743f0d112cbc30e474f32/pkgs#package-updates

Everything below built/tested on `x86_64-linux` after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/518634/commits/97c68e5d5cac7af2d1bda3f8449f821b9f404961) onto [upcoming nixos-unstable](https://github.com/NixOS/nixpkgs/tree/da5ad661ba4e5ef59ba743f0d112cbc30e474f32).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [x] all depending packages build  (*see below*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [x] license still matches upstream
- [x] `mkfs.btrfs` works, result can be mounted/used
- [x] `btrfs subvolume` subcommands `create`, `snapshot`, `delete`, `sync` do what they promise to do

##### Comments

In contrast to [@trofi 's report](https://github.com/NixOS/nixpkgs/pull/518634#issuecomment-4415209328), my `nixpkgs-review` builds much more (on `x86_64-linux`), see below.

`python314Packages.btrsync` also [fails to build on Hydra](https://hydra.nixos.org/build/326880147).

#### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `8e35f10b5827ae7830abdd4cc6e2c7b57d0a0fbe`

---
##### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- CuboCore.corestuff
- xmonad_log_applet

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- python314Packages.btrsync
- python314Packages.btrsync.dist

  :white_check_mark: 292 packages built:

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
- adapta-gtk-theme
- airlift
- airlift.dist
- almanah
- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- astal.mpris
- ayatana-indicator-datetime
- bees
- blivet-gui
- blivet-gui.dist
- btrbk
- btrfs-assistant
- btrfs-auto-snapshot
- btrfs-list
- btrfs-progs
- btrfs-progs.debug
- btrfs-progs.dev
- btrfs-progs.lib
- btrfs-progs.man
- btrfs-snap
- btrsync (python313Packages.btrsync)
- btrsync.dist (python313Packages.btrsync.dist)
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- buildah
- buildah-unwrapped
- buildah-unwrapped.man
- buildah.man
- calamares
- calamares-nixos
- calamares-nixos.debug
- calamares.debug
- calls
- calls.devdoc
- cantata
- charliecloud
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- clickable
- clickable.dist
- containerd
- containerd.doc
- containerd.man
- copacetic
- cri-o
- cri-o-unwrapped
- cri-o-unwrapped.man
- cri-o.man
- dduper
- devcontainer
- dive
- docker
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- docker_28
- dockle
- endeavour
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- exaile
- flintlock
- fn-cli
- folks
- folks.dev
- folks.devdoc
- geary
- gefyra
- gitg
- glances
- glances.dist
- glusterfs
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-control-center.debug
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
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
- gomanagedocker
- gparted-full
- grilo-plugins
- gvfs
- gvfs.debug
- handheld-daemon
- handheld-daemon.dist
- hardinfo2
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- hot-resize
- hyprpanel
- k3s
- k3s_1_33
- k3s_1_34
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- kraft
- krunvm
- kubeclarity
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate-control-center
- mate-panel-with-applets
- mate-settings-daemon-wrapped
- mate-settings-daemon-wrapped.man
- mate-utils
- mate-utils.man
- matrix-gtk-theme
- mediawriter
- mkosi
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- mkosi.dist
- mkosi.man
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- nfs-ganesha
- nfs-ganesha.man
- nfs-ganesha.tools
- nix-prefetch-docker
- nomad-driver-containerd
- ns-usbloader
- nvfetcher
- ostree-rs-ext
- out-of-tree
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
- pipework
- planify
- plasticity
- podman
- podman-desktop
- podman.man
- python313Packages.blivet
- python313Packages.blivet.dist
- python313Packages.btrfsutil
- python313Packages.btrfsutil.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- python314Packages.ansible-builder
- python314Packages.ansible-builder.dist
- python314Packages.blivet
- python314Packages.blivet.dist
- python314Packages.btrfsutil
- python314Packages.btrfsutil.dist
- python314Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- ramalama
- ramalama.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- sh4d0wup
- skopeo
- skopeo.man
- snapper
- snapper-gui
- snapper-gui.dist
- snouty
- swaynotificationcenter
- swaysettings
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- themechanger
- timeshift
- timeshift.man
- tokyonight-gtk-theme
- totem
- tparted
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- usbimager
- usermount
- valent
- veracrypt
- vifm-full
- vimix-gtk-themes
- werf
- wrkflw

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
