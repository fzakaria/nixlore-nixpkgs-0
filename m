From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.4 -> 1.8.5
Date: Fri, 14 Nov 2025 10:51:10 +0000
Message-ID: <461477.c3532161217@nixpkgs.nixlore.dev>
In-Reply-To: <461477@nixpkgs.nixlore.dev>
References: <461477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461477#issuecomment-3532161217
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461477`
Commit: `975d9b08f6ef18be1adea7367a73dde43e742fcf`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- chatty
- libgdata
- libgdata.dev
- libgdata.installedTests

  :x: 11 packages failed to build:

- blivet-gui
- blivet-gui.dist
- evolution-ews
- evolutionWithPlugins
- ns-usbloader
- python312Packages.blivet
- python312Packages.blivet.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- swaysettings
- valent

  :white_check_mark: 184 packages built:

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
- kdePackages.qodeassist-plugin (qt6Packages.qodeassist-plugin)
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

evolution-ews
<pre>/build/evolution-ews-3.56.2/src/Microsoft365/camel/camel-m365-folder.c:1870:9: warning: nested extern declaration of 'camel_object_set_state_filename' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wnested-externs-Wnested-externs8;;]
/build/evolution-ews-3.56.2/src/Microsoft365/camel/camel-m365-folder.c:1870:42: error: implicit declaration of function 'CAMEL_OBJECT'; did you mean 'I_CAL_OBJECT'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 1870 |         camel_object_set_state_filename (CAMEL_OBJECT (folder), state_file);
      |                                          ^~~~~~~~~~~~
      |                                          I_CAL_OBJECT
/build/evolution-ews-3.56.2/src/Microsoft365/camel/camel-m365-folder.c:1870:42: warning: nested extern declaration of 'CAMEL_OBJECT' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wnested-externs-Wnested-externs8;;]
/build/evolution-ews-3.56.2/src/Microsoft365/camel/camel-m365-folder.c:1871:9: error: implicit declaration of function 'camel_object_state_read'; did you mean 'camel_object_bag_rekey'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 1871 |         camel_object_state_read (CAMEL_OBJECT (folder));
      |         ^~~~~~~~~~~~~~~~~~~~~~~
      |         camel_object_bag_rekey
/build/evolution-ews-3.56.2/src/Microsoft365/camel/camel-m365-folder.c:1871:9: warning: nested extern declaration of 'camel_object_state_read' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wnested-externs-Wnested-externs8;;]
make[2]: *** [src/Microsoft365/camel/CMakeFiles/camelmicrosoft365.dir/build.make:79: src/Microsoft365/camel/CMakeFiles/camelmicrosoft365.dir/camel-m365-folder.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1311: src/Microsoft365/camel/CMakeFiles/camelmicrosoft365.dir/all] Error 2
[ 63%] Linking C shared module libecalbackendmicrosoft365.so
[ 63%] Linking C shared module module-microsoft365-configuration.so
[ 64%] Linking C shared module libebookbackendmicrosoft365.so
[ 64%] Built target ecalbackendmicrosoft365
[ 64%] Built target ebookbackendmicrosoft365
[ 64%] Built target module-microsoft365-configuration
make: *** [Makefile:136: all] Error 2</pre>

python312Packages.blivet
<pre>  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/y9d3v9glhy51da5b38z1gnv25b2hw8vz-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/__init__.py", line 30, in <module>
    from . import arch
  File "/nix/store/y9d3v9glhy51da5b38z1gnv25b2hw8vz-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/arch.py", line 37, in <module>
    from .util import read_file
  File "/nix/store/y9d3v9glhy51da5b38z1gnv25b2hw8vz-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/util.py", line 25, in <module>
    gi.require_version("GIRepository", "2.0")
  File "/nix/store/5vym39px7vxysrrphl2an1h9dv0hp7ph-python3.12-pygobject-3.54.3/lib/python3.12/site-packages/gi/__init__.py", line 135, in require_version
    raise ValueError(f"Namespace {namespace} not available for version {version}")
ValueError: Namespace GIRepository not available for version 2.0</pre>

python313Packages.blivet
<pre>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1027, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/al09nkvckhf7mzl11lw4r4jmhp1rh52n-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/__init__.py", line 30, in <module>
    from . import arch
  File "/nix/store/al09nkvckhf7mzl11lw4r4jmhp1rh52n-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/arch.py", line 37, in <module>
    from .util import read_file
  File "/nix/store/al09nkvckhf7mzl11lw4r4jmhp1rh52n-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/util.py", line 25, in <module>
    gi.require_version("GIRepository", "2.0")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6p1zq8x1ag4ha1b4jw08m8q6w9cjf3q9-python3.13-pygobject-3.54.3/lib/python3.13/site-packages/gi/__init__.py", line 135, in require_version
    raise ValueError(f"Namespace {namespace} not available for version {version}")
ValueError: Namespace GIRepository not available for version 2.0</pre>

swaysettings
<pre>../src/Settings/Pages/Pulse/PulsePage.vala:450.48-450.62: warning: `Gtk.ListStore' has been deprecated since 4.10
  450 |                 is_input ? source_list_store : sink_list_store;
      |                                                ^~~~~~~~~~~~~~~
../src/Settings/Pages/Pulse/PulsePage.vala:450.17-450.62: warning: `Gtk.ListStore' has been deprecated since 4.10
  450 |                 is_input ? source_list_store : sink_list_store;
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/Settings/Pages/Pulse/PulsePage.vala:449.27-449.36: warning: `Gtk.ListStore' has been deprecated since 4.10
  449 |             Gtk.ListStore list_store =
      |                           ^~~~~~~~~~
../src/Settings/Pages/Pulse/PulsePage.vala:452.28-452.31: warning: `Gtk.TreeIter' has been deprecated since 4.10
  452 |             Gtk.TreeIter ? iter = find_device_iter (list_store, device);
      |                            ^~~~
../src/Settings/main.vala:130.17-130.32: warning: `Gtk.StyleContext' has been deprecated since 4.10
  130 |                 Gtk.StyleContext.add_provider_for_display (
      |                 ^~~~~~~~~~~~~~~~
../src/Settings/Window/Window.vala:137.61-137.69: error: duplicating `BreakpointCondition' instance, use unowned variable or explicitly invoke copy method
  137 |             Adw.Breakpoint breakpoint = new Adw.Breakpoint (condition);
      |                                                             ^~~~~~~~~
Compilation failed: 1 error(s), 68 warning(s)
ninja: build stopped: subcommand failed.</pre>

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

src/libvalent/meson.build:107:24: ERROR: Dependency "gobject-introspection-1.0" not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>
