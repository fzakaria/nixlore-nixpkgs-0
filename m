From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colord: enable strictDeps,gpsd: enable strictDeps
Date: Fri, 04 Dec 2026 17:09:27 +0000
Message-ID: <597402.c7418516146@nixpkgs.nixlore.dev>
In-Reply-To: <597402@nixpkgs.nixlore.dev>
References: <597402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597402#issuecomment-7418516146
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597402`
Commit: `0726b9f38358f1a6b2d612c220be4d22495bddf7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- photoview
- scantpaper

  :white_check_mark: 132 packages built:

- adapta-gtk-theme
- alfred
- ansel
- ayatana-indicator-session
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-session
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cinnamon
- cinnamon-control-center
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- cinnamon-settings-daemon
- colord
- colord-gtk
- colord-gtk4
- darktable
- diffoscope
- direwolf-unstable
- gnome-browser-connector
- gnome-color-manager
- gnome-control-center
- gnome-disk-utility
- gnome-session
- gnome-settings-daemon
- gnome-settings-daemon48
- gnome-shell
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gpaste
- gpredict
- gpsd
- gthumb
- img2pdf
- indi-3rdparty.indi-gpsd
- indi-full
- indi-full-nonfree
- kara
- kdePackages.bluedevil
- kdePackages.kdeplasma-addons
- kdePackages.kinfocenter
- kdePackages.koi
- kdePackages.kscreen
- kdePackages.kup
- kdePackages.marble
- kdePackages.plasma-bigscreen
- kdePackages.plasma-browser-integration
- kdePackages.plasma-desktop
- kdePackages.plasma-login-manager
- kdePackages.plasma-mobile
- kdePackages.plasma-pa
- kdePackages.plasma-pass
- kdePackages.plasma-sdk
- kdePackages.plasma-setup
- kdePackages.plasma-workspace
- kdePackages.plasma5support
- kdePackages.powerdevil
- kdePackages.print-manager
- kdePackages.xdg-desktop-portal-kde
- kgeotag
- kstars
- manga-cli
- marble-shell-theme
- mepo
- merkaartor
- mutter
- mutter48
- nordic
- ocrmypdf
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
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
- paperless-ngx
- pdfarranger
- phoc
- phosh
- phosh-mobile-settings
- photoprism
- phrog
- pix
- plakativ
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- python313Packages.img2pdf
- python313Packages.ocrmypdf
- python314Packages.img2pdf
- python314Packages.ocrmypdf
- simple-scan
- streamcontroller
- themechanger
- tokyonight-gtk-theme
- utterly-nord-plasma
- viking
- waybar
- wingpanel-indicator-namarupa
- xdg-desktop-portal-gtk
- xfce4-settings
- xiccd

---

photoview
<pre>vendor/github.com/strukturag/libheif/go/heif/heif.go:640:78: cannot use uint32(chroma) (value of type uint32) as C.heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:53: cannot use uint32(colorspace) (value of type uint32) as C.heif_colorspace value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:73: cannot use uint32(chroma) (value of type uint32) as C.heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:684:45: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:690:46: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:696:54: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:702:60: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: too many errors
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/mattn/go-sqlite3
sqlite3-binding.c: In function &#x27;sqlite3ShadowTableName&#x27;:
sqlite3-binding.c:123133:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
123133 |   zTail = strrchr(zName, &#x27;_&#x27;);
       |         ^
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set</pre>

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:478: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.14.10-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.94%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_211_tools.py::test_analyse_blank - IndexError: list index out of range
FAILED scantpaper/tests/test_211_tools.py::test_analyse_dark - IndexError: list index out of range
= 2 failed, 977 passed, 1 skipped, 5 xfailed, 831 warnings in 272.92s (0:04:32) =</pre>
