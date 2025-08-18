From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] various: unpin or bump LLVM
Date: Mon, 18 Aug 2025 12:36:34 +0000
Message-ID: <434642.c3196563904@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642#issuecomment-3196563904
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434642`
Commit: `e32980bf70b08514048fcb7dce8064be81860f04`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- kexi
- libsForQt5.kreport
- plasma5Packages.kreport
- trojita

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 22 packages failed to build:

- deepin.deepin-reader
- expidus.calculator
- expidus.calculator.debug
- expidus.calculator.pubcache
- expidus.file-manager
- expidus.file-manager.debug
- expidus.file-manager.pubcache
- flutterPackages-source.v3_24
- flutterPackages-source.v3_27
- flutterPackages-source.v3_29
- kgeotag
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- libsForQt5.marble (plasma5Packages.marble)
- libsForQt5.marble.dev (plasma5Packages.marble.dev)
- mathematica
- mathematica-cuda
- mathematica-webdoc
- mathematica-webdoc-cuda
- python312Packages.pywebview
- python312Packages.pywebview.dist
- sonic-pi
- zombietrackergps

  :white_check_mark: 256 packages built:

- androidenv.androidPkgs.emulator
- androidenv.androidPkgs.tools
- androidenv.test-suite
- bloaty
- breath-theme
- c2ffi
- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- clipgrab
- colloid-kde
- colloid-kde.sddm
- csound-qt
- deltatouch
- eagle
- faust2sc
- flutterPackages-source.v3_35 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- foxdot (python313Packages.foxdot)
- foxdot.dist (python313Packages.foxdot.dist)
- frescobaldi
- frescobaldi.dist
- gepetto-viewer (python313Packages.gepetto-viewer)
- gepetto-viewer-corba (python313Packages.gepetto-viewer-corba)
- gepetto-viewer-corba.doc (python313Packages.gepetto-viewer-corba.doc)
- gepetto-viewer.bin (python313Packages.gepetto-viewer.bin)
- gepetto-viewer.dev (python313Packages.gepetto-viewer.dev)
- gepetto-viewer.doc (python313Packages.gepetto-viewer.doc)
- gfie
- ghdl-llvm
- gitqlient
- globalprotect-openconnect
- gpsbabel-gui
- gpsbabel-gui.doc
- graphite-kde-theme
- huggle
- inko
- ivm
- jellyfin-media-player
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- kbibtex
- kchmviewer
- kdeltachat
- kiwix
- kmymoney
- kohighlights
- labplot
- latte-dock
- layan-kde
- lgogdownloader-gui
- libsForQt5.akonadi-calendar (plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-calendar-tools.dev (plasma5Packages.akonadi-calendar-tools.dev)
- libsForQt5.akonadi-calendar.dev (plasma5Packages.akonadi-calendar.dev)
- libsForQt5.akonadi-contacts (plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-contacts.dev (plasma5Packages.akonadi-contacts.dev)
- libsForQt5.akonadi-import-wizard (plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-import-wizard.dev (plasma5Packages.akonadi-import-wizard.dev)
- libsForQt5.akonadiconsole (plasma5Packages.akonadiconsole)
- libsForQt5.akregator (plasma5Packages.akregator)
- libsForQt5.akregator.dev (plasma5Packages.akregator.dev)
- libsForQt5.alkimia (plasma5Packages.alkimia)
- libsForQt5.angelfish (plasma5Packages.angelfish)
- libsForQt5.applet-window-appmenu (plasma5Packages.applet-window-appmenu)
- libsForQt5.arianna (plasma5Packages.arianna)
- libsForQt5.aura-browser (plasma5Packages.aura-browser)
- libsForQt5.bismuth (plasma5Packages.bismuth)
- libsForQt5.calendarsupport (plasma5Packages.calendarsupport)
- libsForQt5.calendarsupport.dev (plasma5Packages.calendarsupport.dev)
- libsForQt5.eventviews (plasma5Packages.eventviews)
- libsForQt5.eventviews.dev (plasma5Packages.eventviews.dev)
- libsForQt5.falkon (plasma5Packages.falkon)
- libsForQt5.fcitx5-chinese-addons (plasma5Packages.fcitx5-chinese-addons)
- qt5Full (qt5.full)
- libsForQt5.ghostwriter (plasma5Packages.ghostwriter)
- libsForQt5.incidenceeditor (plasma5Packages.incidenceeditor)
- libsForQt5.incidenceeditor.dev (plasma5Packages.incidenceeditor.dev)
- libsForQt5.kaccounts-providers (plasma5Packages.kaccounts-providers)
- libsForQt5.kaddressbook (plasma5Packages.kaddressbook)
- libsForQt5.kalarm (plasma5Packages.kalarm)
- libsForQt5.kalgebra (plasma5Packages.kalgebra)
- libsForQt5.kalgebra.dev (plasma5Packages.kalgebra.dev)
- libsForQt5.kde-cli-tools (plasma5Packages.kde-cli-tools)
- libsForQt5.kdepim-runtime (plasma5Packages.kdepim-runtime)
- libsForQt5.kdeplasma-addons (plasma5Packages.kdeplasma-addons)
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- libsForQt5.kgpg (plasma5Packages.kgpg)
- libsForQt5.khotkeys (plasma5Packages.khotkeys)
- libsForQt5.khotkeys.bin (plasma5Packages.khotkeys.bin)
- libsForQt5.khotkeys.dev (plasma5Packages.khotkeys.dev)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libsForQt5.kio-gdrive (plasma5Packages.kio-gdrive)
- libsForQt5.kmail-account-wizard (plasma5Packages.kmail-account-wizard)
- libsForQt5.kmailtransport (plasma5Packages.kmailtransport)
- libsForQt5.kmailtransport.dev (plasma5Packages.kmailtransport.dev)
- libsForQt5.kmenuedit (plasma5Packages.kmenuedit)
- libsForQt5.knotes (plasma5Packages.knotes)
- libsForQt5.konqueror (plasma5Packages.konqueror)
- libsForQt5.korganizer (plasma5Packages.korganizer)
- libsForQt5.krohnkite (plasma5Packages.krohnkite)
- libsForQt5.ksystemstats (plasma5Packages.ksystemstats)
- libsForQt5.kwin-dynamic-workspaces (plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (plasma5Packages.kwin-tiling)
- libsForQt5.kzones (plasma5Packages.kzones)
- libsForQt5.libgravatar (plasma5Packages.libgravatar)
- libsForQt5.libgravatar.dev (plasma5Packages.libgravatar.dev)
- libsForQt5.libkdepim (plasma5Packages.libkdepim)
- libsForQt5.libkgapi (plasma5Packages.libkgapi)
- libsForQt5.libksieve (plasma5Packages.libksieve)
- libsForQt5.libksieve.dev (plasma5Packages.libksieve.dev)
- libsForQt5.libksysguard (plasma5Packages.libksysguard)
- libsForQt5.libksysguard.bin (plasma5Packages.libksysguard.bin)
- libsForQt5.libksysguard.dev (plasma5Packages.libksysguard.dev)
- libsForQt5.mailcommon (plasma5Packages.mailcommon)
- libsForQt5.mailcommon.dev (plasma5Packages.mailcommon.dev)
- libsForQt5.mailimporter (plasma5Packages.mailimporter)
- libsForQt5.mauikit-calendar (plasma5Packages.mauikit-calendar)
- libsForQt5.mbox-importer (plasma5Packages.mbox-importer)
- libsForQt5.merkuro (plasma5Packages.merkuro)
- libsForQt5.messagelib (plasma5Packages.messagelib)
- libsForQt5.messagelib.dev (plasma5Packages.messagelib.dev)
- libsForQt5.parachute (plasma5Packages.parachute)
- libsForQt5.pim-data-exporter (plasma5Packages.pim-data-exporter)
- libsForQt5.pim-sieve-editor (plasma5Packages.pim-sieve-editor)
- libsForQt5.pimcommon (plasma5Packages.pimcommon)
- libsForQt5.pimcommon.dev (plasma5Packages.pimcommon.dev)
- libsForQt5.plasma-bigscreen (plasma5Packages.plasma-bigscreen)
- libsForQt5.plasma-browser-integration (plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (plasma5Packages.plasma-disks)
- libsForQt5.plasma-disks.bin (plasma5Packages.plasma-disks.bin)
- libsForQt5.plasma-disks.dev (plasma5Packages.plasma-disks.dev)
- libsForQt5.plasma-mobile (plasma5Packages.plasma-mobile)
- libsForQt5.plasma-remotecontrollers (plasma5Packages.plasma-remotecontrollers)
- libsForQt5.plasma-systemmonitor (plasma5Packages.plasma-systemmonitor)
- libsForQt5.plasma-vault (plasma5Packages.plasma-vault)
- libsForQt5.plasma-workspace (plasma5Packages.plasma-workspace)
- libsForQt5.plasma-workspace.dev (plasma5Packages.plasma-workspace.dev)
- libsForQt5.powerdevil (plasma5Packages.powerdevil)
- qt5.qtwebengine (libsForQt5.qtwebengine)
- qt5.qtwebengine.bin (libsForQt5.qtwebengine.bin)
- qt5.qtwebengine.dev (libsForQt5.qtwebengine.dev)
- qt5.qtwebview (libsForQt5.qtwebview)
- qt5.qtwebview.bin (libsForQt5.qtwebview.bin)
- qt5.qtwebview.dev (libsForQt5.qtwebview.dev)
- libsForQt5.systemsettings (plasma5Packages.systemsettings)
- libsForQt5.systemsettings.bin (plasma5Packages.systemsettings.bin)
- libsForQt5.systemsettings.dev (plasma5Packages.systemsettings.dev)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- libsForQt5.xdg-desktop-portal-kde (plasma5Packages.xdg-desktop-portal-kde)
- libsForQt5.zanshin (plasma5Packages.zanshin)
- lightly-boehs
- lightly-qt
- littlenavmap
- lomiri.morph-browser
- lomiri.morph-browser.doc
- luminanceHDR
- mellowplayer
- merkaartor
- mindforger
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- nmapsi4
- nordic
- nordic.sddm
- notepadqq
- openboard
- openshot-qt
- openshot-qt.dist
- patray
- patray.dist
- pentobi
- plasticity
- postgresql14Packages.pgvecto-rs
- postgresql15Packages.pgvecto-rs
- postgresql16Packages.pgvecto-rs
- psi
- python-qt (python313Packages.python-qt)
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.foxdot
- python312Packages.foxdot.dist
- python312Packages.gepetto-gui
- python312Packages.gepetto-viewer
- python312Packages.gepetto-viewer-corba
- python312Packages.gepetto-viewer-corba.doc
- python312Packages.gepetto-viewer.bin
- python312Packages.gepetto-viewer.dev
- python312Packages.gepetto-viewer.doc
- python312Packages.magicgui
- python312Packages.magicgui.dist
- python312Packages.napari-npe2
- python312Packages.napari-npe2.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python312Packages.pyqt5-stubs
- python312Packages.pyqt5-stubs.dist
- python312Packages.pyside2
- python312Packages.pyside2-tools
- python312Packages.python-qt
- python312Packages.shiboken2
- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.gepetto-gui
- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist
- python313Packages.pyqt5-stubs
- python313Packages.pyqt5-stubs.dist
- python313Packages.pywebview
- python313Packages.pywebview.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- qolibri
- qsyncthingtray
- qutebrowser-qt5
- qutebrowser-qt5.dist
- renderdoc
- renderdoc.dev
- renderdoc.doc
- seafile-client
- semantik
- shadps4
- skrooge
- sl1-to-photon
- sl1-to-photon.dist
- stremio
- subsurface
- supercollider
- supercollider-with-plugins
- supercollider-with-sc3-plugins
- supercolliderPlugins.sc3-plugins
- supercollider_scel
- tageditor
- teamspeak3
- tellico
- terra
- terra.bin
- terra.dev
- terra.static
- tetragon
- tracee
- tracee.lib
- tracee.share
- tribler
- vivisect
- vivisect.dist
- wacomtablet
- wasmedge
- webmacs
- webmacs.dist
- whatsie
- yacas-gui
- zeal (zeal-qt5)

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- kexi
- libsForQt5.kreport
- plasma5Packages.kreport
- trojita

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 16 packages failed to build:

- androidenv.androidPkgs.emulator
- deepin.deepin-reader
- expidus.calculator
- expidus.calculator.debug
- expidus.calculator.pubcache
- expidus.file-manager
- expidus.file-manager.debug
- expidus.file-manager.pubcache
- flutterPackages-source.v3_24
- flutterPackages-source.v3_27
- flutterPackages-source.v3_29
- kgeotag
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- libsForQt5.marble (plasma5Packages.marble)
- libsForQt5.marble.dev (plasma5Packages.marble.dev)
- zombietrackergps

  :white_check_mark: 242 packages built:

- bloaty
- breath-theme
- c2ffi
- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- clipgrab
- colloid-kde
- colloid-kde.sddm
- csound-qt
- deltatouch
- faust2sc
- flutterPackages-source.v3_35 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- foxdot (python313Packages.foxdot)
- foxdot.dist (python313Packages.foxdot.dist)
- frescobaldi
- frescobaldi.dist
- gepetto-viewer (python313Packages.gepetto-viewer)
- gepetto-viewer-corba (python313Packages.gepetto-viewer-corba)
- gepetto-viewer-corba.doc (python313Packages.gepetto-viewer-corba.doc)
- gepetto-viewer.bin (python313Packages.gepetto-viewer.bin)
- gepetto-viewer.dev (python313Packages.gepetto-viewer.dev)
- gepetto-viewer.doc (python313Packages.gepetto-viewer.doc)
- gitqlient
- globalprotect-openconnect
- gpsbabel-gui
- gpsbabel-gui.doc
- graphite-kde-theme
- inko
- ivm
- jellyfin-media-player
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- kbibtex
- kchmviewer
- kdeltachat
- kiwix
- kmymoney
- kohighlights
- labplot
- latte-dock
- layan-kde
- lgogdownloader-gui
- libsForQt5.akonadi-calendar (plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-calendar-tools.dev (plasma5Packages.akonadi-calendar-tools.dev)
- libsForQt5.akonadi-calendar.dev (plasma5Packages.akonadi-calendar.dev)
- libsForQt5.akonadi-contacts (plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-contacts.dev (plasma5Packages.akonadi-contacts.dev)
- libsForQt5.akonadi-import-wizard (plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-import-wizard.dev (plasma5Packages.akonadi-import-wizard.dev)
- libsForQt5.akonadiconsole (plasma5Packages.akonadiconsole)
- libsForQt5.akregator (plasma5Packages.akregator)
- libsForQt5.akregator.dev (plasma5Packages.akregator.dev)
- libsForQt5.alkimia (plasma5Packages.alkimia)
- libsForQt5.angelfish (plasma5Packages.angelfish)
- libsForQt5.applet-window-appmenu (plasma5Packages.applet-window-appmenu)
- libsForQt5.arianna (plasma5Packages.arianna)
- libsForQt5.aura-browser (plasma5Packages.aura-browser)
- libsForQt5.bismuth (plasma5Packages.bismuth)
- libsForQt5.calendarsupport (plasma5Packages.calendarsupport)
- libsForQt5.calendarsupport.dev (plasma5Packages.calendarsupport.dev)
- libsForQt5.eventviews (plasma5Packages.eventviews)
- libsForQt5.eventviews.dev (plasma5Packages.eventviews.dev)
- libsForQt5.falkon (plasma5Packages.falkon)
- libsForQt5.fcitx5-chinese-addons (plasma5Packages.fcitx5-chinese-addons)
- qt5Full (qt5.full)
- libsForQt5.ghostwriter (plasma5Packages.ghostwriter)
- libsForQt5.incidenceeditor (plasma5Packages.incidenceeditor)
- libsForQt5.incidenceeditor.dev (plasma5Packages.incidenceeditor.dev)
- libsForQt5.kaccounts-providers (plasma5Packages.kaccounts-providers)
- libsForQt5.kaddressbook (plasma5Packages.kaddressbook)
- libsForQt5.kalarm (plasma5Packages.kalarm)
- libsForQt5.kalgebra (plasma5Packages.kalgebra)
- libsForQt5.kalgebra.dev (plasma5Packages.kalgebra.dev)
- libsForQt5.kde-cli-tools (plasma5Packages.kde-cli-tools)
- libsForQt5.kdepim-runtime (plasma5Packages.kdepim-runtime)
- libsForQt5.kdeplasma-addons (plasma5Packages.kdeplasma-addons)
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- libsForQt5.kgpg (plasma5Packages.kgpg)
- libsForQt5.khotkeys (plasma5Packages.khotkeys)
- libsForQt5.khotkeys.bin (plasma5Packages.khotkeys.bin)
- libsForQt5.khotkeys.dev (plasma5Packages.khotkeys.dev)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libsForQt5.kio-gdrive (plasma5Packages.kio-gdrive)
- libsForQt5.kmail-account-wizard (plasma5Packages.kmail-account-wizard)
- libsForQt5.kmailtransport (plasma5Packages.kmailtransport)
- libsForQt5.kmailtransport.dev (plasma5Packages.kmailtransport.dev)
- libsForQt5.kmenuedit (plasma5Packages.kmenuedit)
- libsForQt5.knotes (plasma5Packages.knotes)
- libsForQt5.konqueror (plasma5Packages.konqueror)
- libsForQt5.korganizer (plasma5Packages.korganizer)
- libsForQt5.krohnkite (plasma5Packages.krohnkite)
- libsForQt5.ksystemstats (plasma5Packages.ksystemstats)
- libsForQt5.kwin-dynamic-workspaces (plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (plasma5Packages.kwin-tiling)
- libsForQt5.kzones (plasma5Packages.kzones)
- libsForQt5.libgravatar (plasma5Packages.libgravatar)
- libsForQt5.libgravatar.dev (plasma5Packages.libgravatar.dev)
- libsForQt5.libkdepim (plasma5Packages.libkdepim)
- libsForQt5.libkgapi (plasma5Packages.libkgapi)
- libsForQt5.libksieve (plasma5Packages.libksieve)
- libsForQt5.libksieve.dev (plasma5Packages.libksieve.dev)
- libsForQt5.libksysguard (plasma5Packages.libksysguard)
- libsForQt5.libksysguard.bin (plasma5Packages.libksysguard.bin)
- libsForQt5.libksysguard.dev (plasma5Packages.libksysguard.dev)
- libsForQt5.mailcommon (plasma5Packages.mailcommon)
- libsForQt5.mailcommon.dev (plasma5Packages.mailcommon.dev)
- libsForQt5.mailimporter (plasma5Packages.mailimporter)
- libsForQt5.mauikit-calendar (plasma5Packages.mauikit-calendar)
- libsForQt5.mbox-importer (plasma5Packages.mbox-importer)
- libsForQt5.merkuro (plasma5Packages.merkuro)
- libsForQt5.messagelib (plasma5Packages.messagelib)
- libsForQt5.messagelib.dev (plasma5Packages.messagelib.dev)
- libsForQt5.parachute (plasma5Packages.parachute)
- libsForQt5.pim-data-exporter (plasma5Packages.pim-data-exporter)
- libsForQt5.pim-sieve-editor (plasma5Packages.pim-sieve-editor)
- libsForQt5.pimcommon (plasma5Packages.pimcommon)
- libsForQt5.pimcommon.dev (plasma5Packages.pimcommon.dev)
- libsForQt5.plasma-bigscreen (plasma5Packages.plasma-bigscreen)
- libsForQt5.plasma-browser-integration (plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (plasma5Packages.plasma-disks)
- libsForQt5.plasma-disks.bin (plasma5Packages.plasma-disks.bin)
- libsForQt5.plasma-disks.dev (plasma5Packages.plasma-disks.dev)
- libsForQt5.plasma-mobile (plasma5Packages.plasma-mobile)
- libsForQt5.plasma-remotecontrollers (plasma5Packages.plasma-remotecontrollers)
- libsForQt5.plasma-systemmonitor (plasma5Packages.plasma-systemmonitor)
- libsForQt5.plasma-vault (plasma5Packages.plasma-vault)
- libsForQt5.plasma-workspace (plasma5Packages.plasma-workspace)
- libsForQt5.plasma-workspace.dev (plasma5Packages.plasma-workspace.dev)
- libsForQt5.powerdevil (plasma5Packages.powerdevil)
- qt5.qtwebengine (libsForQt5.qtwebengine)
- qt5.qtwebengine.bin (libsForQt5.qtwebengine.bin)
- qt5.qtwebengine.dev (libsForQt5.qtwebengine.dev)
- qt5.qtwebview (libsForQt5.qtwebview)
- qt5.qtwebview.bin (libsForQt5.qtwebview.bin)
- qt5.qtwebview.dev (libsForQt5.qtwebview.dev)
- libsForQt5.systemsettings (plasma5Packages.systemsettings)
- libsForQt5.systemsettings.bin (plasma5Packages.systemsettings.bin)
- libsForQt5.systemsettings.dev (plasma5Packages.systemsettings.dev)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- libsForQt5.xdg-desktop-portal-kde (plasma5Packages.xdg-desktop-portal-kde)
- libsForQt5.zanshin (plasma5Packages.zanshin)
- lightly-boehs
- lightly-qt
- littlenavmap
- lomiri.morph-browser
- lomiri.morph-browser.doc
- luminanceHDR
- mellowplayer
- merkaartor
- mindforger
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- nmapsi4
- nordic
- nordic.sddm
- notepadqq
- openboard
- openshot-qt
- openshot-qt.dist
- patray
- patray.dist
- pentobi
- postgresql14Packages.pgvecto-rs
- postgresql15Packages.pgvecto-rs
- postgresql16Packages.pgvecto-rs
- psi
- python-qt (python313Packages.python-qt)
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.foxdot
- python312Packages.foxdot.dist
- python312Packages.gepetto-gui
- python312Packages.gepetto-viewer
- python312Packages.gepetto-viewer-corba
- python312Packages.gepetto-viewer-corba.doc
- python312Packages.gepetto-viewer.bin
- python312Packages.gepetto-viewer.dev
- python312Packages.gepetto-viewer.doc
- python312Packages.magicgui
- python312Packages.magicgui.dist
- python312Packages.napari-npe2
- python312Packages.napari-npe2.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python312Packages.pyqt5-stubs
- python312Packages.pyqt5-stubs.dist
- python312Packages.pyside2
- python312Packages.pyside2-tools
- python312Packages.python-qt
- python312Packages.pywebview
- python312Packages.pywebview.dist
- python312Packages.shiboken2
- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.gepetto-gui
- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist
- python313Packages.pyqt5-stubs
- python313Packages.pyqt5-stubs.dist
- python313Packages.pywebview
- python313Packages.pywebview.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- qolibri
- qsyncthingtray
- qutebrowser-qt5
- qutebrowser-qt5.dist
- seafile-client
- semantik
- skrooge
- sl1-to-photon
- sl1-to-photon.dist
- sonic-pi
- stremio
- subsurface
- supercollider
- supercollider-with-plugins
- supercollider-with-sc3-plugins
- supercolliderPlugins.sc3-plugins
- supercollider_scel
- tageditor
- tellico
- tetragon
- tracee
- tracee.lib
- tracee.share
- tribler
- vivisect
- vivisect.dist
- wacomtablet
- wasmedge
- webmacs
- webmacs.dist
- whatsie
- yacas-gui
- zeal (zeal-qt5)

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- akkuPackages.wak-htmlprag
- akkuPackages.xyz-modem
- contour
- contour.terminfo
- libcutl
- nmapsi4
- zeal (zeal-qt5)

  :white_check_mark: 368 packages built:

- akkuPackages.TerribleTLS
- akkuPackages.adios
- akkuPackages.aeolus
- akkuPackages.akku
- akkuPackages.akku-r7rs
- akkuPackages.arew-blake3
- akkuPackages.arew-json
- akkuPackages.arvyy-interface
- akkuPackages.arvyy-mustache
- akkuPackages.bcaine-defstruct
- akkuPackages.bcaine-format
- akkuPackages.bcaine-misc-util
- akkuPackages.bcaine-obj
- akkuPackages.bcaine-sld-stub-expand
- akkuPackages.chez-cmark
- akkuPackages.chez-csv
- akkuPackages.chez-docs
- akkuPackages.chez-gl
- akkuPackages.chez-matrices
- akkuPackages.chez-mit
- akkuPackages.chez-scmutils
- akkuPackages.chez-sockets
- akkuPackages.chez-srfi
- akkuPackages.chibi-app
- akkuPackages.chibi-assert
- akkuPackages.chibi-base64
- akkuPackages.chibi-binary-record
- akkuPackages.chibi-bytevector
- akkuPackages.chibi-char-set
- akkuPackages.chibi-char-set-boundary
- akkuPackages.chibi-config
- akkuPackages.chibi-crypto-md5
- akkuPackages.chibi-crypto-rsa
- akkuPackages.chibi-crypto-sha2
- akkuPackages.chibi-diff
- akkuPackages.chibi-edit-distance
- akkuPackages.chibi-filesystem
- akkuPackages.chibi-html-parser
- akkuPackages.chibi-irregex
- akkuPackages.chibi-iset
- akkuPackages.chibi-locale
- akkuPackages.chibi-match
- akkuPackages.chibi-math-prime
- akkuPackages.chibi-math-stats
- akkuPackages.chibi-mime
- akkuPackages.chibi-monad-environment
- akkuPackages.chibi-net-dns
- akkuPackages.chibi-net-smtp
- akkuPackages.chibi-optional
- akkuPackages.chibi-parse
- akkuPackages.chibi-pathname
- akkuPackages.chibi-quoted-printable
- akkuPackages.chibi-regexp
- akkuPackages.chibi-scribble
- akkuPackages.chibi-show
- akkuPackages.chibi-snow-commands
- akkuPackages.chibi-sqlite3
- akkuPackages.chibi-string
- akkuPackages.chibi-sxml
- akkuPackages.chibi-tar
- akkuPackages.chibi-temp-file
- akkuPackages.chibi-term-ansi
- akkuPackages.chibi-term-edit-line
- akkuPackages.chibi-test
- akkuPackages.chibi-uri
- akkuPackages.chibi-xlib
- akkuPackages.chrisoei-cint
- akkuPackages.chrisoei-test
- akkuPackages.comparators
- akkuPackages.compression
- akkuPackages.conjure
- akkuPackages.cyclone-iset
- akkuPackages.cyclone-iset-base
- akkuPackages.cyclone-iset-constructors
- akkuPackages.cyclone-iset-iterators
- akkuPackages.cyclone-iset-optimize
- akkuPackages.dollar-sign
- akkuPackages.edn
- akkuPackages.fisherro-pipe
- akkuPackages.generators
- akkuPackages.guile-lib
- akkuPackages.hashing
- akkuPackages.ijputils
- akkuPackages.image-formats
- akkuPackages.independentresearch-xattr
- akkuPackages.industria
- akkuPackages.ip-address
- akkuPackages.irc-protocol
- akkuPackages.iteratees
- akkuPackages.jkode-sassy
- akkuPackages.json-tools
- akkuPackages.laesare
- akkuPackages.lassik-dockerfile
- akkuPackages.lassik-shell-quote
- akkuPackages.lassik-string-inflection
- akkuPackages.lassik-trivial-tar-writer
- akkuPackages.lassik-unpack-assoc
- akkuPackages.lcs
- akkuPackages.lightweight-testing
- akkuPackages.macduffie-json
- akkuPackages.machine-code
- akkuPackages.monad
- akkuPackages.nanopass
- akkuPackages.nytpu-contracts
- akkuPackages.nytpu-getopt
- akkuPackages.okmij-ssax
- akkuPackages.oleg
- akkuPackages.packrat
- akkuPackages.pfds
- akkuPackages.pfds-alist
- akkuPackages.pfds-bitwise
- akkuPackages.pfds-bounded-balance-tree
- akkuPackages.pfds-deque
- akkuPackages.pfds-difference-list
- akkuPackages.pfds-fector
- akkuPackages.pfds-fingertree
- akkuPackages.pfds-hash-array-mapped-trie
- akkuPackages.pfds-heap
- akkuPackages.pfds-lazy-list
- akkuPackages.pfds-list-helpers
- akkuPackages.pfds-priority-search-queue
- akkuPackages.pfds-queue
- akkuPackages.pfds-sequence
- akkuPackages.pfds-set
- akkuPackages.pfds-vector
- akkuPackages.postgresql
- akkuPackages.quickcheck
- akkuPackages.r6rs-ad
- akkuPackages.r6rs-arithmetic-fixnums
- akkuPackages.r6rs-base
- akkuPackages.r6rs-bytevectors
- akkuPackages.r6rs-control
- akkuPackages.r6rs-enums
- akkuPackages.r6rs-eval
- akkuPackages.r6rs-exceptions
- akkuPackages.r6rs-files
- akkuPackages.r6rs-hashtables
- akkuPackages.r6rs-io-simple
- akkuPackages.r6rs-lists
- akkuPackages.r6rs-monads
- akkuPackages.r6rs-mongodb
- akkuPackages.r6rs-mutable-pairs
- akkuPackages.r6rs-mutable-strings
- akkuPackages.r6rs-pffi
- akkuPackages.r6rs-programs
- akkuPackages.r6rs-protobuf
- akkuPackages.r6rs-psystem
- akkuPackages.r6rs-r5rs
- akkuPackages.r6rs-redis
- akkuPackages.r6rs-slice
- akkuPackages.r6rs-sorting
- akkuPackages.r6rs-thrift
- akkuPackages.r6rs-unicode
- akkuPackages.r6rs-unicode-reference-unicode0
- akkuPackages.r6rs-unicode-reference-unicode1
- akkuPackages.r6rs-unicode-reference-unicode2
- akkuPackages.r6rs-unicode-reference-unicode3
- akkuPackages.r6rs-unicode-reference-unicode4
- akkuPackages.r6rs-usocket
- akkuPackages.racr
- akkuPackages.rapid-and-let
- akkuPackages.rapid-assume
- akkuPackages.rapid-box
- akkuPackages.rapid-comparator
- akkuPackages.rapid-format
- akkuPackages.rapid-generator
- akkuPackages.rapid-identity
- akkuPackages.rapid-list
- akkuPackages.rapid-match
- akkuPackages.rapid-quasiquote
- akkuPackages.rapid-rbtree
- akkuPackages.rapid-receive
- akkuPackages.rapid-test
- akkuPackages.rapid-vector
- akkuPackages.rapid-vicinity
- akkuPackages.rebottled-cl-pdf
- akkuPackages.rebottled-pregexp
- akkuPackages.rebottled-pstk
- akkuPackages.rebottled-schelog
- akkuPackages.retropikzel-scgi
- akkuPackages.riastradh
- akkuPackages.robin-abbrev
- akkuPackages.robin-directory
- akkuPackages.robin-disjoint-set
- akkuPackages.robin-logger
- akkuPackages.robin-statistics
- akkuPackages.robin-text
- akkuPackages.scheme-specs
- akkuPackages.sdl2
- akkuPackages.sdl2-image
- akkuPackages.sdl2-mixer
- akkuPackages.sdl2-obj
- akkuPackages.semver
- akkuPackages.seq
- akkuPackages.slib-alist
- akkuPackages.slib-array-for-each
- akkuPackages.slib-array-interpolate
- akkuPackages.slib-byte
- akkuPackages.slib-byte-number
- akkuPackages.slib-chapter-order
- akkuPackages.slib-charplot
- akkuPackages.slib-coerce
- akkuPackages.slib-color
- akkuPackages.slib-color-space
- akkuPackages.slib-common
- akkuPackages.slib-common-lisp-time
- akkuPackages.slib-common-list-functions
- akkuPackages.slib-daylight
- akkuPackages.slib-determinant
- akkuPackages.slib-directory
- akkuPackages.slib-dynamic
- akkuPackages.slib-factor
- akkuPackages.slib-filename
- akkuPackages.slib-format
- akkuPackages.slib-fourier-transform
- akkuPackages.slib-generic-write
- akkuPackages.slib-line-io
- akkuPackages.slib-math-integer
- akkuPackages.slib-math-real
- akkuPackages.slib-minimize
- akkuPackages.slib-modular
- akkuPackages.slib-nbs-iscc
- akkuPackages.slib-posix-time
- akkuPackages.slib-pprint-file
- akkuPackages.slib-pretty-print
- akkuPackages.slib-printf
- akkuPackages.slib-queue
- akkuPackages.slib-random-inexact
- akkuPackages.slib-rationalize
- akkuPackages.slib-resene
- akkuPackages.slib-rev2-procedures
- akkuPackages.slib-saturate
- akkuPackages.slib-scanf
- akkuPackages.slib-soundex
- akkuPackages.slib-string-case
- akkuPackages.slib-string-port
- akkuPackages.slib-string-search
- akkuPackages.slib-subarray
- akkuPackages.slib-time-core
- akkuPackages.slib-time-zone
- akkuPackages.slib-topological-sort
- akkuPackages.slib-tree
- akkuPackages.slib-tzfile
- akkuPackages.slib-uri
- akkuPackages.slib-wt-tree
- akkuPackages.slib-xml-parse
- akkuPackages.spdx
- akkuPackages.spells
- akkuPackages.srfi-156
- akkuPackages.srfi-166
- akkuPackages.srfi-175
- akkuPackages.srfi-180
- akkuPackages.srfi-197
- akkuPackages.srfi-235
- akkuPackages.srfi-28
- akkuPackages.srfi-42
- akkuPackages.srfi-60
- akkuPackages.srfi-63
- akkuPackages.srfi-78
- akkuPackages.struct-pack
- akkuPackages.thunknyc-expand-braces
- akkuPackages.thunknyc-json
- akkuPackages.ufo-coroutines
- akkuPackages.ufo-match
- akkuPackages.ufo-socket
- akkuPackages.ufo-try
- akkuPackages.uuid
- akkuPackages.wak-common
- akkuPackages.wak-fmt
- akkuPackages.wak-foof-loop
- akkuPackages.wak-irregex
- akkuPackages.wak-parscheme
- akkuPackages.wak-prometheus
- akkuPackages.wak-riastreams
- akkuPackages.wak-syn-param
- akkuPackages.wak-testeez
- akkuPackages.wak-trc-testing
- akkuPackages.wak-wt-tree
- akkuPackages.xitomatl
- akkuPackages.xunit
- akkuPackages.yasos
- akkuPackages.zabavno
- bdep
- bdep.doc
- bdep.man
- bloaty
- bpkg
- bpkg.doc
- bpkg.man
- build2
- build2.dev
- build2.doc
- build2.man
- c2ffi
- chez
- chez-matchable
- chez-srfi
- gepetto-viewer (python313Packages.gepetto-viewer)
- gepetto-viewer-corba (python313Packages.gepetto-viewer-corba)
- gepetto-viewer-corba.doc (python313Packages.gepetto-viewer-corba.doc)
- gepetto-viewer.bin (python313Packages.gepetto-viewer.bin)
- gepetto-viewer.dev (python313Packages.gepetto-viewer.dev)
- gepetto-viewer.doc (python313Packages.gepetto-viewer.doc)
- idris2 (idris2Packages.idris2)
- idris2Packages.idris2Api
- idris2Packages.idris2Lsp
- idris2Packages.pack
- inko
- ivm
- jellyfin-media-player
- kchmviewer
- libbpkg
- libbpkg.dev
- libbpkg.doc
- libbutl
- libbutl.dev
- libbutl.doc
- libodb
- libodb-sqlite
- libodb-sqlite.dev
- libodb-sqlite.doc
- libodb.dev
- libodb.doc
- qt5Full (qt5.full)
- qt5.qtwebengine (libsForQt5.qtwebengine)
- qt5.qtwebengine.bin (libsForQt5.qtwebengine.bin)
- qt5.qtwebengine.dev (libsForQt5.qtwebengine.dev)
- qt5.qtwebview (libsForQt5.qtwebview)
- qt5.qtwebview.bin (libsForQt5.qtwebview.bin)
- qt5.qtwebview.dev (libsForQt5.qtwebview.dev)
- libstudxml
- libstudxml.dev
- libstudxml.doc
- libunicode
- merkaartor
- openshot-qt
- openshot-qt.dist
- python-qt (python313Packages.python-qt)
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.gepetto-gui
- python312Packages.gepetto-viewer
- python312Packages.gepetto-viewer-corba
- python312Packages.gepetto-viewer-corba.doc
- python312Packages.gepetto-viewer.bin
- python312Packages.gepetto-viewer.dev
- python312Packages.gepetto-viewer.doc
- python312Packages.pyqt5-stubs
- python312Packages.pyqt5-stubs.dist
- python312Packages.python-qt
- python312Packages.shiboken2
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.gepetto-gui
- python313Packages.pyqt5-stubs
- python313Packages.pyqt5-stubs.dist
- qolibri
- qutebrowser-qt5
- qutebrowser-qt5.dist
- tageditor
- termbench-pro
- tests.writers.simple.guileR6RS
- vivisect
- vivisect.dist
- vscode-extensions.release-candidate.vscode-scheme-repl
- wasmedge
- webmacs
- webmacs.dist

---

Error logs: `x86_64-linux`

deepin.deepin-reader
<pre>/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
make[1]: *** [Makefile:1800: ut_bookmarkwidget.o] Error 1
make[1]: *** [Makefile:1697: ut_securitydialog.o] Error 1
make[1]: *** [Makefile:1693: ut_scalewidget.o] Error 1
make[1]: *** [Makefile:1646: ut_handlemenu.o] Error 1
In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67:
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
make[1]: *** [Makefile:1858: ut_readerimagethreadpoolmanager.o] Error 1
make[1]: *** [Makefile:1822: ut_catalogwidget.o] Error 1
make[1]: *** [Makefile:1681: ut_scalemenu.o] Error 1
make[1]: *** [Makefile:1729: ut_slidewidget.o] Error 1
In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67:
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
make[1]: *** [Makefile:1659: ut_pagingwidget.o] Error 1
make[1]: *** [Makefile:1853: ut_noteswidget.o] Error 1
make[1]: *** [Makefile:1834: ut_notesdelegate.o] Error 1
make[1]: Leaving directory '/build/source/tests'
make: *** [Makefile:135: sub-tests-make_first-ordered] Error 2</pre>

libsForQt5.kdev-python
<pre>/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/pyconfig.h:24:9: warning: "ALIGNOF_MAX_ALIGN_T" redefined
   24 | #define ALIGNOF_MAX_ALIGN_T 16
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/pyport.h:602:12: note: this is the location of the previous definition
  602 | #   define ALIGNOF_MAX_ALIGN_T _Alignof(long double)
      |            ^~~~~~~~~~~~~~~~~~~
/build/kdev-python-23.08.5/parser/astbuilder.cpp: In member function 'Python::CodeAst::Ptr Python::AstBuilder::parse(const QUrl&, QString&)':
/build/kdev-python-23.08.5/parser/astbuilder.cpp:96:5: warning: 'Py_NoSiteFlag' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   96 |     Py_NoSiteFlag = 1;
      |     ^~~~~~~~~~~~~
In file included from /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/Python.h:76,
                 from /build/kdev-python-23.08.5/parser/python_header.h:21:
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13/cpython/pydebug.h:14:37: note: declared here
   14 | Py_DEPRECATED(3.12) PyAPI_DATA(int) Py_NoSiteFlag;
      |                                     ^~~~~~~~~~~~~
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:183: parser/CMakeFiles/kdevpythonparser.dir/asttransformer.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:169: parser/CMakeFiles/kdevpythonparser.dir/astbuilder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:732: parser/CMakeFiles/kdevpythonparser.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

libsForQt5.marble
<pre>[ 94%] Built target RouteRequestTest
[ 94%] Built target GeoDataTreeModelTest
[ 94%] Built target RenderPluginModelTest
[ 94%] Built target TestLatLonQuad
[ 94%] Built target TestCamera
[ 94%] Built target ScreenGraphicsItemTest
[ 94%] Linking CXX executable TestGeoDataLatLonAltBox
[ 94%] Built target MarbleWidgetTest
[ 94%] Built target FrameGraphicsItemTest
[ 94%] Built target TestGxTimeSpan
[ 94%] Built target TestGeoDataTrack
[ 94%] Built target AbstractFloatItemTest
[ 94%] Linking CXX executable AbstractDataPluginModelTest
[ 94%] Built target AbstractDataPluginTest
[ 94%] Built target BillboardGraphicsItemTest
[ 94%] Built target TestGeoDataLatLonAltBox
[ 94%] Built target AbstractDataPluginModelTest
[ 94%] Linking CXX executable TestGeoDataCoordinates
[ 94%] Built target TestGeoDataCoordinates
make: *** [Makefile:166: all] Error 2</pre>

python312Packages.pywebview
<pre>Traceback (most recent call last):
  File "/build/source/webview/guilib.py", line 37, in import_gtk
    import webview.platforms.gtk as guilib
  File "/build/source/webview/platforms/gtk.py", line 22, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/iv7pjzzrjmbsxlxsxkd208kq46r8xra0-python3.12-pygobject-3.50.0/lib/python3.12/site-packages/gi/__init__.py", line 122, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
ERROR    pywebview:util.py:116 assert 0 == 1
 +  where 0 = len([])
Traceback (most recent call last):
  File "/build/source/tests/util.py", line 112, in thread
    thread_func(window, *thread_param)
  File "/build/source/tests/test_cookies.py", line 26, in get_cookies_test
    assert len(cookies) == 1
AssertionError: assert 0 == 1
 +  where 0 = len([])
=========================== short test summary info ============================
FAILED tests/test_cookies.py::test_get_cookies - Failed: Traceback (most recent call last):
====== 1 failed, 64 passed, 3 skipped, 1 deselected in 190.73s (0:03:10) =======</pre>

sonic-pi
<pre>self-connect-mode is "Don't restrict self connect requests"
Cannot create RT messagebuffer thread: Operation not permitted (1)
Retrying messagebuffer thread without RT scheduling
Cannot create messagebuffer thread: Operation not permitted (1)
Cannot create RT messagebuffer thread: Operation not permitted (1)
Retrying messagebuffer thread without RT scheduling
Cannot create messagebuffer thread: Operation not permitted (1)
Cannot create RT messagebuffer thread: Operation not permitted (1)
Retrying messagebuffer thread without RT scheduling
Cannot create messagebuffer thread: Operation not permitted (1)
Cannot lock down 107341340 byte memory area (Cannot allocate memory)
Cannot create thread res = 1
JackMessageBuffer::Create cannot start thread
Cannot create message buffer
Cannot create thread res = 1
Cannot start thread
JackServer::Start() failed with -1
Failed to start server
parallel: This job finished:
jackd -rd dummy</pre>

---

Error logs: `aarch64-linux`

androidenv.androidPkgs.emulator
<pre>https://cache.nixos.org/583g3wjwkqhl6002n56gwggdx91yp7sf.narinfo
https://cache.nixos.org/3m6p2rsbr3srhj2n7x4lc5fsh8059xjv.narinfo
https://cache.nixos.org/3z48yrkcih23hg1g8nl7kljxm9zld60q.narinfo
https://cache.nixos.org/qp2dybk0g64fnrsplvz6x0xg5g6wbng9.narinfo
https://cache.nixos.org/wa6n46mrd3708kbyd87dgdszax3xd48x.narinfo
https://cache.nixos.org/nar/09mmddbm60jjd36nrigr6b3rm75zv686j7wxh04vrzr6zvzgimj7.nar.xz
https://cache.nixos.org/nar/1nx2f7pzxg69xnz9lbxss0zyc1rlnagf3l7qvny26x7n7d2jl9w1.nar.xz
https://cache.nixos.org/nar/0dgb8dpf7cprnl418nlabs7wmsk5r61ga387i4ibs271wi9gmf1a.nar.xz
https://cache.nixos.org/nar/1c7ip36kvli5p7pbjq9d773a46bkk1pshi6163c6lv2yr9h09p8p.nar.xz
https://cache.nixos.org/nar/1dn8g1gxdbdgd4ps3jbll58sbvp6d38i9dkjs7jnvq1c09nkhb3l.nar.xz
https://cache.nixos.org/7rmngrd2vcpxh75j4ylgrmzk52mvd3ny.narinfo
https://nix-community.cachix.org/7rmngrd2vcpxh75j4ylgrmzk52mvd3ny.narinfo
https://temp-cache.nix-community.org/7rmngrd2vcpxh75j4ylgrmzk52mvd3ny.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
android-sdk-emulator did not have any sources available for os=linux, arch=aarch64.
Are packages available for this architecture?</pre>

deepin.deepin-reader
<pre>make[1]: *** [Makefile:1646: ut_handlemenu.o] Error 1
widgets/ut_findwidget.cpp: At global scope:
widgets/ut_findwidget.cpp:58:6: warning: 'void {anonymous}::setEditAlert_stub(const int&)' defined but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-function-Wunused-function8;;]
   58 | void setEditAlert_stub(const int &)
      |      ^~~~~~~~~~~~~~~~~
make[1]: *** [Makefile:1635: ut_findwidget.o] Error 1
make[1]: *** [Makefile:1681: ut_scalemenu.o] Error 1
make[1]: *** [Makefile:1659: ut_pagingwidget.o] Error 1
make[1]: *** [Makefile:1709: ut_shortcutshow.o] Error 1
make[1]: *** [Makefile:1693: ut_scalewidget.o] Error 1
In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67:
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
In file included from /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest.h:67:
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:483:56: error: missing template arguments before '(' token
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gtest-1.17.0-dev/include/gtest/gtest-param-test.h:493:56: error: missing template arguments before '(' token
make[1]: *** [Makefile:1714: ut_slideplaywidget.o] Error 1
make[1]: *** [Makefile:1729: ut_slidewidget.o] Error 1
make[1]: Leaving directory '/build/source/tests'
make: *** [Makefile:135: sub-tests-make_first-ordered] Error 2</pre>

libsForQt5.kdev-python
<pre>/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/pyconfig.h:24:9: warning: "ALIGNOF_MAX_ALIGN_T" redefined
   24 | #define ALIGNOF_MAX_ALIGN_T 16
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/pyport.h:602:12: note: this is the location of the previous definition
  602 | #   define ALIGNOF_MAX_ALIGN_T _Alignof(long double)
      |            ^~~~~~~~~~~~~~~~~~~
/build/kdev-python-23.08.5/parser/astbuilder.cpp: In member function 'Python::CodeAst::Ptr Python::AstBuilder::parse(const QUrl&, QString&)':
/build/kdev-python-23.08.5/parser/astbuilder.cpp:96:5: warning: 'Py_NoSiteFlag' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   96 |     Py_NoSiteFlag = 1;
      |     ^~~~~~~~~~~~~
In file included from /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/Python.h:76,
                 from /build/kdev-python-23.08.5/parser/python_header.h:21:
/nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/include/python3.13/cpython/pydebug.h:14:37: note: declared here
   14 | Py_DEPRECATED(3.12) PyAPI_DATA(int) Py_NoSiteFlag;
      |                                     ^~~~~~~~~~~~~
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:183: parser/CMakeFiles/kdevpythonparser.dir/asttransformer.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [parser/CMakeFiles/kdevpythonparser.dir/build.make:169: parser/CMakeFiles/kdevpythonparser.dir/astbuilder.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:732: parser/CMakeFiles/kdevpythonparser.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

libsForQt5.marble
<pre>[ 88%] Building CXX object src/plugins/runner/gpx/CMakeFiles/GpxPlugin.dir/handlers/GPXlinkTagHandler.cpp.o
[ 88%] Built target GnomonicProjectionTest
[ 88%] Building CXX object src/plugins/runner/gpx/CMakeFiles/GpxPlugin.dir/handlers/GPXurlTagHandler.cpp.o
[ 88%] Linking CXX executable BillboardGraphicsItemTest
[ 88%] Building CXX object src/plugins/runner/gpx/CMakeFiles/GpxPlugin.dir/handlers/GPXurlnameTagHandler.cpp.o
[ 88%] Built target MapViewWidgetTest
[ 88%] Linking CXX executable ScreenGraphicsItemTest
[ 88%] Linking CXX executable FrameGraphicsItemTest
[ 88%] Built target BillboardGraphicsItemTest
[ 88%] Linking CXX executable MarbleWidgetTest
[ 88%] Built target ScreenGraphicsItemTest
[ 88%] Built target FrameGraphicsItemTest
[ 88%] Linking CXX executable MarbleMapTest
[ 88%] Built target MarbleWidgetTest
[ 88%] Linking CXX executable TestTrack
[ 88%] Built target TestTrack
[ 88%] Built target MarbleMapTest
[ 88%] Linking CXX shared module GpxPlugin.so
[ 88%] Built target GpxPlugin
make: *** [Makefile:166: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

akkuPackages.wak-htmlprag
<pre>Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
[info] Solving dependencies...
[info] Wrote Akku.lock
[info] Installing the current project
[info] Writing .akku/list
[info] Installing .akku/bin/activate
[info] Installing .akku/bin/activate.fish
[info] Installing .akku/env
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
Running test: tests/test-htmlprag.sps
Exception: (while loading libc.so) dlopen(libc.so, 0x0002): tried: '/usr/lib/libc.so' (no such file, not in dyld cache), 'libc.so' (no such file), '/usr/local/lib/libc.so' (no such file), '/usr/lib/libc.so' (no such file, not in dyld cache)</pre>

akkuPackages.xyz-modem
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
[info] Solving dependencies...
[info] Wrote Akku.lock
[info] Installing the current project
[info] Writing .akku/list
[info] Installing .akku/bin/activate
[info] Installing .akku/bin/activate.fish
[info] Installing .akku/env
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
Running test: tests/test-xmodem.sps
patching script interpreter paths in tests/test-xmodem.sps
tests/test-xmodem.sps: interpreter directive changed from "#!/usr/bin/env scheme-script" to "/nix/store/q4vkrln3272mq6886fb1kn3sqlcqi39z-chez-scheme-10.2.0/bin/scheme-script"
Exception in rx-prog: rx program not found</pre>

contour
<pre>-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/platforms/libqminimal.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/platforms/libqoffscreen.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_debugger.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_inspector.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_local.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_messages.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_native.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_nativedebugger.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_preview.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_profiler.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_quickprofiler.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_server.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/qmltooling/libqmldbg_tcp.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/styles/libqmacstyle.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/tls/libqcertonlybackend.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/tls/libqopensslbackend.dylib
-- CPack Qt Plugin: /nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/contour.app/Contents/PlugIns/tls/libqsecuretransportbackend.dylib
The following argument was not expected: --deep
Run with --help for more information.
rm: cannot remove '/nix/store/6x44dhy4na8fl78il9nrxwzxdaxkm6li-contour-0.6.1.7494/share/contour': No such file or directory</pre>

libcutl
<pre>c++ libcutl/shared-ptr/cxx{base} -> libcutl/shared-ptr/obja{base}
c++ libcutl/cxx{exception} -> libcutl/obja{exception}
c++ libcutl/fs/cxx{path} -> libcutl/fs/obja{path}
c++ libcutl/fs/cxx{exception} -> libcutl/fs/obja{exception}
c++ libcutl/fs/cxx{auto-remove} -> libcutl/fs/obja{auto-remove}
c++ libcutl/compiler/cxx{type-info} -> libcutl/compiler/obja{type-info}
c++ libcutl/compiler/cxx{cxx-indenter} -> libcutl/compiler/obja{cxx-indenter}
c++ libcutl/compiler/cxx{context} -> libcutl/compiler/obja{context}
ar libcutl/liba{cutl}
ld libcutl/libs{cutl}
ld64.lld: error: must specify -platform_version
ld64.lld: error: missing or unsupported -arch arm64
collect2: error: ld returned 1 exit status
error: process g++ exited with code 1
  info: command line: g++ -O2 -fuse-ld=lld -headerpad_max_install_names -install_name @rpath/libcutl-1.11.dylib -std=c++26 -fdiagnostics-color -dynamiclib -o libcutl/libcutl-1.11.dylib libcutl/shared-ptr/base.dylib.o libcutl/exception.dylib.o libcutl/fs/path.dylib.o libcutl/fs/exception.dylib.o libcutl/fs/auto-remove.dylib.o libcutl/compiler/type-info.dylib.o libcutl/compiler/cxx-indenter.dylib.o libcutl/compiler/context.dylib.o libcutl/re/re.dylib.o
  info: while updating libcutl/libs{cutl}
  info: while updating libcutl/lib{cutl}
  info: while updating dir{libcutl/}
  info: while updating dir{./}
info: failed to update dir{./}</pre>

nmapsi4
<pre>[ 86%] Building CXX object src/CMakeFiles/nmapsi4.dir/platform/parser/moc_parsermanager.cpp.o
[ 87%] Building CXX object src/CMakeFiles/nmapsi4.dir/common/moc_utilities.cpp.o
[ 88%] Building CXX object src/CMakeFiles/nmapsi4.dir/common/moc_processthread.cpp.o
[ 89%] Building CXX object src/CMakeFiles/nmapsi4.dir/common/moc_mouseeventfilter.cpp.o
[ 90%] Building CXX object src/CMakeFiles/nmapsi4.dir/app/profiler/moc_profilermanager.cpp.o
[ 91%] Building CXX object src/CMakeFiles/nmapsi4.dir/app/profiler/moc_profiler.cpp.o
[ 92%] Building CXX object src/CMakeFiles/nmapsi4.dir/app/preference/moc_preferencesdialog.cpp.o
[ 93%] Building CXX object src/CMakeFiles/nmapsi4.dir/app/moc_bookmarkmanager.cpp.o
[ 94%] Building CXX object src/CMakeFiles/nmapsi4.dir/app/moc_actionmanager.cpp.o
[ 95%] Building CXX object src/CMakeFiles/nmapsi4.dir/app/moc_profilehandler.cpp.o
[ 96%] Building CXX object src/CMakeFiles/nmapsi4.dir/app/moc_mainwindow.cpp.o
[ 97%] Building CXX object src/CMakeFiles/nmapsi4.dir/app/moc_qmlwelcome.cpp.o
[ 98%] Building CXX object src/CMakeFiles/nmapsi4.dir/qrc_images.cpp.o
[ 99%] Building CXX object src/CMakeFiles/nmapsi4.dir/qrc_qml.cpp.o
[100%] Linking CXX executable nmapsi4.app/Contents/MacOS/nmapsi4
ld: library not found for -lQt5::DBus
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/CMakeFiles/nmapsi4.dir/build.make:1263: src/nmapsi4.app/Contents/MacOS/nmapsi4] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: src/CMakeFiles/nmapsi4.dir/all] Error 2
make: *** [Makefile:91: all] Error 2</pre>

zeal
<pre>[ 86%] Building CXX object src/libs/core/CMakeFiles/Core.dir/httpserver.cpp.o
[ 87%] Building CXX object src/libs/core/CMakeFiles/Core.dir/networkaccessmanager.cpp.o
[ 88%] Building CXX object src/libs/core/CMakeFiles/Core.dir/settings.cpp.o
[ 89%] Linking CXX static library libCore.a
[ 91%] Built target Core
[ 91%] Built target App_autogen_timestamp_deps
[ 92%] Automatic MOC and UIC for target App
[ 92%] Built target App_autogen
[ 93%] Automatic RCC for zeal.qrc
[ 94%] Building CXX object src/app/CMakeFiles/App.dir/main.cpp.o
[ 96%] Building CXX object src/app/CMakeFiles/App.dir/App_autogen/mocs_compilation.cpp.o
[ 97%] Building CXX object src/app/CMakeFiles/App.dir/App_autogen/EWIEGA46WW/qrc_zeal.cpp.o
Copying OS X content Zeal.app/Contents/Resources/zeal.icns
[ 98%] Linking CXX executable ../../Zeal.app/Contents/MacOS/Zeal
[100%] Built target App
buildPhase completed in 2 minutes 48 seconds
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
install flags: -j2 SHELL=/nix/store/a6akyvyh3j60yz9gajqbm155k2c7m5fc-bash-5.3p0/bin/bash install
make: *** No rule to make target 'install'.  Stop.</pre>
