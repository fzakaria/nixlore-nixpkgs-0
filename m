From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] ntfs3g: 2026.2.25 -> 2026.7.7
Date: Sun, 19 Jul 2026 20:09:59 +0000
Message-ID: <542700.r4731404970@nixpkgs.nixlore.dev>
In-Reply-To: <542700@nixpkgs.nixlore.dev>
References: <542700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542700#pullrequestreview-4731404970
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The build failure is unrelated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542700`
Commit: `7ed1391ca515700dce269877f329c0ea3195f0e8`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- chatty
- libgdata
- ventoy-full
- ventoy-full-gtk
- ventoy-full-qt

  :x: 1 package failed to build:

- unblob

  :white_check_mark: 143 packages built:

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
- autopsy
- ayatana-indicator-datetime
- blivet-gui
- bootiso
- bubblemail
- budgie-control-center
- calamares
- calamares-nixos
- calls
- cantata
- cheese
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- clementine
- distrobuilder
- endeavour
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
- hyprpanel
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
- plasticity
- pmount
- python313Packages.blivet
- python314Packages.blivet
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
- usbimager
- usermount
- valent
- veracrypt
- vifm-full
- vimix-gtk-themes
- wimlib
- wipefreespace
- woeusb

---

unblob
<pre>        finally:
            extractor.close()

        assert extractor.reports == []
        assert caught == []
&gt;       assert (tmp_path / &quot;extract&quot; / &quot;Vagrantfile&quot;).is_file()
E       AssertionError: assert False
E        +  where False = is_file()
E        +    where is_file = ((PosixPath(&#x27;/build/pytest-of-nixbld/pytest-0/test_extractall_ignores_gnu_ti0&#x27;) / &#x27;extract&#x27;) / &#x27;Vagrantfile&#x27;).is_file

tests/handlers/archive/test_tar.py:405: AssertionError
=============================== warnings summary ===============================
tests/test_handlers.py: 5456 warnings
  /nix/store/v9xb07wmdqxmb4qnjxjcckzs4ixviyvf-python3-3.13.14/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=1510) is multi-threaded, use of fork() may lead to deadlocks .
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/handlers/archive/test_tar.py::test_extractall_ignores_gnu_timestamp_prefix - AssertionError: assert False
= 1 failed, 1039 passed, 1 skipped, 4 deselected, 5456 warnings in 101.47s (0:01:41) =</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
