From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.5 -> 1.8.6
Date: Sun, 16 Nov 2025 09:48:59 +0000
Message-ID: <462150.c3538470128@nixpkgs.nixlore.dev>
In-Reply-To: <462150@nixpkgs.nixlore.dev>
References: <462150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462150#issuecomment-3538470128
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462150`
Commit: `bd84b9bf4437e0993a19ffb2e5cf4eee2310f798`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- CuboCore.corestuff
- xmonad_log_applet

  :x: 8 packages failed to build:

- blivet-gui
- blivet-gui.dist
- ns-usbloader
- python312Packages.blivet
- python312Packages.blivet.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- valent

  :white_check_mark: 188 packages built:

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
- almanah
- astal.mpris
- ayatana-indicator-datetime
- bubblemail
- bubblemail.dist
- budgie-control-center
- budgie-control-center.debug
- calls
- calls.devdoc
- cantata
- cargo-flamegraph
- cheese
- cheese.devdoc
- cheese.man
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- endeavour
- enlightenment.enlightenment
- eos-installer
- rasdaemon.inject (error-inject.edac-inject)
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-data-server-gtk4.dev
- evolution-data-server.dev
- evolution-ews
- evolutionWithPlugins
- exaile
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
- hotspot
- hyprpanel
- kdePackages.qodeassist-plugin
- kernelshark
- libblockdev
- libblockdev.dev
- libblockdev.devdoc
- libblockdev.python
- libmsgraph
- libmsgraph.dev
- libmsgraph.devdoc
- libndctl
- libndctl.dev
- libndctl.man
- libtraceevent
- libtraceevent.dev
- libtraceevent.devman
- libtraceevent.doc
- libtracefs
- libtracefs.dev
- libtracefs.devman
- libtracefs.doc
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- lomiri.mediascanner2.dev
- marble-shell-theme
- mate.mate-control-center
- mate.mate-panel-with-applets
- mate.mate-settings-daemon-wrapped
- mate.mate-utils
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
- nixpkgs-manual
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
- perf
- perf.debug
- phosh
- phosh-mobile-settings
- planify
- plasticity
- qtcreator
- qtcreator.dev
- rapid-photo-downloader
- rapid-photo-downloader.dist
- rapidraw
- rasdaemon
- rasdaemon.dev
- rasdaemon.man
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- spaceFM
- swaynotificationcenter
- swaysettings
- themechanger
- tokyonight-gtk-theme
- totem
- trace-cmd
- trace-cmd.dev
- trace-cmd.devman
- trace-cmd.lib
- trace-cmd.man
- udiskie
- udiskie.dist
- udisks
- udisks.dev
- udisks.devdoc
- udisks.man
- uftrace
- uftraceFull
- usbimager
- usermount
- vifm-full
- vimix-gtk-themes

---

Error logs: `x86_64-linux`

python312Packages.blivet
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/fsana4ismz1pm8wykk4q9kbv6zbdqzxj-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/__init__.py&quot;, line 30, in &lt;module&gt;
    from . import arch
  File &quot;/nix/store/fsana4ismz1pm8wykk4q9kbv6zbdqzxj-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/arch.py&quot;, line 37, in &lt;module&gt;
    from .util import read_file
  File &quot;/nix/store/fsana4ismz1pm8wykk4q9kbv6zbdqzxj-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/util.py&quot;, line 25, in &lt;module&gt;
    gi.require_version(&quot;GIRepository&quot;, &quot;2.0&quot;)
  File &quot;/nix/store/5vym39px7vxysrrphl2an1h9dv0hp7ph-python3.12-pygobject-3.54.3/lib/python3.12/site-packages/gi/__init__.py&quot;, line 135, in require_version
    raise ValueError(f&quot;Namespace {namespace} not available for version {version}&quot;)
ValueError: Namespace GIRepository not available for version 2.0</pre>

python313Packages.blivet
<pre>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/fx39iiqf7j30088r7lcxsrrb92q0si28-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/__init__.py&quot;, line 30, in &lt;module&gt;
    from . import arch
  File &quot;/nix/store/fx39iiqf7j30088r7lcxsrrb92q0si28-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/arch.py&quot;, line 37, in &lt;module&gt;
    from .util import read_file
  File &quot;/nix/store/fx39iiqf7j30088r7lcxsrrb92q0si28-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/util.py&quot;, line 25, in &lt;module&gt;
    gi.require_version(&quot;GIRepository&quot;, &quot;2.0&quot;)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/6p1zq8x1ag4ha1b4jw08m8q6w9cjf3q9-python3.13-pygobject-3.54.3/lib/python3.13/site-packages/gi/__init__.py&quot;, line 135, in require_version
    raise ValueError(f&quot;Namespace {namespace} not available for version {version}&quot;)
ValueError: Namespace GIRepository not available for version 2.0</pre>

valent
<pre>Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.86.1 (cached)
Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
Dependency gio-2.0 found: YES 2.86.1 (cached)
Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources)
Dependency glib-2.0 found: YES 2.86.1 (cached)
Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.86.1 (cached)
Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.86.1 (cached)
Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
Dependency glib-2.0 found: YES 2.86.1 (cached)
Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-mkenums)
Dependency gio-2.0 found: YES 2.86.1 (cached)
Program /nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources found: YES (/nix/store/aqgjcjl62pdrlc3hmk6sklc34b0ajijr-glib-2.86.1-dev/bin/glib-compile-resources)
Run-time dependency gobject-introspection-1.0 found: NO (tried pkgconfig)

src/libvalent/meson.build:107:24: ERROR: Dependency &quot;gobject-introspection-1.0&quot; not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>
