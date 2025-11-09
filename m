From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate: add man outputs to all packages that have man pages
Date: Sun, 09 Nov 2025 00:00:16 +0000
Message-ID: <459883.c3507187534@nixpkgs.nixlore.dev>
In-Reply-To: <459883@nixpkgs.nixlore.dev>
References: <459883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459883#issuecomment-3507187534
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459883`
Commit: [`b1bac12e0527d827d66fe2d748dff8a325cbf619`](https://github.com/NixOS/nixpkgs/commit/b1bac12e0527d827d66fe2d748dff8a325cbf619) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1bac12e0527d827d66fe2d748dff8a325cbf619..pull/459883/head))
Merge: [`2b5c06a70d019da05fd28c6f006ef8f4a46d7397`](https://github.com/NixOS/nixpkgs/commit/2b5c06a70d019da05fd28c6f006ef8f4a46d7397)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19200218089

---
### `x86_64-linux`

  :x: 69 packages failed to build:

- ayatana-indicator-display
- ayatana-indicator-session
- blueberry
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- hypnotix
- mate.libmatekbd
- mate.libmatekbd.man
- mate.libmatemixer
- mate.libmatemixer.man
- mate.marco
- mate.mate-applets
- mate.mate-applets.man
- mate.mate-control-center
- mate.mate-gsettings-overrides
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-media.man
- mate.mate-menus
- mate.mate-menus.man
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
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- mate.mate-settings-daemon.man
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-utils
- mate.mate-utils.man
- mate.mate-wayland-session
- mate.mozo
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

  :white_check_mark: 17 packages built:

- mate.atril
- mate.caja
- mate.caja-dropbox
- mate.caja-extensions
- mate.caja-with-extensions
- mate.caja-with-extensions.man
- mate.caja.man
- mate.engrampa
- mate.eom
- mate.mate-desktop
- mate.mate-desktop.dev
- mate.mate-desktop.man
- mate.mate-system-monitor
- mate.mate-terminal
- mate.mate-user-share
- mate.pluma
- mate.python-caja

---

Error logs: `x86_64-linux`

mate.libmatekbd
<pre>Installing /build/source/libmatekbd/show-layout.ui to /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/share/libmatekbd/ui
Installing /build/source/build/libmatekbd/org.mate.peripherals-keyboard-xkb.gschema.xml to /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/share/glib-2.0/schemas
Installing /build/source/build/meson-private/libmatekbd.pc to /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/pkgconfig
Installing /build/source/build/meson-private/libmatekbdui.pc to /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/pkgconfig
Installing symlink pointing to libmatekbd.so.6.0.2 to /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/libmatekbd.so.6
Installing symlink pointing to libmatekbd.so.6 to /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/libmatekbd.so
Installing symlink pointing to libmatekbdui.so.6.0.2 to /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/libmatekbdui.so.6
Installing symlink pointing to libmatekbdui.so.6 to /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/libmatekbdui.so
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Patching &#x27;/nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/pkgconfig/libmatekbd.pc&#x27; includedir to output /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0
Patching &#x27;/nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/pkgconfig/libmatekbdui.pc&#x27; includedir to output /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0
shrinking RPATHs of ELF executables and libraries in /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0
shrinking /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/libmatekbd.so.6.0.2
shrinking /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib/libmatekbdui.so.6.0.2
checking for references to /build/ in /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0...
patching script interpreter paths in /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0
stripping (with command strip and flags -S -p) in  /nix/store/33d3d0q69a4dy6qp81bbywibfp6j4wjv-libmatekbd-1.28.0/lib</pre>

mate.libmatemixer
<pre>make[2]: Leaving directory &#x27;/build/libmatemixer-1.28.0/examples&#x27;
make[1]: Leaving directory &#x27;/build/libmatemixer-1.28.0/examples&#x27;
make[1]: Entering directory &#x27;/build/libmatemixer-1.28.0&#x27;
make[2]: Entering directory &#x27;/build/libmatemixer-1.28.0&#x27;
make[2]: Nothing to be done for &#x27;install-exec-am&#x27;.
make[2]: Nothing to be done for &#x27;install-data-am&#x27;.
make[2]: Leaving directory &#x27;/build/libmatemixer-1.28.0&#x27;
make[1]: Leaving directory &#x27;/build/libmatemixer-1.28.0&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Removing /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0/share/gtk-doc
Patching &#x27;/nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0/lib/pkgconfig/libmatemixer.pc&#x27; includedir to output /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0
shrinking RPATHs of ELF executables and libraries in /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0
shrinking /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0/lib/libmatemixer.so.0.0.0
shrinking /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0/lib/libmatemixer/libmatemixer-null.so
shrinking /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0/lib/libmatemixer/libmatemixer-pulse.so
shrinking /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0/lib/libmatemixer/libmatemixer-alsa.so
checking for references to /build/ in /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0...
patching script interpreter paths in /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0
stripping (with command strip and flags -S -p) in  /nix/store/q5c2gb7q55y9ryw5154j38d12qazf07n-libmatemixer-1.28.0/lib</pre>

mate.mate-menus
<pre>make[2]: Entering directory &#x27;/build/mate-menus-1.28.0/util&#x27;
make[2]: Nothing to be done for &#x27;install-exec-am&#x27;.
 /nix/store/xs8scz9w9jp4hpqycx3n3bah5y07ymgj-coreutils-9.8/bin/mkdir -p &#x27;/nix/store/dzhwz7in81q5yh3ckplhvv8f81m39c3d-mate-menus-1.28.0/share/mate-menus/examples&#x27;
 /nix/store/xs8scz9w9jp4hpqycx3n3bah5y07ymgj-coreutils-9.8/bin/install -c -m 644 mate-menus-ls.py &#x27;/nix/store/dzhwz7in81q5yh3ckplhvv8f81m39c3d-mate-menus-1.28.0/share/mate-menus/examples&#x27;
make[2]: Leaving directory &#x27;/build/mate-menus-1.28.0/util&#x27;
make[1]: Leaving directory &#x27;/build/mate-menus-1.28.0/util&#x27;
make[1]: Entering directory &#x27;/build/mate-menus-1.28.0&#x27;
make[2]: Entering directory &#x27;/build/mate-menus-1.28.0&#x27;
make[2]: Nothing to be done for &#x27;install-exec-am&#x27;.
make[2]: Nothing to be done for &#x27;install-data-am&#x27;.
make[2]: Leaving directory &#x27;/build/mate-menus-1.28.0&#x27;
make[1]: Leaving directory &#x27;/build/mate-menus-1.28.0&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Patching &#x27;/nix/store/dzhwz7in81q5yh3ckplhvv8f81m39c3d-mate-menus-1.28.0/lib/pkgconfig/libmate-menu.pc&#x27; includedir to output /nix/store/dzhwz7in81q5yh3ckplhvv8f81m39c3d-mate-menus-1.28.0
shrinking RPATHs of ELF executables and libraries in /nix/store/dzhwz7in81q5yh3ckplhvv8f81m39c3d-mate-menus-1.28.0
shrinking /nix/store/dzhwz7in81q5yh3ckplhvv8f81m39c3d-mate-menus-1.28.0/lib/libmate-menu.so.2.4.9
checking for references to /build/ in /nix/store/dzhwz7in81q5yh3ckplhvv8f81m39c3d-mate-menus-1.28.0...
patching script interpreter paths in /nix/store/dzhwz7in81q5yh3ckplhvv8f81m39c3d-mate-menus-1.28.0
stripping (with command strip and flags -S -p) in  /nix/store/dzhwz7in81q5yh3ckplhvv8f81m39c3d-mate-menus-1.28.0/lib</pre>

---
### `aarch64-linux`

  :x: 69 packages failed to build:

- ayatana-indicator-display
- ayatana-indicator-session
- blueberry
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- hypnotix
- mate.libmatekbd
- mate.libmatekbd.man
- mate.libmatemixer
- mate.libmatemixer.man
- mate.marco
- mate.mate-applets
- mate.mate-applets.man
- mate.mate-control-center
- mate.mate-gsettings-overrides
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-media.man
- mate.mate-menus
- mate.mate-menus.man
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
- mate.mate-settings-daemon-wrapped
- mate.mate-settings-daemon-wrapped.man
- mate.mate-settings-daemon.man
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-utils
- mate.mate-utils.man
- mate.mate-wayland-session
- mate.mozo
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

  :white_check_mark: 16 packages built:

- mate.atril
- mate.caja
- mate.caja-extensions
- mate.caja-with-extensions
- mate.caja-with-extensions.man
- mate.caja.man
- mate.engrampa
- mate.eom
- mate.mate-desktop
- mate.mate-desktop.dev
- mate.mate-desktop.man
- mate.mate-system-monitor
- mate.mate-terminal
- mate.mate-user-share
- mate.pluma
- mate.python-caja

---

Error logs: `aarch64-linux`

mate.libmatekbd
<pre>Installing /build/source/libmatekbd/show-layout.ui to /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/share/libmatekbd/ui
Installing /build/source/build/libmatekbd/org.mate.peripherals-keyboard-xkb.gschema.xml to /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/share/glib-2.0/schemas
Installing /build/source/build/meson-private/libmatekbd.pc to /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/pkgconfig
Installing /build/source/build/meson-private/libmatekbdui.pc to /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/pkgconfig
Installing symlink pointing to libmatekbd.so.6.0.2 to /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/libmatekbd.so.6
Installing symlink pointing to libmatekbd.so.6 to /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/libmatekbd.so
Installing symlink pointing to libmatekbdui.so.6.0.2 to /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/libmatekbdui.so.6
Installing symlink pointing to libmatekbdui.so.6 to /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/libmatekbdui.so
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Patching &#x27;/nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/pkgconfig/libmatekbd.pc&#x27; includedir to output /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0
Patching &#x27;/nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/pkgconfig/libmatekbdui.pc&#x27; includedir to output /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0
shrinking RPATHs of ELF executables and libraries in /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0
shrinking /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/libmatekbd.so.6.0.2
shrinking /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib/libmatekbdui.so.6.0.2
checking for references to /build/ in /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0...
patching script interpreter paths in /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0
stripping (with command strip and flags -S -p) in  /nix/store/8q3ckjx9z1wghdwwpwgl4xgq1748fyyd-libmatekbd-1.28.0/lib</pre>

mate.libmatemixer
<pre>make[2]: Leaving directory &#x27;/build/libmatemixer-1.28.0/examples&#x27;
make[1]: Leaving directory &#x27;/build/libmatemixer-1.28.0/examples&#x27;
make[1]: Entering directory &#x27;/build/libmatemixer-1.28.0&#x27;
make[2]: Entering directory &#x27;/build/libmatemixer-1.28.0&#x27;
make[2]: Nothing to be done for &#x27;install-exec-am&#x27;.
make[2]: Nothing to be done for &#x27;install-data-am&#x27;.
make[2]: Leaving directory &#x27;/build/libmatemixer-1.28.0&#x27;
make[1]: Leaving directory &#x27;/build/libmatemixer-1.28.0&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Removing /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0/share/gtk-doc
Patching &#x27;/nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0/lib/pkgconfig/libmatemixer.pc&#x27; includedir to output /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0
shrinking RPATHs of ELF executables and libraries in /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0
shrinking /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0/lib/libmatemixer.so.0.0.0
shrinking /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0/lib/libmatemixer/libmatemixer-null.so
shrinking /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0/lib/libmatemixer/libmatemixer-pulse.so
shrinking /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0/lib/libmatemixer/libmatemixer-alsa.so
checking for references to /build/ in /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0...
patching script interpreter paths in /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0
stripping (with command strip and flags -S -p) in  /nix/store/xvdjlr5ibgmmr6l3vsq9acjxn58mfh24-libmatemixer-1.28.0/lib</pre>

mate.mate-menus
<pre>make[2]: Entering directory &#x27;/build/mate-menus-1.28.0/util&#x27;
make[2]: Nothing to be done for &#x27;install-exec-am&#x27;.
 /nix/store/kmssz33v44ms58zc9v2gv2x019rh4s6h-coreutils-9.8/bin/mkdir -p &#x27;/nix/store/0j9dadg06kgg6ycb5sfvjbhvfb3917wc-mate-menus-1.28.0/share/mate-menus/examples&#x27;
 /nix/store/kmssz33v44ms58zc9v2gv2x019rh4s6h-coreutils-9.8/bin/install -c -m 644 mate-menus-ls.py &#x27;/nix/store/0j9dadg06kgg6ycb5sfvjbhvfb3917wc-mate-menus-1.28.0/share/mate-menus/examples&#x27;
make[2]: Leaving directory &#x27;/build/mate-menus-1.28.0/util&#x27;
make[1]: Leaving directory &#x27;/build/mate-menus-1.28.0/util&#x27;
make[1]: Entering directory &#x27;/build/mate-menus-1.28.0&#x27;
make[2]: Entering directory &#x27;/build/mate-menus-1.28.0&#x27;
make[2]: Nothing to be done for &#x27;install-exec-am&#x27;.
make[2]: Nothing to be done for &#x27;install-data-am&#x27;.
make[2]: Leaving directory &#x27;/build/mate-menus-1.28.0&#x27;
make[1]: Leaving directory &#x27;/build/mate-menus-1.28.0&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Patching &#x27;/nix/store/0j9dadg06kgg6ycb5sfvjbhvfb3917wc-mate-menus-1.28.0/lib/pkgconfig/libmate-menu.pc&#x27; includedir to output /nix/store/0j9dadg06kgg6ycb5sfvjbhvfb3917wc-mate-menus-1.28.0
shrinking RPATHs of ELF executables and libraries in /nix/store/0j9dadg06kgg6ycb5sfvjbhvfb3917wc-mate-menus-1.28.0
shrinking /nix/store/0j9dadg06kgg6ycb5sfvjbhvfb3917wc-mate-menus-1.28.0/lib/libmate-menu.so.2.4.9
checking for references to /build/ in /nix/store/0j9dadg06kgg6ycb5sfvjbhvfb3917wc-mate-menus-1.28.0...
patching script interpreter paths in /nix/store/0j9dadg06kgg6ycb5sfvjbhvfb3917wc-mate-menus-1.28.0
stripping (with command strip and flags -S -p) in  /nix/store/0j9dadg06kgg6ycb5sfvjbhvfb3917wc-mate-menus-1.28.0/lib</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mate.libmatekbd
- mate.libmatekbd.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- mate.libmatekbd
- mate.libmatekbd.man
