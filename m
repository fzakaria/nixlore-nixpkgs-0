From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gvfs:_1.58.1_=E2=86=92_1.58.2?=
Date: Sat, 07 Mar 2026 22:13:35 +0000
Message-ID: <497534.c4017513981@nixpkgs.nixlore.dev>
In-Reply-To: <497534@nixpkgs.nixlore.dev>
References: <497534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497534#issuecomment-4017513981
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497534`
Commit: [`b8f3e2cc4bc0d0136150556ba471354b9f126eda`](https://github.com/NixOS/nixpkgs/commit/b8f3e2cc4bc0d0136150556ba471354b9f126eda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8f3e2cc4bc0d0136150556ba471354b9f126eda..pull/497534/head))
Merge: [`47051c325256724b549107da215073982ba2ad73`](https://github.com/NixOS/nixpkgs/commit/47051c325256724b549107da215073982ba2ad73)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/22805175125

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 104 packages built:

- adapta-gtk-theme
- almanah
- astal.mpris
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- folks
- folks.dev
- folks.devdoc
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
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
- grilo-plugins
- gvfs
- gvfs.debug
- hyprpanel
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- marble-shell-theme
- matrix-gtk-theme
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- ns-usbloader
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
- phosh
- phosh-mobile-settings
- planify
- plasticity
- rapidraw
- swaynotificationcenter
- themechanger
- tokyonight-gtk-theme
- totem
- valent
- vimix-gtk-themes

---

Error logs: `x86_64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target plugins/provider/tests/sdp-crypto
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/services/calls-dbus-server
[473/483] Linking target tests/util
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/settings
[477/483] Linking target tests/ui-call
[478/483] Linking target tests/contacts
[479/483] Linking target tests/ringer
[480/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[481/483] Linking target tests/dbus
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 4 minutes 31 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 103 packages built:

- adapta-gtk-theme
- almanah
- astal.mpris
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- folks
- folks.dev
- folks.devdoc
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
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
- grilo-plugins
- gvfs
- gvfs.debug
- hyprpanel
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- marble-shell-theme
- matrix-gtk-theme
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- ns-usbloader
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
- phosh
- phosh-mobile-settings
- planify
- rapidraw
- swaynotificationcenter
- themechanger
- tokyonight-gtk-theme
- totem
- valent
- vimix-gtk-themes

---

Error logs: `aarch64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target plugins/provider/tests/srtp
[470/483] Linking target plugins/provider/tests/sdp-crypto
[471/483] Linking target tests/emergency-call-types
[472/483] Linking target tests/services/calls-dbus-server
[473/483] Linking target tests/manager
[474/483] Linking target tests/plugins
[475/483] Linking target tests/util
[476/483] Linking target tests/settings
[477/483] Linking target tests/ui-call
[478/483] Linking target tests/ringer
[479/483] Linking target tests/dbus
[480/483] Linking target tests/contacts
[481/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[482/483] Linking target doc/libcalls-doc.so
[483/483] Linking target tests/application
buildPhase completed in 1 minutes 55 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- gnome-online-accounts
- gnome-online-accounts.dev
- gvfs
- rapidraw

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- gnome-online-accounts
- gnome-online-accounts.dev
- gvfs
- rapidraw
