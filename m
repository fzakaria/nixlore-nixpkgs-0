From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhandy: enable strictDeps
Date: Tue, 14 Apr 2026 23:22:18 +0000
Message-ID: <509549.c4247926168@nixpkgs.nixlore.dev>
In-Reply-To: <509549@nixpkgs.nixlore.dev>
References: <509549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509549#issuecomment-4247926168
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509549`
Commit: `95dfeb4d974add75751b5df4dd6bc69e596ea66f`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- fondo

  :x: 12 packages failed to build:

- hqplayer-desktop
- hqplayer-desktop.doc
- paperwork
- paperwork.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python314Packages.paperwork-backend
- python314Packages.paperwork-backend.dist
- python314Packages.paperwork-shell
- python314Packages.paperwork-shell.dist

  :white_check_mark: 161 packages built:

- abaddon
- budgie-control-center
- budgie-control-center.debug
- caerbannog
- cambalache
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cpupower-gui
- dconf-editor
- denemo
- enter-tex
- eog
- eog.dev
- eog.devdoc
- evince
- evince.dev
- evince.devdoc
- geary
- gedit
- gedit.devdoc
- gitg
- gnome-boxes
- gnome-connections
- gnome-disk-utility
- gnome-notes
- gnome-photos
- gnome-photos.installedTests
- gnome-screenshot
- gnome-terminal
- gnomeExtensions.ddterm
- gnonograms
- haskellPackages.gi-handy
- haskellPackages.gi-handy.doc
- hypnotix
- libgedit-tepl
- libgedit-tepl.dev
- libgedit-tepl.devdoc
- libhandy
- libhandy.dev
- libhandy.devdoc
- lollypop
- mate-applets
- mate-applets.man
- mate-control-center
- mate-gsettings-overrides
- mate-indicator-applet
- mate-media
- mate-media.man
- mate-netbook
- mate-netbook.man
- mate-notification-daemon
- mate-notification-daemon.man
- mate-panel
- mate-panel-with-applets
- mate-panel-with-applets.man
- mate-panel.man
- mate-power-manager
- mate-power-manager.man
- mate-screensaver
- mate-sensors-applet
- mate-session-manager
- mate-settings-daemon-wrapped
- mate-settings-daemon-wrapped.man
- mate-tweak
- mate-tweak.dist
- mate-utils
- mate-utils.man
- mate-wayland-session
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- numberstation
- openswitcher
- openswitcher.man
- pantheon-tweaks
- pantheon.elementary-calendar
- pantheon.elementary-code
- pantheon.elementary-files
- pantheon.elementary-files.dev
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-monitor
- pantheon.elementary-photos
- pantheon.elementary-screenshot
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-tasks
- pantheon.elementary-terminal
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- pdfarranger
- pdfarranger.dist
- phosh
- phosh-mobile-settings
- pix
- python313Packages.openpaperwork-gtk
- python313Packages.openpaperwork-gtk.dist
- python313Packages.python-xapp
- python314Packages.openpaperwork-gtk
- python314Packages.openpaperwork-gtk.dist
- python314Packages.python-xapp
- seahorse
- shipments
- spot
- stevia
- sticky
- sushi
- swaysettings
- textsnatcher
- themechanger
- timeshift
- timeshift-minimal
- timeshift-minimal.man
- timeshift-unwrapped
- timeshift-unwrapped.man
- timeshift.man
- totem
- warpinator
- web-archives
- wingpanel-indicator-namarupa
- xapp
- xapp-thumbnailers
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xfce4-settings
- xmonad_log_applet_mate
- xreader
- xviewer
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `x86_64-linux`

python313Packages.paperwork-backend
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 70, in test_on_page_get_img_url
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

======================================================================
FAIL: test_sync (tests.model.tests_converted.TestConvertedPdf.test_sync)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 90, in test_sync
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

----------------------------------------------------------------------
Ran 106 tests in 32.269s

FAILED (failures=3, skipped=1)</pre>

python314Packages.paperwork-backend
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 70, in test_on_page_get_img_url
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

======================================================================
FAIL: test_sync (tests.model.tests_converted.TestConvertedPdf.test_sync)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/paperwork-patched-src-2.2.5-source/paperwork-backend/tests/model/tests_converted.py&quot;, line 90, in test_sync
    self.assertTrue(os.access(pdf, os.R_OK))
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: False is not true

----------------------------------------------------------------------
Ran 106 tests in 32.582s

FAILED (failures=3, skipped=1)</pre>
