From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [Backport release-26.05] gnome: 50.1 -> 50.2
Date: Tue, 16 Jun 2026 21:36:27 +0000
Message-ID: <532400.c4723850666@nixpkgs.nixlore.dev>
In-Reply-To: <532400@nixpkgs.nixlore.dev>
References: <532400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532400#issuecomment-4723850666
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gupnp-av and onboard actually _do_ build. The attached logs are those of succeeding runs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532400 --additional-package nixosTests.gnome-extensions --additional-package gdm.passthru.tests --additional-package nixosTests.gnome`
Commit: `c39d8ac0c571fa2fd7cc17a2c104bed4a4fbf6e8`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- xmonad_log_applet

  :x: 2 packages failed to build:

- gupnp-av
- onboard

  :white_check_mark: 2 tests built:

- nixosTests.gnome
- nixosTests.gnome-extensions

  :white_check_mark: 104 packages built:

- adapta-gtk-theme
- almanah
- arc-theme
- ayatana-indicator-datetime
- ayu-theme-gtk
- bubblemail
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- calls
- cheese
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- code-nautilus
- collision
- cosmic-greeter
- dleyna
- dropbox-cli
- eiciel
- endeavour
- equilux-theme
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-ews
- evolutionWithPlugins
- file-roller
- folks
- gdm
- gdm.passthru.tests.profile
- geary
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-flashback
- gnome-initial-setup
- gnome-music
- gnome-notes
- gnome-panel
- gnome-panel-with-modules
- gnome-photos
- gnome-session
- gnome-shell
- gnome-software
- gnome-terminal
- gnome-text-editor
- gnome-tweaks
- gnome-user-docs
- gnome-user-share
- gnome.nixos-gsettings-overrides
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- grilo-plugins
- gupnp-tools
- insync-nautilus
- lounge-gtk-theme
- marble-shell-theme
- mate-user-guide
- materia-theme
- materia-theme-transparent
- matrix-gtk-theme
- mojave-gtk-theme
- mutter
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo-fileroller
- nemo-with-extensions
- orca
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.elementary-tasks
- pantheon.file-roller-contract
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- papers
- phoc
- phosh
- phosh-mobile-settings
- planify
- rygel
- sushi
- themechanger
- tokyonight-gtk-theme
- totem
- valent
- vimix-gtk-themes
- yelp

---

gupnp-av
<pre>Installing symlink pointing to libgupnp-av-1.0.so.3.14.5 to /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/lib/libgupnp-av-1.0.so.3
Installing symlink pointing to libgupnp-av-1.0.so.3 to /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/lib/libgupnp-av-1.0.so
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Moving /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/share/gir-1.0 to /nix/store/9ys368rgdskrxkdcyj2y7ynn6w2saf7a-gupnp-av-0.14.5-dev/share/gir-1.0
Moving /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/share/vala/vapi to /nix/store/9ys368rgdskrxkdcyj2y7ynn6w2saf7a-gupnp-av-0.14.5-dev/share/vala/vapi
Removing empty /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/share/vala/ and (possibly) its parents
Moving /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/lib/pkgconfig to /nix/store/9ys368rgdskrxkdcyj2y7ynn6w2saf7a-gupnp-av-0.14.5-dev/lib/pkgconfig
Patching &#x27;/nix/store/9ys368rgdskrxkdcyj2y7ynn6w2saf7a-gupnp-av-0.14.5-dev/lib/pkgconfig/gupnp-av-1.0.pc&#x27; includedir to output /nix/store/9ys368rgdskrxkdcyj2y7ynn6w2saf7a-gupnp-av-0.14.5-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5
shrinking /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/lib/libgupnp-av-1.0.so.3.14.5
checking for references to /build/ in /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5...
patching script interpreter paths in /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5
stripping (with command strip and flags -S -p) in  /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/9ys368rgdskrxkdcyj2y7ynn6w2saf7a-gupnp-av-0.14.5-dev
checking for references to /build/ in /nix/store/9ys368rgdskrxkdcyj2y7ynn6w2saf7a-gupnp-av-0.14.5-dev...
patching script interpreter paths in /nix/store/9ys368rgdskrxkdcyj2y7ynn6w2saf7a-gupnp-av-0.14.5-dev
stripping (with command strip and flags -S -p) in  /nix/store/9ys368rgdskrxkdcyj2y7ynn6w2saf7a-gupnp-av-0.14.5-dev/lib
Moving /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/share/doc/gupnp-av-1.0 to /nix/store/ws5y457s7gslmqfw30gfdnk3yy75gbb5-gupnp-av-0.14.5-devdoc/share/doc/gupnp-av-1.0
Removing empty /nix/store/7dy1xamhzqlzyg95bdx3k4syizvv175b-gupnp-av-0.14.5/share/doc/ and (possibly) its parents</pre>

onboard
<pre>patching script interpreter paths in /nix/store/bc8q34in1p5zs9q68cw9ckrd2s72n94f-onboard-1.4.1
/nix/store/bc8q34in1p5zs9q68cw9ckrd2s72n94f-onboard-1.4.1/bin/.onboard-settings-wrapped: interpreter directive changed from &quot;#!python&quot; to &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.;
/nix/store/bc8q34in1p5zs9q68cw9ckrd2s72n94f-onboard-1.4.1/bin/.onboard-wrapped: interpreter directive changed from &quot;#!python&quot; to &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/py;
stripping (with command strip and flags -S -p) in  /nix/store/bc8q34in1p5zs9q68cw9ckrd2s72n94f-onboard-1.4.1/lib /nix/store/bc8q34in1p5zs9q68cw9ckrd2s72n94f-onboard-1.4.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/mqpy7a2sr6dzk865gig273zscxmwr2ic-onboard-1.4.1-dist
checking for references to /build/ in /nix/store/mqpy7a2sr6dzk865gig273zscxmwr2ic-onboard-1.4.1-dist...
patching script interpreter paths in /nix/store/mqpy7a2sr6dzk865gig273zscxmwr2ic-onboard-1.4.1-dist
Rewriting #!/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python to #!/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13
wrapping `/nix/store/bc8q34in1p5zs9q68cw9ckrd2s72n94f-onboard-1.4.1/bin/.onboard-settings-wrapped&#x27;...
Rewriting #!/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python to #!/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13
wrapping `/nix/store/bc8q34in1p5zs9q68cw9ckrd2s72n94f-onboard-1.4.1/bin/.onboard-wrapped&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase</pre>
