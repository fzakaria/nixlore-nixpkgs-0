From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] gnome: 50.5 -> 50.6
Date: Wed, 04 Nov 2026 16:11:46 +0000
Message-ID: <575751.c6635648909@nixpkgs.nixlore.dev>
In-Reply-To: <575751@nixpkgs.nixlore.dev>
References: <575751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575751#issuecomment-6635648909
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575751`
Commit: `f710bd9357bc667550d86a18af63da69c1496ce2`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- msitools
- ltspice

  ✅ 170 packages built:

- abiword
- arc-theme
- asciidoc-full
- ayu-theme-gtk
- breeze-hacked-cursor-theme
- adapta-gtk-theme
- asciidoc-full-with-plugins
- arx-libertatis
- budgie-analogue-clock-applet
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- budgie-control-center
- capitaine-cursors
- buzztrax
- almanah
- catppuccin-cursors
- budgie-desktop-with-plugins
- budgie-desktop
- cheese
- clevis
- code-nautilus
- collabora-desktop
- collabora-online
- cinnamon-gsettings-overrides
- cinnamon
- coreboot-configurator
- cosmic-greeter
- crackxls
- collision
- cinnamon-screensaver
- diagrams-as-code
- disorderfs
- doodle
- dropbox-cli
- eiciel
- equilux-theme
- dblatexFull
- evolution-ews
- evolutionWithPlugins
- file-roller
- fim
- find-billy
- fzf-preview
- evolution
- gnome-commander
- gnome-browser-connector
- gnome-control-center
- gnome-music
- gnome-session
- gnome-shell
- gnome-terminal
- gnome-photos
- gnome-tweaks
- gnomeExtensions.desktop-icons-ng-ding
- gnome.nixos-gsettings-overrides
- gnomeExtensions.gsconnect
- gnomeExtensions.easyScreenCast
- gnumeric
- gnunet
- gnunet-messenger-cli
- goffice
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- grilo-plugins
- grisbi
- hackneyed
- hikounomizu
- inkscape
- cosmic-settings-daemon
- inkscape-with-extensions
- insync-nautilus
- iso-flags
- iso-flags-png-320x240
- inkscape-extensions.textext
- k40-whisperer
- gotenberg
- libcdr
- libextractor
- libgnunetchat
- libgsf
- libmwaw
- libpst
- libreoffice (libreoffice-still)
- rep (kakounePlugins.rep)
- libreoffice-collabora
- kdePackages.calligra
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-fresh
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-fresh-unwrapped
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- libvisio
- libvisio2svg
- libwpd
- libwpd_08
- libwpg
- localsearch
- lounge-gtk-theme
- luksmeta
- lyra-cursors
- marble-shell-theme
- mate-panel-with-applets
- mate-utils
- materia-theme
- materia-theme-transparent
- material-cursors
- matrix-gtk-theme
- mojave-gtk-theme
- mutter
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nip2
- numix-cursor-theme
- numix-solarized-gtk-theme
- orca
- lomiri.lomiri-docviewer-app
- pantheon.file-roller-contract
- papers
- pantheon.elementary-session-settings
- pdftowrite
- paperwork
- phoc
- phosh
- plata-theme
- pop-gtk-theme
- python313Packages.diagrams
- python313Packages.osc-diagram
- phosh-mobile-settings
- python313Packages.paperwork-backend
- recoll (python313Packages.recoll)
- python313Packages.paperwork-shell
- python314Packages.diagrams
- diffoscope
- python314Packages.osc-diagram
- python314Packages.paperwork-shell
- recoll-nox
- scribus
- python314Packages.paperwork-backend
- sla2pdf
- taler-exchange
- taler-mdb
- taler-merchant
- taler-challenger
- taler-sync
- taler-twister
- themechanger
- tang
- tokyonight-gtk-theme
- python314Packages.recoll
- tumbler
- totem
- vdrPlugins.xineliboutput
- vimix-gtk-themes
- volantes-cursors
- vimix-cursors
- wv
- wv2
- wpa_supplicant_gui
- unoconv
- convertx

---

msitools
<pre>▶ 1/1 msibuild - update _SummaryInformation table FAIL
[1/1] 🌘 msitools:Tools tests                   3s   3/15 subtests passed
[1/1] 🌑 msitools:Tools tests                   4s   8/20 subtests passed
1/1 msitools:Tools tests        ERROR           4.75s   exit status 1
&gt;&gt;&gt; UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 BUILDDIR=/build/msitools-0.106/build SRCDIR=/build/msitools-0.106 LD_LIBRARY_PATH=/build/msitools-0.106/build/libmsi MALLOC_PERTURB_=23 /build/msitools-0.106/subprojects/bats-core/bin/bats --tap /build/msitools-0.106/tests
 ✀
stderr:

(test program exited with status code 1)

Summary of Failures:

1/1 msitools:Tools tests ERROR           4.75s   exit status 1

Ok:                0
Fail:              1

Full log written to /build/msitools-0.106/build/meson-logs/testlog.txt</pre>
