From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] xfsprogs: patch python shebangs for `xfs_scrub_all` and `xfs_protofile`
Date: Thu, 05 Feb 2026 23:11:50 +0000
Message-ID: <468798.r3759897431@nixpkgs.nixlore.dev>
In-Reply-To: <468798@nixpkgs.nixlore.dev>
References: <468798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468798#pullrequestreview-3759897431
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> **Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

At the moment, [the “Changes acceptable for releases” section of `CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/27405ba05e6a42f5040bd1b884d92b36240ad2a9/CONTRIBUTING.md#changes-acceptable-for-releases)

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations.
> Here are some examples of changes that are okay to backport:
> - ✔️ New packages, modules and functions
> - ✔️ Security fixes
> - ✔️ Package version updates
>   - ✔️ Patch versions with fixes
>   - ✔️ Minor versions with new functionality, but no breaking changes

The changes in this pull request appear to be a bug fix so I think that they are acceptable for backporting.

I tested out 79d63ae6033cd89ef2112d1d715c5bc081bcd625 (this pull request’s commit’s parent commit) on NixOS. I can confirm that `xfs_scrub_all` and `xfs_protofile` could not be run due to them using `/usr/bin/python3` shebangs. I then tested out this pull request on NixOS. I can confirm that this pull request fixes that issue.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468798`
Commit: `96dde2751bd4bd96fca09949c38395c0d55e7c65`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests
- ventoy-full
- ventoy-full-gtk
- ventoy-full-qt

  :white_check_mark: 224 packages built:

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
- astal.mpris
- ayatana-indicator-datetime
- blivet-gui
- blivet-gui.dist
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- calamares
- calamares-nixos
- calamares.debug
- calls
- calls.devdoc
- cantata
- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- charliecloud
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- copacetic
- devcontainer
- docker (docker_28)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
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
- fn-cli
- folks
- folks.dev
- folks.devdoc
- geary
- gefyra
- gitg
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
- grilo-plugins
- gvfs
- gvfs.debug
- hardinfo2
- hot-resize
- hyprpanel
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libxfs (libxfs.bin, libxfs.dev, libxfs.doc, xfsprogs.dev)
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- mate.mate-utils
- mate.mate-utils.man
- matrix-gtk-theme
- mediawriter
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
- ns-usbloader
- pantheon.elementary-calendar
- pantheon.elementary-greeter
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
- python312Packages.blivet
- python312Packages.blivet.dist
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- spaceFM
- stratisd
- stratisd.initrd
- swaynotificationcenter
- swaysettings
- tests.devShellTools.nixos
- themechanger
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
- vifm-full
- vimix-gtk-themes
- wipefreespace
- wrkflw
- xfsdump
- xfsprogs
- xfsprogs.bin
- xfsprogs.doc
- xfstests

Reviewed-by: Jayman2000 <Jayman2000@users.noreply.github.com>
