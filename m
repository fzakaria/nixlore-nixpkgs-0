From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate: add man outputs to all packages that have man pages
Date: Sun, 09 Nov 2025 00:44:25 +0000
Message-ID: <459883.c3507247908@nixpkgs.nixlore.dev>
In-Reply-To: <459883@nixpkgs.nixlore.dev>
References: <459883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459883#issuecomment-3507247908
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459883`
Commit: [`8c7f005c31a953eb352701958d70f37a6c1aacf5`](https://github.com/NixOS/nixpkgs/commit/8c7f005c31a953eb352701958d70f37a6c1aacf5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c7f005c31a953eb352701958d70f37a6c1aacf5..pull/459883/head))
Merge: [`78f858c600ac1dbfdef45cac11e0e806e1680cbf`](https://github.com/NixOS/nixpkgs/commit/78f858c600ac1dbfdef45cac11e0e806e1680cbf)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19200502328

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man

  :white_check_mark: 77 packages built:

- ayatana-indicator-display
- ayatana-indicator-session
- blueberry
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- hypnotix
- mate.atril
- mate.caja
- mate.caja-dropbox
- mate.caja-extensions
- mate.caja-with-extensions
- mate.caja-with-extensions.man
- mate.caja.man
- mate.engrampa
- mate.eom
- mate.marco
- mate.mate-applets
- mate.mate-applets.man
- mate.mate-control-center
- mate.mate-desktop
- mate.mate-desktop.dev
- mate.mate-desktop.man
- mate.mate-gsettings-overrides
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-media.man
- mate.mate-netbook
- mate.mate-netbook.man
- mate.mate-notification-daemon
- mate.mate-notification-daemon.man
- mate.mate-panel
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-panel.man
- mate.mate-power-manager
- mate.mate-power-manager.man
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-session-manager
- mate.mate-settings-daemon
- mate.mate-settings-daemon.man
- mate.mate-system-monitor
- mate.mate-terminal
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-user-share
- mate.mate-utils
- mate.mate-utils.man
- mate.mate-wayland-session
- mate.pluma
- mate.python-caja
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- pix
- plata-theme
- python312Packages.python-xapp
- python313Packages.python-xapp
- sticky
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- warpinator
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xmonad_log_applet_mate
- xreader
- xviewer

---

Error logs: `x86_64-linux`

mate.mate-settings-daemon-wrapped
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/pgmijmdw2n9fv77zj14r0cx91ba63czq-mate-settings-daemon-wrapped-1.28.0
checking for references to /build/ in /nix/store/pgmijmdw2n9fv77zj14r0cx91ba63czq-mate-settings-daemon-wrapped-1.28.0...
patching script interpreter paths in /nix/store/pgmijmdw2n9fv77zj14r0cx91ba63czq-mate-settings-daemon-wrapped-1.28.0
substituteStream() in derivation mate-settings-daemon-wrapped-1.28.0: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;/nix/store/pgmijmdw2n9fv77zj14r0cx91ba63czq-mate-settings-daemon-wrapped-1.28.0/etc/xdg/autostart/mate-settings-daemon.desktop&#x27;)
cp: cannot stat &#x27;/nix/store/1k19326rvmnwbvrsrfaplm41lbi39yjs-mate-settings-daemon-1.28.0/share/man&#x27;: No such file or directory</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- themechanger

  :white_check_mark: 72 packages built:

- ayatana-indicator-display
- ayatana-indicator-session
- blueberry
- cinnamon-session
- hypnotix
- mate.atril
- mate.caja
- mate.caja-extensions
- mate.caja-with-extensions
- mate.caja-with-extensions.man
- mate.caja.man
- mate.engrampa
- mate.eom
- mate.marco
- mate.mate-applets
- mate.mate-applets.man
- mate.mate-control-center
- mate.mate-desktop
- mate.mate-desktop.dev
- mate.mate-desktop.man
- mate.mate-gsettings-overrides
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-media.man
- mate.mate-netbook
- mate.mate-netbook.man
- mate.mate-notification-daemon
- mate.mate-notification-daemon.man
- mate.mate-panel
- mate.mate-panel-with-applets
- mate.mate-panel-with-applets.man
- mate.mate-panel.man
- mate.mate-power-manager
- mate.mate-power-manager.man
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-session-manager
- mate.mate-settings-daemon
- mate.mate-settings-daemon.man
- mate.mate-system-monitor
- mate.mate-terminal
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-user-share
- mate.mate-utils
- mate.mate-utils.man
- mate.mate-wayland-session
- mate.pluma
- mate.python-caja
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- pix
- plata-theme
- python312Packages.python-xapp
- python313Packages.python-xapp
- sticky
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- warpinator
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xmonad_log_applet_mate
- xreader
- xviewer

---

Error logs: `aarch64-linux`

mate.mate-settings-daemon-wrapped
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/fc69zqkd4cw9qw3ll1amk4j3q9wlxdsz-mate-settings-daemon-wrapped-1.28.0
checking for references to /build/ in /nix/store/fc69zqkd4cw9qw3ll1amk4j3q9wlxdsz-mate-settings-daemon-wrapped-1.28.0...
patching script interpreter paths in /nix/store/fc69zqkd4cw9qw3ll1amk4j3q9wlxdsz-mate-settings-daemon-wrapped-1.28.0
substituteStream() in derivation mate-settings-daemon-wrapped-1.28.0: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;/nix/store/fc69zqkd4cw9qw3ll1amk4j3q9wlxdsz-mate-settings-daemon-wrapped-1.28.0/etc/xdg/autostart/mate-settings-daemon.desktop&#x27;)
cp: cannot stat &#x27;/nix/store/ccbmbj8fkz0xb7b41jlfhn698h8qpdj9-mate-settings-daemon-1.28.0/share/man&#x27;: No such file or directory</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
