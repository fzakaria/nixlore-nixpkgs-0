From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_[Backport_release-25.11]_GNOME:_49.3_?= =?utf-8?q?=E2=86=92_49.4?=
Date: Mon, 30 Mar 2026 23:02:39 +0000
Message-ID: <505099.c4158682746@nixpkgs.nixlore.dev>
In-Reply-To: <505099@nixpkgs.nixlore.dev>
References: <505099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505099#issuecomment-4158682746
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505099`
Commit: [`4f2be6651f3ccb90fbf385e17da3672a02b8627f`](https://github.com/NixOS/nixpkgs/commit/4f2be6651f3ccb90fbf385e17da3672a02b8627f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f2be6651f3ccb90fbf385e17da3672a02b8627f..pull/505099/head))
Merge: [`40aaf38ecec81712ac9cdeba80a93b87b3437b7a`](https://github.com/NixOS/nixpkgs/commit/40aaf38ecec81712ac9cdeba80a93b87b3437b7a)

Logs: https://github.com/axodentally/nixpkgs-review-gha/actions/runs/23767551940

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- chatty

  :x: 2 packages failed to build:

- calls
- calls.devdoc

  :white_check_mark: 153 packages built:

- adapta-gtk-theme
- almanah
- alpaca
- annotator
- apostrophe
- ashpd-demo
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- buffer
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- commit
- dialect
- dissent
- endeavour
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolution.man
- evolutionWithPlugins
- flare-signal
- folks
- folks.dev
- folks.devdoc
- fractal
- geary
- gnome-applets
- gnome-browser-connector
- gnome-builder
- gnome-builder.devdoc
- gnome-calendar
- gnome-contacts
- gnome-flashback
- gnome-maps
- gnome-notes
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-sudoku
- gnome-text-editor
- gnome-tweaks
- gnome-user-docs
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gtranslator
- jogger
- konbucase
- libshumate
- libshumate.dev
- libshumate.devdoc
- libspelling
- libspelling.dev
- libspelling.devdoc
- lifeograph
- marble-shell-theme
- matrix-gtk-theme
- mojave-gtk-theme
- pantheon-tweaks
- pantheon.appcenter
- pantheon.elementary-calculator
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-capnet-assist
- pantheon.elementary-dock
- pantheon.elementary-dock.dev
- pantheon.elementary-feedback
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-iconbrowser
- pantheon.elementary-mail
- pantheon.elementary-maps
- pantheon.elementary-monitor
- pantheon.elementary-music
- pantheon.elementary-notifications
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-tasks
- pantheon.elementary-videos
- pantheon.epiphany
- pantheon.gala
- pantheon.granite7
- pantheon.granite7.dev
- pantheon.pantheon-agent-polkit
- pantheon.sideload
- pantheon.switchboard
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-notifications
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-plug-sound
- pantheon.switchboard-plug-wacom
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
- pantheon.xdg-desktop-portal-pantheon
- paper-plane
- papers
- papers.dev
- papers.devdoc
- phosh
- phosh-mobile-settings
- planify
- shortwave
- swaynotificationcenter
- swaysettings
- taxi
- themechanger
- tokyonight-gtk-theme
- tuba
- typesetter
- vala-language-server
- valent
- vimix-gtk-themes
- vscode-extensions.prince781.vala
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa

---

Error logs: `x86_64-linux`

calls
<pre>[468/483] Linking target plugins/provider/tests/sip
[469/483] Linking target tests/emergency-call-types
[470/483] Linking target plugins/provider/tests/srtp
[471/483] Linking target plugins/provider/tests/sdp-crypto
[472/483] Linking target tests/util
[473/483] Linking target tests/services/calls-dbus-server
[474/483] Linking target tests/manager
[475/483] Linking target tests/plugins
[476/483] Linking target tests/ui-call
[477/483] Linking target tests/ringer
[478/483] Linking target tests/settings
[479/483] Linking target tests/dbus
[480/483] Linking target tests/contacts
[481/483] Linking target doc/libcalls-doc.so
[482/483] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
[483/483] Linking target tests/application
buildPhase completed in 3 minutes 22 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
bwrap: setting up uid map: Permission denied</pre>
