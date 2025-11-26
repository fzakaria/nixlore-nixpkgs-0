From: "zilti" <zilti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris: doesn't work with umu-launcher
Date: Wed, 26 Nov 2025 13:04:38 +0000
Message-ID: <465252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465252
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Seriously. Why even have the package in the repo if it is so utterly broken? Half the dependencies are missing and have to be installed separately, and then it's going to fail when trying to install a game due to excessive symbolic linking depth and an shm_unlink error.

### Steps to reproduce

Install Lutris, winetricks, innoextract, umu-launcher and proton-ge-bin. Attempt to install a game with a Lutris installer. Watch it fail.

### Expected behaviour

Installation works.

### Screenshots

_No response_

### Relevant log output

```console
lutris-wrapper: /etc/profiles/per-user/zilti/bin/umu-run
Started initial process 7123 from /etc/profiles/per-user/zilti/bin/umu-run /home/zilti/.cache/lutris/installer/the-settlers-4-gold-edition/gog/setup_the_settlers_4_gold_2.50.1516_v2_(30536).exe /SP- /NOCANCEL
Start monitoring process.
[umu.__main__:78] DEBUG: SHELL=/run/current-system/sw/bin/bash
[umu.__main__:78] DEBUG: __ETC_PROFILE_DONE=1
[umu.__main__:78] DEBUG: __EGL_VENDOR_LIBRARY_DIRS=/run/opengl-driver/share/glvnd/egl_vendor.d:/run/opengl-driver-32/share/glvnd/egl_vendor.d
[umu.__main__:78] DEBUG: __HM_SESS_VARS_SOURCED=1
[umu.__main__:78] DEBUG: HYPRLAND_CMD=/etc/profiles/per-user/zilti/bin/Hyprland
[umu.__main__:78] DEBUG: XDG_CONFIG_DIRS=/home/zilti/.config/kdedefaults:/etc/xdg:/guix/current/etc/xdg:/home/zilti/.guix-home/profile/etc/xdg:/home/zilti/.guix-profile/etc/xdg:/home/zilti/.local/share/flatpak/exports/etc/xdg:/var/lib/flatpak/exports/etc/xdg:/home/zilti/.nix-profile/etc/xdg:/nix/profile/etc/xdg:/home/zilti/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/zilti/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
[umu.__main__:78] DEBUG: GTK_IM_MODULE=xim
[umu.__main__:78] DEBUG: XDG_BACKEND=wayland
[umu.__main__:78] DEBUG: PKG_CONFIG_PATH=/usr/lib/pkgconfig
[umu.__main__:78] DEBUG: PYTHONNOUSERSITE=true
[umu.__main__:78] DEBUG: SD_ROOT=/home/zilti/.local/nixconfig/sd
[umu.__main__:78] DEBUG: SSH_AUTH_SOCK=/run/user/1000/gnupg/S.gpg-agent.ssh
[umu.__main__:78] DEBUG: XDG_DATA_HOME=/home/zilti/.local/share
[umu.__main__:78] DEBUG: __GL_SHADER_DISK_CACHE_PATH=/home/zilti/.cache/lutris/shaders/wine
[umu.__main__:78] DEBUG: XDG_CONFIG_HOME=/home/zilti/.config
[umu.__main__:78] DEBUG: XCURSOR_PATH=/etc/profiles/per-user/zilti/share/icons:/home/zilti/.icons:/home/zilti/.local/share/icons:/guix/current/share/icons:/guix/current/share/pixmaps:/home/zilti/.guix-home/profile/share/icons:/home/zilti/.guix-home/profile/share/pixmaps:/home/zilti/.guix-profile/share/icons:/home/zilti/.guix-profile/share/pixmaps:/home/zilti/.local/share/flatpak/exports/share/icons:/home/zilti/.local/share/flatpak/exports/share/pixmaps:/var/lib/flatpak/exports/share/icons:/var/lib/flatpak/exports/share/pixmaps:/home/zilti/.nix-profile/share/icons:/home/zilti/.nix-profile/share/pixmaps:/nix/profile/share/icons:/nix/profile/share/pixmaps:/home/zilti/.local/state/nix/profile/share/icons:/home/zilti/.local/state/nix/profile/share/pixmaps:/etc/profiles/per-user/zilti/share/icons:/etc/profiles/per-user/zilti/share/pixmaps:/nix/var/nix/profiles/default/share/icons:/nix/var/nix/profiles/default/share/pixmaps:/run/current-system/sw/share/icons:/run/current-system/sw/share/pixmaps
[umu.__main__:78] DEBUG: LOCALE_ARCHIVE_2_27=/nix/store/hjlkypp9lpxwzsjycpy7nqg2mnl7qhzv-glibc-locales-2.40-66/lib/locale/locale-archive
[umu.__main__:78] DEBUG: GNUPGHOME=/home/zilti/.gnupg
[umu.__main__:78] DEBUG: GDK_PIXBUF_MODULE_FILE=/nix/store/yba4slcxfgpwviaiji43gyq8skvjm4y1-librsvg-2.61.3/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
[umu.__main__:78] DEBUG: HL_INITIAL_WORKSPACE_TOKEN=9c4211fc-dcc1-41ee-97a4-37a97c9144b3
[umu.__main__:78] DEBUG: XCURSOR_SIZE=32
[umu.__main__:78] DEBUG: WINE_MONO_CACHE_DIR=/home/zilti/.local/share/lutris/runners/proton/proton-ge-bin-ge-proton10-25/files/mono
[umu.__main__:78] DEBUG: EDITOR=/nix/store/da0kzm3mwirygqb5mkc61p1w7v0kl5pj-editor
[umu.__main__:78] DEBUG: GST_PLUGIN_SYSTEM_PATH_1_0=/usr/lib/gstreamer-1.0:/usr/lib32/gstreamer-1.0
[umu.__main__:78] DEBUG: XDG_SEAT=seat0
[umu.__main__:78] DEBUG: PWD=/home/zilti/.cache/lutris/installer/the-settlers-4-gold-edition/gog
[umu.__main__:78] DEBUG: NIX_PROFILES=/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/zilti /home/zilti/.local/state/nix/profile /nix/profile /home/zilti/.nix-profile /var/lib/flatpak/exports /home/zilti/.local/share/flatpak/exports /home/zilti/.guix-profile /home/zilti/.guix-home/profile /guix/current
[umu.__main__:78] DEBUG: PASSAGE_DIR=/home/zilti/.local/share/passage
[umu.__main__:78] DEBUG: LOGNAME=zilti
[umu.__main__:78] DEBUG: XDG_SESSION_TYPE=wayland
[umu.__main__:78] DEBUG: SDL_JOYSTICK_DISABLE_UDEV=1
[umu.__main__:78] DEBUG: CUPS_DATADIR=/nix/store/ncc3ra1mikrgapd74czwx444gsl32k6c-cups-progs/share/cups
[umu.__main__:78] DEBUG: NIX_PATH=nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels
[umu.__main__:78] DEBUG: NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix
[umu.__main__:78] DEBUG: WINEESYNC=1
[umu.__main__:78] DEBUG: TZ=Europe/Berlin
[umu.__main__:78] DEBUG: LUTRIS_GAME_UUID=79ac8a4c-1a85-4ff8-8acc-3672ef2c38dc
[umu.__main__:78] DEBUG: QT_STYLE_OVERRIDE=breeze
[umu.__main__:78] DEBUG: GTK2_RC_FILES=/home/zilti/.gtkrc-2.0
[umu.__main__:78] DEBUG: GI_TYPELIB_PATH=/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/girepository-1.0:/nix/store/r5372fqgyfzdpp2x8qzh4l649ljs7vkl-gobject-introspection-1.86.0/lib/girepository-1.0:/nix/store/cfnas28yx8ni9izjmk3f9hgwzin798nl-gdk-pixbuf-2.44.4/lib/girepository-1.0:/nix/store/yba4slcxfgpwviaiji43gyq8skvjm4y1-librsvg-2.61.3/lib/girepository-1.0:/nix/store/ildy6f9q59c8c4imgwcbdbf3xc9dnc5j-at-spi2-core-2.58.1/lib/girepository-1.0:/nix/store/6546hslddlnvg5fmx8vv3man2blcprib-gsettings-desktop-schemas-49.1/lib/girepository-1.0:/nix/store/8mk1lafnnrx0a6lvjh69afm8w3i4pvqx-harfbuzz-12.1.0/lib/girepository-1.0:/nix/store/2ryq506h3bjvkrbydqjrr5b4id9m63a3-pango-1.57.0/lib/girepository-1.0:/nix/store/cs86fhm7hsgxm20m826cl5qqc4nyg33s-gtk+3-3.24.51/lib/girepository-1.0:/nix/store/s480ywmqls9y4g6a12p742afg99ppykw-gnome-desktop-44.4/lib/girepository-1.0:/nix/store/zvz16r8szmxhpvl36fs3b4izbcr4swmm-libnotify-0.8.7/lib/girepository-1.0:/nix/store/sawby4ngiah8ppp2v4bvmagmdvis6wmk-libsoup-3.6.5/lib/girepository-1.0:/nix/store/34022hq0h4n9lsmdza1r4wjwh2vh6srf-webkitgtk-2.50.2+abi=4.1/lib/girepository-1.0:/nix/store/lmp545n4c1a2r2mmi3bvx2w39siq6g52-gst-plugins-bad-1.26.5/lib/girepository-1.0:/nix/store/rx6maqnmpl1kjjhf9mdi2953akv55f8q-gstreamer-1.26.5/lib/girepository-1.0:/nix/store/xh8mhrqk98blc285c1qbrb9nzdssqzr1-gst-plugins-base-1.26.5/lib/girepository-1.0:/nix/store/k541jwmqb4gi44c77y9cb9x7p84r5fzd-gobject-introspection-wrapped-1.86.0/lib/girepository-1.0
[umu.__main__:78] DEBUG: WINEARCH=win64
[umu.__main__:78] DEBUG: HOME=/home/zilti
[umu.__main__:78] DEBUG: SSH_ASKPASS=/etc/profiles/per-user/zilti/bin/ksshaskpass
[umu.__main__:78] DEBUG: LANG=de_CH.UTF-8
[umu.__main__:78] DEBUG: TMUX_TMPDIR=/run/user/1000
[umu.__main__:78] DEBUG: WINEPREFIX=/home/zilti/Games/gog/the-settlers-4-gold-edition
[umu.__main__:78] DEBUG: _JAVA_AWT_WM_NONREPARENTING=1
[umu.__main__:78] DEBUG: XDG_CURRENT_DESKTOP=Hyprland
[umu.__main__:78] DEBUG: DXVK_LOG_LEVEL=error
[umu.__main__:78] DEBUG: WAYLAND_DISPLAY=wayland-1
[umu.__main__:78] DEBUG: WEBKIT_DISABLE_DMABUF_RENDERER=1
[umu.__main__:78] DEBUG: SD_EDITOR=emacsclient
[umu.__main__:78] DEBUG: DXVK_ENABLE_NVAPI=1
[umu.__main__:78] DEBUG: PROTON_VERB=runinprefix
[umu.__main__:78] DEBUG: QT_QPA_PLATFORM=wayland
[umu.__main__:78] DEBUG: XDG_CACHE_HOME=/home/zilti/.cache
[umu.__main__:78] DEBUG: NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/zilti
[umu.__main__:78] DEBUG: INFOPATH=/guix/current/info:/guix/current/share/info:/home/zilti/.guix-home/profile/info:/home/zilti/.guix-home/profile/share/info:/home/zilti/.guix-profile/info:/home/zilti/.guix-profile/share/info:/home/zilti/.local/share/flatpak/exports/info:/home/zilti/.local/share/flatpak/exports/share/info:/var/lib/flatpak/exports/info:/var/lib/flatpak/exports/share/info:/home/zilti/.nix-profile/info:/home/zilti/.nix-profile/share/info:/nix/profile/info:/nix/profile/share/info:/home/zilti/.local/state/nix/profile/info:/home/zilti/.local/state/nix/profile/share/info:/etc/profiles/per-user/zilti/info:/etc/profiles/per-user/zilti/share/info:/nix/var/nix/profiles/default/info:/nix/var/nix/profiles/default/share/info:/run/current-system/sw/info:/run/current-system/sw/share/info
[umu.__main__:78] DEBUG: WINEDLLOVERRIDES=winemenubuilder=
[umu.__main__:78] DEBUG: RTC_USE_PIPEWIRE=true
[umu.__main__:78] DEBUG: TERM=linux
[umu.__main__:78] DEBUG: __GL_SHADER_DISK_CACHE=1
[umu.__main__:78] DEBUG: GTK_PATH=/guix/current/lib/gtk-2.0:/guix/current/lib/gtk-3.0:/guix/current/lib/gtk-4.0:/home/zilti/.guix-home/profile/lib/gtk-2.0:/home/zilti/.guix-home/profile/lib/gtk-3.0:/home/zilti/.guix-home/profile/lib/gtk-4.0:/home/zilti/.guix-profile/lib/gtk-2.0:/home/zilti/.guix-profile/lib/gtk-3.0:/home/zilti/.guix-profile/lib/gtk-4.0:/home/zilti/.local/share/flatpak/exports/lib/gtk-2.0:/home/zilti/.local/share/flatpak/exports/lib/gtk-3.0:/home/zilti/.local/share/flatpak/exports/lib/gtk-4.0:/var/lib/flatpak/exports/lib/gtk-2.0:/var/lib/flatpak/exports/lib/gtk-3.0:/var/lib/flatpak/exports/lib/gtk-4.0:/home/zilti/.nix-profile/lib/gtk-2.0:/home/zilti/.nix-profile/lib/gtk-3.0:/home/zilti/.nix-profile/lib/gtk-4.0:/nix/profile/lib/gtk-2.0:/nix/profile/lib/gtk-3.0:/nix/profile/lib/gtk-4.0:/home/zilti/.local/state/nix/profile/lib/gtk-2.0:/home/zilti/.local/state/nix/profile/lib/gtk-3.0:/home/zilti/.local/state/nix/profile/lib/gtk-4.0:/etc/profiles/per-user/zilti/lib/gtk-2.0:/etc/profiles/per-user/zilti/lib/gtk-3.0:/etc/profiles/per-user/zilti/lib/gtk-4.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-4.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0:/run/current-system/sw/lib/gtk-4.0
[umu.__main__:78] DEBUG: ACLOCAL_PATH=/usr/share/aclocal
[umu.__main__:78] DEBUG: PROTON_EAC_RUNTIME=/home/zilti/.local/share/lutris/runtime/eac_runtime
[umu.__main__:78] DEBUG: APPIMAGE_EXTRACT_AND_RUN=1
[umu.__main__:78] DEBUG: USER=zilti
[umu.__main__:78] DEBUG: TZDIR=/etc/zoneinfo
[umu.__main__:78] DEBUG: PASSAGE_IDENTITIES_FILE=/home/zilti/.ssh/personal_ed
[umu.__main__:78] DEBUG: HYPRLAND_INSTANCE_SIGNATURE=unknown_1764161516_1981253727
[umu.__main__:78] DEBUG: DISPLAY=:0
[umu.__main__:78] DEBUG: NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu=1
[umu.__main__:78] DEBUG: NIX_CFLAGS_LINK=-L/usr/lib -L/usr/lib32
[umu.__main__:78] DEBUG: SHLVL=0
[umu.__main__:78] DEBUG: WINE_GECKO_CACHE_DIR=/home/zilti/.local/share/lutris/runners/proton/proton-ge-bin-ge-proton10-25/files/gecko
[umu.__main__:78] DEBUG: MOZ_ENABLE_WAYLAND=1
[umu.__main__:78] DEBUG: GUIX_LOCPATH=/guix/current/lib/locale:/home/zilti/.guix-home/profile/lib/locale:/home/zilti/.guix-profile/lib/locale
[umu.__main__:78] DEBUG: BW_SESSION=
[umu.__main__:78] DEBUG: PAGER=less
[umu.__main__:78] DEBUG: NIX_CFLAGS_COMPILE=-idirafter /usr/include
[umu.__main__:78] DEBUG: QTWEBKIT_PLUGIN_PATH=/guix/current/lib/mozilla/plugins/:/home/zilti/.guix-home/profile/lib/mozilla/plugins/:/home/zilti/.guix-profile/lib/mozilla/plugins/:/home/zilti/.local/share/flatpak/exports/lib/mozilla/plugins/:/var/lib/flatpak/exports/lib/mozilla/plugins/:/home/zilti/.nix-profile/lib/mozilla/plugins/:/nix/profile/lib/mozilla/plugins/:/home/zilti/.local/state/nix/profile/lib/mozilla/plugins/:/etc/profiles/per-user/zilti/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
[umu.__main__:78] DEBUG: __NIXOS_SET_ENVIRONMENT_DONE=1
[umu.__main__:78] DEBUG: XDG_VTNR=1
[umu.__main__:78] DEBUG: LIBGL_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
[umu.__main__:78] DEBUG: XDG_SESSION_ID=1
[umu.__main__:78] DEBUG: LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
[umu.__main__:78] DEBUG: LESSKEYIN_SYSTEM=/nix/store/rn7lm7ldbcphqj9j8x3zibqb0m7497c2-lessconfig
[umu.__main__:78] DEBUG: WINEDEBUG=-all
[umu.__main__:78] DEBUG: QML2_IMPORT_PATH=/etc/profiles/per-user/zilti/lib/qt-5.15.18/qml:/etc/profiles/per-user/zilti/lib/qt-6/qml:/guix/current/lib/qt-5.15.18/qml:/guix/current/lib/qt-6/qml:/home/zilti/.guix-home/profile/lib/qt-5.15.18/qml:/home/zilti/.guix-home/profile/lib/qt-6/qml:/home/zilti/.guix-profile/lib/qt-5.15.18/qml:/home/zilti/.guix-profile/lib/qt-6/qml:/home/zilti/.local/share/flatpak/exports/lib/qt-5.15.18/qml:/home/zilti/.local/share/flatpak/exports/lib/qt-6/qml:/var/lib/flatpak/exports/lib/qt-5.15.18/qml:/var/lib/flatpak/exports/lib/qt-6/qml:/home/zilti/.nix-profile/lib/qt-5.15.18/qml:/home/zilti/.nix-profile/lib/qt-6/qml:/nix/profile/lib/qt-5.15.18/qml:/nix/profile/lib/qt-6/qml:/home/zilti/.local/state/nix/profile/lib/qt-5.15.18/qml:/home/zilti/.local/state/nix/profile/lib/qt-6/qml:/etc/profiles/per-user/zilti/lib/qt-5.15.18/qml:/etc/profiles/per-user/zilti/lib/qt-6/qml:/nix/var/nix/profiles/default/lib/qt-5.15.18/qml:/nix/var/nix/profiles/default/lib/qt-6/qml:/run/current-system/sw/lib/qt-5.15.18/qml:/run/current-system/sw/lib/qt-6/qml
[umu.__main__:78] DEBUG: TERMINFO_DIRS=/guix/current/share/terminfo:/home/zilti/.guix-home/profile/share/terminfo:/home/zilti/.guix-profile/share/terminfo:/home/zilti/.local/share/flatpak/exports/share/terminfo:/var/lib/flatpak/exports/share/terminfo:/home/zilti/.nix-profile/share/terminfo:/nix/profile/share/terminfo:/home/zilti/.local/state/nix/profile/share/terminfo:/etc/profiles/per-user/zilti/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
[umu.__main__:78] DEBUG: XDG_STATE_HOME=/home/zilti/.local/state
[umu.__main__:78] DEBUG: LD_LIBRARY_PATH=/home/zilti/.local/share/lutris/runners/proton/proton-ge-bin-ge-proton10-25/files/lib:/lib:/lib32:/nix/store/ryf36vcklwvryqj77bkxai2gfiji6lyy-glibc-2.40-66/lib:/run/opengl-driver/lib:/lib64:/usr/lib32:/usr/lib64:/home/zilti/.local/share/lutris/runtime/Ubuntu-18.04-i686:/home/zilti/.local/share/lutris/runtime/steam/i386/lib/i386-linux-gnu:/home/zilti/.local/share/lutris/runtime/steam/i386/lib:/home/zilti/.local/share/lutris/runtime/steam/i386/usr/lib/i386-linux-gnu:/home/zilti/.local/share/lutris/runtime/steam/i386/usr/lib:/home/zilti/.local/share/lutris/runtime/Ubuntu-18.04-x86_64:/home/zilti/.local/share/lutris/runtime/steam/amd64/lib/x86_64-linux-gnu:/home/zilti/.local/share/lutris/runtime/steam/amd64/lib:/home/zilti/.local/share/lutris/runtime/steam/amd64/usr/lib/x86_64-linux-gnu:/home/zilti/.local/share/lutris/runtime/steam/amd64/usr/lib
[umu.__main__:78] DEBUG: XDG_RUNTIME_DIR=/run/user/1000
[umu.__main__:78] DEBUG: NIX_XDG_DESKTOP_PORTAL_DIR=/etc/profiles/per-user/zilti/share/xdg-desktop-portal/portals
[umu.__main__:78] DEBUG: LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
[umu.__main__:78] DEBUG: GREETD_SOCK=/run/greetd-2266.sock
[umu.__main__:78] DEBUG: NIXOS_XDG_OPEN_USE_PORTAL=1
[umu.__main__:78] DEBUG: CHICKEN_DOC_REPOSITORY=/home/zilti/.local/chicken/doc/chicken-doc
[umu.__main__:78] DEBUG: XCURSOR_THEME=Hackneyed
[umu.__main__:78] DEBUG: XDG_DATA_DIRS=/nix/store/dqps9041bah2v9c4s5ybdiz9zzk9llb3-lutris-unwrapped-0.5.19/share:/nix/store/6546hslddlnvg5fmx8vv3man2blcprib-gsettings-desktop-schemas-49.1/share/gsettings-schemas/gsettings-desktop-schemas-49.1:/nix/store/cs86fhm7hsgxm20m826cl5qqc4nyg33s-gtk+3-3.24.51/share/gsettings-schemas/gtk+3-3.24.51:/nix/store/7k1awkdb4s3xdg13vqw782wm4pkdj4dl-network-manager-applet-1.36.0/share:/nix/store/3dk1l3nr2y6vxi605bi6b6b9bj787fl8-desktops/share:/guix/current/share:/home/zilti/.guix-home/profile/share:/home/zilti/.guix-profile/share:/home/zilti/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/zilti/.nix-profile/share:/nix/profile/share:/home/zilti/.local/state/nix/profile/share:/etc/profiles/per-user/zilti/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/run/opengl-driver/share:/run/opengl-driver-32/share:/usr/local/share:/usr/share:/run/opengl-driver/share:/run/opengl-driver-32/share
[umu.__main__:78] DEBUG: LIBEXEC_PATH=/guix/current/libexec:/home/zilti/.guix-home/profile/libexec:/home/zilti/.guix-profile/libexec:/home/zilti/.local/share/flatpak/exports/libexec:/var/lib/flatpak/exports/libexec:/home/zilti/.nix-profile/libexec:/nix/profile/libexec:/home/zilti/.local/state/nix/profile/libexec:/etc/profiles/per-user/zilti/libexec:/nix/var/nix/profiles/default/libexec:/run/current-system/sw/libexec
[umu.__main__:78] DEBUG: PROTON_DXVK_D3D8=1
[umu.__main__:78] DEBUG: PROTONPATH=/home/zilti/.local/share/lutris/runners/proton/proton-ge-bin-ge-proton10-25
[umu.__main__:78] DEBUG: PATH=/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin:/nix/store/ycy0bm7c2jic2l73vmqfyqqkwgvfgsxx-python3.13-umu-launcher-unwrapped-1.3.0/bin:/nix/store/3vg9crbp6bk8id5jvgmkqyaacg52icbc-python3.13-httpx-0.28.1/bin:/nix/store/a08p0c01w52xp24ssf52p9h7scm75g0y-python3.13-charset-normalizer-3.4.3/bin:/nix/store/r7cs2cad91rsrbl9a9xh4403jgq720gy-python3.13-cbor2-5.7.0/bin:/run/wrappers/bin:/usr/bin:/usr/sbin:/nix/store/4zmwsii9g2qnqpyrdnxzp38b73lwb2rn-xrandr-1.5.3/bin:/nix/store/5z6c8xqc8xsmvv9kkfvsbm9qzl25gc7z-pciutils-3.14.0/bin:/nix/store/a51aldd1hxyzmvwkzikfxid84q44rinh-psmisc-23.7/bin:/nix/store/hwnr80qj1apgcqma6nn1lqjq8ygj4zw7-mesa-demos-9.0.0/bin:/nix/store/xvlv0alhsvkjp5qvgdhw5q4919pl424p-vulkan-tools-1.4.328.0/bin:/nix/store/m4mscsv912sk7a6mw2nbhv66nsiap9s2-pulseaudio-17.0/bin:/nix/store/6a9v4qi3y51a40j26vvvmhrzwd3vpqkm-p7zip-17.06/bin:/nix/store/gvh6qxsj9gygjvsg450ki5hpak1y16iw-xgamma-1.0.8/bin:/nix/store/h68qi9iscyr6w7as0z9s2hgsbzmc6k54-libstrangle-unstable-202202022/bin:/nix/store/sh0vknr1wyiiabd30gl3kfni0nxg2cyv-fluidsynth-2.5.1/bin:/nix/store/fcqqj50800cprqzg9fab7sylgv4manax-xorg-server-21.1.20/bin:/nix/store/il3v6w8wb87yjn3mgr8hv0clnmz8m6pm-setxkbmap-1.3.4/bin:/nix/store/14zsmwzjbnxnw043mdmnwrq3cxslwhxp-xkbcomp-1.4.7/bin:/nix/store/3c6r8gh8zrqw8xmncmlj9vivz9rz6r30-util-linux-2.41.2-bin/bin:/nix/store/dqps9041bah2v9c4s5ybdiz9zzk9llb3-lutris-unwrapped-0.5.19/bin:/nix/store/yi6vbzzahnfgw9j0rsnzhfjan52yggr6-python3.13-distro-1.9.0/bin:/nix/store/xjg6wzqbl81nsg1cdy67qpgv1d8hhxf7-gobject-introspection-wrapped-1.86.0-dev/bin:/nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/bin:/nix/store/kwr2jkqrbf6gsalagrka7gb7yrn71qpi-gettext-0.25.1/bin:/nix/store/6mhypw5m1hbqn2glq4lhrlhbgdczdka5-glib-2.86.1-bin/bin:/run/wrappers/bin:/usr/bin:/usr/sbin:/home/zilti/.config/emacs/bin:/home/zilti/.local/bin:/run/wrappers/bin:/guix/current/bin:/home/zilti/.guix-home/profile/bin:/home/zilti/.guix-profile/bin:/home/zilti/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/zilti/.nix-profile/bin:/nix/profile/bin:/home/zilti/.local/state/nix/profile/bin:/etc/profiles/per-user/zilti/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:~/.local/bin:/nix/store/xwydcyvlsa3cvssk0y5llgdhlhjvmqdm-binutils-wrapper-2.44/bin:/nix/store/daiyd0rd0dbq0sl02ja9knzlzfqnm1s3-hyprland-qtutils-0.1.5/bin:/nix/store/5z6c8xqc8xsmvv9kkfvsbm9qzl25gc7z-pciutils-3.14.0/bin:/nix/store/fixvzqqw9d554r9nkq77w17jb3j7spvh-pkgconf-wrapper-2.4.3/bin
[umu.__main__:78] DEBUG: DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
[umu.__main__:78] DEBUG: PASSWORD_STORE_DIR=/home/zilti/.local/share/password-store
[umu.__main__:78] DEBUG: WINE=/home/zilti/.local/share/lutris/runners/proton/proton-ge-bin-ge-proton10-25/files/bin/wine
[umu.__main__:78] DEBUG: NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu=1
[umu.__main__:78] DEBUG: KPACKAGE_DEP_RESOLVERS_PATH=/nix/store/nggvn4dby6k638pacilfd6zjy1cm2dgy-frameworkintegration-6.20.0/libexec/kf6/kpackagehandlers
[umu.__main__:78] DEBUG: VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
[umu.__main__:78] DEBUG: QT_PLUGIN_PATH=/etc/profiles/per-user/zilti/lib/qt-5.15.18/plugins:/etc/profiles/per-user/zilti/lib/qt-6/plugins:/guix/current/lib/qt-5.15.18/plugins:/guix/current/lib/qt-6/plugins:/home/zilti/.guix-home/profile/lib/qt-5.15.18/plugins:/home/zilti/.guix-home/profile/lib/qt-6/plugins:/home/zilti/.guix-profile/lib/qt-5.15.18/plugins:/home/zilti/.guix-profile/lib/qt-6/plugins:/home/zilti/.local/share/flatpak/exports/lib/qt-5.15.18/plugins:/home/zilti/.local/share/flatpak/exports/lib/qt-6/plugins:/var/lib/flatpak/exports/lib/qt-5.15.18/plugins:/var/lib/flatpak/exports/lib/qt-6/plugins:/home/zilti/.nix-profile/lib/qt-5.15.18/plugins:/home/zilti/.nix-profile/lib/qt-6/plugins:/nix/profile/lib/qt-5.15.18/plugins:/nix/profile/lib/qt-6/plugins:/home/zilti/.local/state/nix/profile/lib/qt-5.15.18/plugins:/home/zilti/.local/state/nix/profile/lib/qt-6/plugins:/etc/profiles/per-user/zilti/lib/qt-5.15.18/plugins:/etc/profiles/per-user/zilti/lib/qt-6/plugins:/nix/var/nix/profiles/default/lib/qt-5.15.18/plugins:/nix/var/nix/profiles/default/lib/qt-6/plugins:/run/current-system/sw/lib/qt-5.15.18/plugins:/run/current-system/sw/lib/qt-6/plugins
[umu.__main__:78] DEBUG: UMU_LOG=1
[umu.__main__:78] DEBUG: WINEFSYNC=1
[umu.__main__:78] DEBUG: DXVK_NVAPIHACK=0
[umu.__main__:78] DEBUG: WINE_FULLSCREEN_FSR=1
[umu.__main__:78] DEBUG: PROTON_BATTLEYE_RUNTIME=/home/zilti/.local/share/lutris/runtime/battleye_runtime
[umu.__main__:78] DEBUG: GAMEID=umu-default
[umu.__main__:78] DEBUG: NIX_LDFLAGS=-L/usr/lib -L/usr/lib32
[umu.__main__:78] DEBUG: HYPRCURSOR_SIZE=32
[umu.umu_run:776] INFO: umu-launcher version 1.3.0 (3.13.9 (main, Oct 14 2025, 13:52:31) [GCC 14.3.0])
[umu.umu_run:782] DEBUG: Connecting to '1.1.1.1'...
[umu.umu_run:698] DEBUG: PROTONPATH set, resolving its required runtime
[umu.umu_runtime:236] DEBUG: Local: /home/zilti/.local/share/umu/steamrt3
[umu.umu_runtime:278] DEBUG: Existing install detected
[umu.umu_runtime:279] DEBUG: Using container runtime 'steamrt3' aka 'sniper'
[umu.umu_runtime:280] DEBUG: Checking updates for 'steamrt3'...
[umu.umu_runtime:324] DEBUG: Sending request to 'repo.steampowered.com/steamrt3/images/latest-public-beta/VERSION.txt?version=xmn_kR-NcTM-ayyFRgkbrQ' for 'VERSION.txt'...
[umu.umu_run:883] DEBUG: WINEPREFIX=/home/zilti/Games/gog/the-settlers-4-gold-edition
[umu.umu_run:883] DEBUG: GAMEID=umu-default
[umu.umu_run:883] DEBUG: PROTON_CRASH_REPORT_DIR=/tmp/umu_crashreports
[umu.umu_run:883] DEBUG: PROTONPATH=/nix/store/w0z5p28f9xyw2516my2flh2bxnhisq0h-proton-ge-bin-GE-Proton10-25-steamcompattool
[umu.umu_run:883] DEBUG: STEAM_COMPAT_APP_ID=default
[umu.umu_run:883] DEBUG: STEAM_COMPAT_TOOL_PATHS=/nix/store/w0z5p28f9xyw2516my2flh2bxnhisq0h-proton-ge-bin-GE-Proton10-25-steamcompattool:/home/zilti/.local/share/umu/steamrt3
[umu.umu_run:883] DEBUG: STEAM_COMPAT_LIBRARY_PATHS=/home
[umu.umu_run:883] DEBUG: STEAM_COMPAT_MOUNTS=/nix/store/w0z5p28f9xyw2516my2flh2bxnhisq0h-proton-ge-bin-GE-Proton10-25-steamcompattool:/home/zilti/.local/share/umu/steamrt3
[umu.umu_run:883] DEBUG: STEAM_COMPAT_INSTALL_PATH=/home/zilti/.cache/lutris/installer/the-settlers-4-gold-edition/gog
[umu.umu_run:883] DEBUG: STEAM_COMPAT_CLIENT_INSTALL_PATH=
[umu.umu_run:883] DEBUG: STEAM_COMPAT_DATA_PATH=/home/zilti/Games/gog/the-settlers-4-gold-edition
[umu.umu_run:883] DEBUG: STEAM_COMPAT_SHADER_PATH=/home/zilti/Games/gog/the-settlers-4-gold-edition/shadercache
[umu.umu_run:883] DEBUG: FONTCONFIG_PATH=
[umu.umu_run:883] DEBUG: EXE=/home/zilti/.cache/lutris/installer/the-settlers-4-gold-edition/gog/setup_the_settlers_4_gold_2.50.1516_v2_(30536).exe
[umu.umu_run:883] DEBUG: SteamAppId=default
[umu.umu_run:883] DEBUG: SteamGameId=default
[umu.umu_run:883] DEBUG: STEAM_RUNTIME_LIBRARY_PATH=/home/zilti/.local/share/lutris/runtime/steam/amd64/usr/lib/x86_64-linux-gnu:/run/opengl-driver/lib:/nix/store/ryf36vcklwvryqj77bkxai2gfiji6lyy-glibc-2.40-66/lib:/usr/lib32:/home/zilti/.local/share/lutris/runtime/Ubuntu-18.04-x86_64:/home/zilti/.local/share/lutris/runtime/steam/amd64/lib:/nix/store/p9f5lpsfcgkcmxzz9rb3m5z9iinkj503-mesa-25.3.0/lib:/lib:/home/zilti/.local/share/lutris/runtime/steam/amd64/usr/lib:/home/zilti/.local/share/lutris/runtime/steam/i386/lib/i386-linux-gnu:/home/zilti/.local/share/lutris/runners/proton/proton-ge-bin-ge-proton10-25/files/lib:/home/zilti/.local/share/lutris/runtime/steam/i386/usr/lib:/home/zilti/.local/share/lutris/runtime/Ubuntu-18.04-i686:/home/zilti/.cache/lutris/installer/the-settlers-4-gold-edition/gog:/home/zilti/.local/share/lutris/runtime/steam/amd64/lib/x86_64-linux-gnu:/home/zilti/.local/share/lutris/runtime/steam/i386/usr/lib/i386-linux-gnu:/lib64:/usr/lib64:/lib32:/home/zilti/.local/share/lutris/runtime/steam/i386/lib
[umu.umu_run:883] DEBUG: STORE=
[umu.umu_run:883] DEBUG: PROTON_VERB=runinprefix
[umu.umu_run:883] DEBUG: UMU_ID=umu-default
[umu.umu_run:883] DEBUG: UMU_ZENITY=
[umu.umu_run:883] DEBUG: UMU_NO_RUNTIME=
[umu.umu_run:883] DEBUG: UMU_RUNTIME_UPDATE=
[umu.umu_run:883] DEBUG: UMU_NO_PROTON=
[umu.umu_run:883] DEBUG: RUNTIMEPATH=/home/zilti/.local/share/umu/steamrt3
[umu.umu_run:883] DEBUG: UMU_STEAM_GAME_ID=
[umu.umu_run:883] DEBUG: UMU_INVOCATION_ID=67a00ccf6cb77bedd6cec8954427796e
[umu.umu_runtime:415] DEBUG: Acquiring file lock '/home/zilti/.local/share/umu/umu.lock'...
[umu.umu_runtime:417] DEBUG: Acquired file lock '/home/zilti/.local/share/umu/umu.lock'
[umu.umu_runtime:422] DEBUG: Released file lock '/home/zilti/.local/share/umu/umu.lock'
[umu.umu_runtime:337] INFO: steamrt3 is up to date
[umu.umu_run:907] DEBUG: (PosixPath('/home/zilti/.local/share/umu/steamrt3/umu'), '--verb', 'runinprefix', '--', PosixPath('/home/zilti/.local/share/umu/steamrt3/umu-shim'), PosixPath('/nix/store/w0z5p28f9xyw2516my2flh2bxnhisq0h-proton-ge-bin-GE-Proton10-25-steamcompattool/proton'), 'runinprefix', '/home/zilti/.cache/lutris/installer/the-settlers-4-gold-edition/gog/setup_the_settlers_4_gold_2.50.1516_v2_(30536).exe', '/SP-', '/NOCANCEL')
[umu.umu_run:663] DEBUG: prctl exited with status: 0
pressure-vessel-wrap[7167]: W: Unable to determine architecture of provider / ldconfig: Error reading "(null)" ELF header: invalid `Elf' handle
pressure-vessel-wrap[7167]: W: Using libGLX_mesa.so.0 from provider system for some but not all architectures! Will take /usr/share/drirc.d from provider.
pressure-vessel-wrap[7167]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pv-adverb[7200]: W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)
pv-adverb[7200]: W: Recovering by keeping our previous LD_LIBRARY_PATH
ProtonFixes[7226] WARN: Skipping fix execution. We are probably running an unit test.
fsync: warning: a previous shm file /wine-122492-fsync was not properly removed
fsync: up and running.
shm_unlink: No such file or directory
[umu.umu_run:667] DEBUG: Child 7167 exited with wait status: 1
Monitored process exited.
Initial process has exited (return code: 256)
All processes have quit
Exit with return code 256
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251124.a320ce8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/mj8s60rh7ramcjvq2ipaks1wxsmzkxh6-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465252
