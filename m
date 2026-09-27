From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] ntfs3g: 2026.7.7 -> 2026.9.18
Date: Sun, 27 Sep 2026 17:43:51 +0000
Message-ID: <566328.r5331396062@nixpkgs.nixlore.dev>
In-Reply-To: <566328@nixpkgs.nixlore.dev>
References: <566328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566328#pullrequestreview-5331396062
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. The build failure do not seems to be caused by the change. Let's merge

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566328`
Commit: `0e08390063114f3a1b6b9e0e4c2279942a2332b7`

---
### `aarch64-linux`

  ⏩ 5 packages marked as broken and skipped:

- chatty
- libgdata
- ventoy-full
- ventoy-full-gtk
- ventoy-full-qt

  ❌ 2 packages failed to build:

- endeavour
- unblob

  ✅ 132 packages built:

- CuboCore.coreaction
- CuboCore.corefm
- CuboCore.coregarage
- CuboCore.corehunt
- CuboCore.coreimage
- CuboCore.coreinfo
- CuboCore.corearchiver
- CuboCore.corekeyboard
- CuboCore.corepad
- CuboCore.corepaint
- CuboCore.corepins
- CuboCore.corerenamer
- CuboCore.coreshot
- CuboCore.corestats
- CuboCore.coreterminal
- CuboCore.corepdf
- CuboCore.coretime
- CuboCore.coreuniverse
- CuboCore.libcsys
- CuboCore.coretoppings
- adapta-gtk-theme
- astal.mpris
- almanah
- bubblemail
- budgie-control-center
- ayatana-indicator-datetime
- calamares
- calls
- cantata
- calamares-nixos
- cheese
- cinnamon
- cinnamon-screensaver
- clementine
- enlightenment.enlightenment
- eos-installer
- evolution
- evolution-data-server
- evolution-data-server-gtk4
- evolution-ews
- evolutionWithPlugins
- exaile
- folks
- formatter
- geary
- gitg
- gnome-applets
- gnome-browser-connector
- gnome-calendar
- gnome-contacts
- gnome-control-center
- gnome-disk-utility
- gnome-flashback
- gnome-multi-writer
- gnome-music
- gnome-notes
- gnome-online-accounts
- gnome-online-accounts-gtk
- gnome-panel
- gnome-panel-with-modules
- gnome-photos
- gnome-session
- gnome-shell
- gnome-tweaks
- gnome.gvfs
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gparted-full
- grilo-plugins
- gvfs
- hardinfo2
- cinnamon-gsettings-overrides
- kdePackages.kpmcore
- kdePackages.partitionmanager
- libmsgraph
- lomiri.lomiri-music-app
- lomiri.mediascanner2
- marble-shell-theme
- mate-control-center
- mate-panel-with-applets
- mate-settings-daemon-wrapped
- mate-utils
- matrix-gtk-theme
- mediawriter
- mojave-gtk-theme
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- ns-usbloader
- ntfs3g (ntfsprogs)
- os-prober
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
- partclone
- phosh
- phosh-mobile-settings
- planify
- pmount
- rapid-photo-downloader
- rapidraw
- swaynotificationcenter
- swaysettings
- testdisk
- testdisk-qt
- themechanger
- tokyonight-gtk-theme
- totem
- tparted
- udiskie
- udisks
- hyprpanel
- usermount
- valent
- veracrypt
- vifm-full
- vimix-gtk-themes
- wipefreespace

---

endeavour
<pre>[28/272] Compiling C object tests/test-model-sort.p/test-model-sort.c.o
[29/272] Compiling C object tests/test-model-filter.p/test-model-filter.c.o
[30/272] Compiling C object tests/test-task-model.p/test-task-model.c.o
[31/272] Compiling C object tests/interactive-test-colorbutton.p/interactive_test-colorbutton.c.o
[32/272] Compiling C object tests/interactive-test-animation.p/interactive_test-animation.c.o
../tests/interactive/test-animation.c: In function &#x27;main&#x27;:
../tests/interactive/test-animation.c:276:3: warning: &#x27;gtk_css_provider_load_from_data&#x27; is deprecated: Use &#x27;gtk_css_provider_load_from_string&#x27; instead [-Wdeprecated-declarations]
  276 |   gtk_css_provider_load_from_data (css_provider, css, -1);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/3nhbvz5vi9hxpqdc002b3b48jp9gr3pc-gtk4-4.22.4-dev/include/gtk-4.0/gtk/gtk.h:100,
                 from ../src/animation/gtd-timeline.h:26,
                 from ../src/animation/gtd-transition.h:23,
                 from ../src/animation/gtd-property-transition.h:23,
                 from ../src/animation/gtd-keyframe-transition.h:23,
                 from ../tests/interactive/test-animation.c:21:
/nix/store/3nhbvz5vi9hxpqdc002b3b48jp9gr3pc-gtk4-4.22.4-dev/include/gtk-4.0/gtk/gtkcssprovider.h:49:18: note: declared here
   49 | void             gtk_css_provider_load_from_data (GtkCssProvider  *css_provider,
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[33/272] Compiling C object tests/test-task-list.p/test-task-list.c.o
ninja: build stopped: subcommand failed.</pre>

unblob
<pre>            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 2728 warnings
tests/test_pool.py: 2 warnings
  /nix/store/76jq0mngg7m8zv5yjz1qgg0xspzi8x2w-python3-3.13.15/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=1513) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1039 passed, 1 skipped, 4 deselected, 2730 warnings in 350.73s (0:05:50) =</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
