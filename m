From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg-server: switch to meson, significantly uncurse
Date: Thu, 25 Dec 2025 16:09:27 +0000
Message-ID: <472679.c3691570759@nixpkgs.nixlore.dev>
In-Reply-To: <472679@nixpkgs.nixlore.dev>
References: <472679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472679#issuecomment-3691570759
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472679`
Commit: `3a55c90989cde4c7d279a1c3c91022437853dfb4`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- flashfocus
- flashfocus.dist
- herbstluftwm
- herbstluftwm.doc
- herbstluftwm.man
- nemu
- polybarFull
- python314Packages.nocturne
- python314Packages.nocturne.dist
- python314Packages.nodriver
- python314Packages.nodriver.dist
- sitespeed-io
- xf86-input-cmt
- xorg.xf86videoopenchrome
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 285 packages built:

- adapta-gtk-theme
- autotiling
- autotiling.dist
- bamf
- bamf.dev
- bamf.devdoc
- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- crowbar
- crowbar.dist
- eyewitness
- frame
- gdm
- gdm.debug
- gdm.dev
- geis
- gnome-applets
- gnome-browser-connector
- gnome-control-center
- gnome-control-center.debug
- gnome-flashback
- gnome-initial-setup
- gnome-panel
- gnome-panel-with-modules
- gnome-panel.dev
- gnome-panel.man
- gnome-session
- gnome-session.debug
- gnome-session.sessions
- gnome-shell
- gnome-shell.debug
- gnome-shell.devdoc
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- grail
- haskellPackages.taffybar
- haskellPackages.taffybar.data
- i3
- i3-balance-workspace
- i3-balance-workspace.dist
- i3-layout-manager
- i3-resurrect
- i3-resurrect.dist
- i3-swallow
- i3-swallow.dist
- i3-wk-switch
- i3.debug
- i3a
- i3a.dist
- i3altlayout
- i3altlayout.dist
- jibri
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.wacomtablet
- kdePackages.wacomtablet.debug
- kdePackages.wacomtablet.dev
- kdePackages.wacomtablet.devtools
- kitti3
- kitti3.dist
- ledfx
- ledfx.dist
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12.virtualboxGuestAdditions)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_17.virtualboxGuestAdditions
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- lutris
- lutris-free
- lutris-unwrapped
- lxqt.lxqt-config
- magpie
- magpie.debug
- magpie.dev
- magpie.devdoc
- marble-shell-theme
- matrix-gtk-theme
- mojave-gtk-theme
- muffin
- muffin.dev
- muffin.man
- mutter
- mutter.debug
- mutter.dev
- mutter.devdoc
- mutter.man
- mutter46 (pantheon.mutter)
- mutter46.debug (pantheon.mutter.debug)
- mutter46.dev (pantheon.mutter.dev)
- mutter46.devdoc (pantheon.mutter.devdoc)
- mutter46.man (pantheon.mutter.man)
- normcap
- normcap.dist
- nwg-displays
- nwg-displays.dist
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- owocr
- owocr.dist
- pa_applet
- pantheon-tweaks
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-monitor
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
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
- perlPackages.OpenGL (perl5Packages.OpenGL)
- perlPackages.OpenGL.devdoc (perl5Packages.OpenGL.devdoc)
- perlPackages.PDL (perl5Packages.PDL)
- perlPackages.PDL.devdoc (perl5Packages.PDL.devdoc)
- phoc
- phosh
- phosh-mobile-settings
- plank
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.mss
- python313Packages.mss.dist
- python313Packages.nocturne
- python313Packages.nocturne.dist
- python313Packages.nodriver
- python313Packages.nodriver.dist
- python313Packages.py3status
- python313Packages.py3status.dist
- python313Packages.pyscreenshot
- python313Packages.pyscreenshot.dist
- python313Packages.pytest-xvfb
- python313Packages.pytest-xvfb.dist
- python313Packages.pyvirtualdisplay
- python313Packages.pyvirtualdisplay.dist
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- vncdo (python313Packages.vncdo)
- vncdo.dist (python313Packages.vncdo.dist)
- python314Packages.i3ipc
- python314Packages.i3ipc.dist
- python314Packages.mss
- python314Packages.mss.dist
- python314Packages.powerline
- python314Packages.powerline.dist
- python314Packages.py3status
- python314Packages.py3status.dist
- python314Packages.pyscreenshot
- python314Packages.pyscreenshot.dist
- python314Packages.pytest-xvfb
- python314Packages.pytest-xvfb.dist
- python314Packages.pyvirtualdisplay
- python314Packages.pyvirtualdisplay.dist
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- python314Packages.vncdo
- python314Packages.vncdo.dist
- raiseorlaunch
- raiseorlaunch.dist
- rimsort
- selinux-sandbox
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- sx
- taffybar
- themechanger
- tigervnc
- tokyonight-gtk-theme
- vdrPlugins.softhddevice
- vimix-gtk-themes
- wingpanel-indicator-ayatana
- wingpanel-indicator-namarupa
- x11docker
- x2goserver
- xdummy
- xf86-input-wacom
- xf86_video_nested
- xfce.xfce4-settings
- xkb-switch-i3
- xorg-server (xorg.xorgserver)
- xorg-server.dev (xorg.xorgserver.dev)
- xorg.xf86inputevdev
- xorg.xf86inputevdev.dev
- xorg.xf86inputjoystick
- xorg.xf86inputlibinput
- xorg.xf86inputlibinput.dev
- xorg.xf86inputmouse
- xorg.xf86inputsynaptics
- xorg.xf86inputsynaptics.dev
- xorg.xf86inputvmmouse
- xorg.xf86inputvoid
- xorg.xf86videoamdgpu
- xorg.xf86videoapm
- xorg.xf86videoark
- xorg.xf86videoast
- xorg.xf86videoati
- xorg.xf86videochips
- xorg.xf86videocirrus
- xorg.xf86videodummy
- xorg.xf86videofbdev
- xorg.xf86videogeode
- xorg.xf86videoi128
- xorg.xf86videoi740
- xorg.xf86videointel
- xorg.xf86videomga
- xorg.xf86videoneomagic
- xorg.xf86videonouveau
- xorg.xf86videonv
- xorg.xf86videoomap
- xorg.xf86videoqxl
- xorg.xf86videor128
- xorg.xf86videos3virge
- xorg.xf86videosavage
- xorg.xf86videosiliconmotion
- xorg.xf86videosis
- xorg.xf86videosisusb
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xf86videotdfx
- xorg.xf86videotrident
- xorg.xf86videov4l
- xorg.xf86videovboxvideo
- xorg.xf86videovesa
- xorg.xf86videovmware
- xorg.xf86videovoodoo
- xorg.xinit
- xpra
- xpra.dist
- xrdp
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `x86_64-linux`

herbstluftwm
<pre>[ 93%] Building CXX object src/CMakeFiles/herbstluftwm.dir/x11-types.cpp.o
[ 94%] Building CXX object src/CMakeFiles/herbstluftwm.dir/x11-utils.cpp.o
[ 95%] Building CXX object src/CMakeFiles/herbstluftwm.dir/xconnection.cpp.o
[ 97%] Building CXX object src/CMakeFiles/herbstluftwm.dir/xkeygrabber.cpp.o
[ 98%] Building CXX object src/CMakeFiles/herbstluftwm.dir/xmainloop.cpp.o
/build/herbstluftwm-0.9.5/src/xconnection.cpp: In function &#x27;std::string iso_8859_1_to_utf8(const char*)&#x27;:
/build/herbstluftwm-0.9.5/src/xconnection.cpp:295:9: error: &#x27;uint8_t&#x27; was not declared in this scope
  295 |         uint8_t ch = source[i];
      |         ^~~~~~~
/build/herbstluftwm-0.9.5/src/xconnection.cpp:15:1: note: &#x27;uint8_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
   14 | #include &quot;globals.h&quot;
  +++ |+#include &lt;cstdint&gt;
   15 |
/build/herbstluftwm-0.9.5/src/xconnection.cpp:296:13: error: &#x27;ch&#x27; was not declared in this scope
  296 |         if (ch &lt; 0x80) {
      |             ^~
make[2]: *** [src/CMakeFiles/herbstluftwm.dir/build.make:891: src/CMakeFiles/herbstluftwm.dir/xconnection.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:225: src/CMakeFiles/herbstluftwm.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

polybarFull
<pre>   28 |   vector&lt;uint8_t&gt; encode(const type_t type, const string&amp; payload) {
      |                 ^
/build/source/src/ipc/encoder.cpp:28:17: error: template argument 2 is invalid
/build/source/src/ipc/encoder.cpp:28:32: error: &#x27;type_t&#x27; does not name a type; did you mean &#x27;time_t&#x27;?
   28 |   vector&lt;uint8_t&gt; encode(const type_t type, const string&amp; payload) {
      |                                ^~~~~~
      |                                time_t
make[2]: *** [bin/CMakeFiles/poly.dir/build.make:401: bin/CMakeFiles/poly.dir/ipc/encoder.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/src/ipc/util.cpp:9:
/build/source/include/utils/string.hpp:48:3: error: &#x27;uint32_t&#x27; does not name a type
   48 |   uint32_t codepoint{0};
      |   ^~~~~~~~
/build/source/include/utils/string.hpp:4:1: note: &#x27;uint32_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
    3 | #include &lt;sstream&gt;
  +++ |+#include &lt;cstdint&gt;
    4 |
make[2]: *** [bin/CMakeFiles/poly.dir/build.make:415: bin/CMakeFiles/poly.dir/ipc/util.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:663: bin/CMakeFiles/poly.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python314Packages.nodriver
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/1kkndgrdc3s2q0h9k736nsmjrz8qrlb1-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/__init__.py&quot;, line 9, in &lt;module&gt;
    from nodriver import cdp
  File &quot;/nix/store/1kkndgrdc3s2q0h9k736nsmjrz8qrlb1-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/__init__.py&quot;, line 6, in &lt;module&gt;
    from . import (accessibility, animation, audits, autofill, background_service, bluetooth_emulation, browser, css, cache_storage, cast, console, dom, dom_debugger, dom_snapshot, dom_storage, debugger, device_access, device_orientation, emulation, event_breakpoints, extensions, fed_cm, fetch, file_system, headless_experimental, heap_profiler, io, indexed_db, input_, inspector, layer_tree, log, media, memory, network, overlay, pwa, page, performance, performance_timeline, preload, profiler, runtime, schema, security, service_worker, storage, system_info, target, tethering, tracing, web_audio, web_authn)
  File &quot;/nix/store/1kkndgrdc3s2q0h9k736nsmjrz8qrlb1-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/accessibility.py&quot;, line 14, in &lt;module&gt;
    from . import dom
  File &quot;/nix/store/1kkndgrdc3s2q0h9k736nsmjrz8qrlb1-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/dom.py&quot;, line 14, in &lt;module&gt;
    from . import page
  File &quot;/nix/store/1kkndgrdc3s2q0h9k736nsmjrz8qrlb1-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/page.py&quot;, line 16, in &lt;module&gt;
    from . import emulation
  File &quot;/nix/store/1kkndgrdc3s2q0h9k736nsmjrz8qrlb1-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/emulation.py&quot;, line 15, in &lt;module&gt;
    from . import network
  File &quot;/nix/store/1kkndgrdc3s2q0h9k736nsmjrz8qrlb1-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/network.py&quot;, line 1365
    #: JSON (�Inf).
             ^
SyntaxError: Non-UTF-8 code starting with &#x27;\xb1&#x27; on line 1365, but no encoding declared; see https://peps.python.org/pep-0263/ for details</pre>

sitespeed-io
<pre>Executing npmConfigHook
Configuring npm
Validating consistency between /build/source/npm-shrinkwrap.json and /nix/store/xqcfchzwdc1fc5ih0wj74hykxrnncsxp-sitespeed-io-38.4.1-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/xqcfchzwdc1fc5ih0wj74hykxrnncsxp-sitespeed-io-38.4.1-npm-deps
Installing dependencies
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/combined-stream failed: cache mode is &#x27;only-if-cached&#x27; but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/xqcfchzwdc1fc5ih0wj74hykxrnncsxp-sitespeed-io-38.4.1-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

xf86-input-cmt
<pre>properties.c:270:18: warning: unused variable &#x27;info&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  270 |     InputInfoPtr info = dev-&gt;public.devicePrivate;
      |                  ^~~~
properties.c: In function &#x27;PropSet_Real&#x27;:
properties.c:287:18: warning: unused variable &#x27;info&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  287 |     InputInfoPtr info = dev-&gt;public.devicePrivate;
      |                  ^~~~
properties.c: In function &#x27;Prop_Free&#x27;:
properties.c:434:18: warning: unused variable &#x27;info&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  434 |     InputInfoPtr info = dev-&gt;public.devicePrivate;
      |                  ^~~~
properties.c: In function &#x27;PropCreate&#x27;:
properties.c:493:18: warning: unused variable &#x27;info&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  493 |     InputInfoPtr info = dev-&gt;public.devicePrivate;
      |                  ^~~~
make[2]: *** [Makefile:462: properties.lo] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:470: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:378: all] Error 2</pre>

xorg.xf86videoopenchrome
<pre>      |         ^~~~~~~~~~~~~~~~~~~
In file included from via_driver.h:54:
/nix/store/4swfjbc6gsn2qgfwfr34h367x2pw7z8x-xorg-server-21.1.20-dev/include/xorg/xf86Crtc.h:1075:37: note: declared here
 1075 | static _X_INLINE _X_DEPRECATED void xf86_reload_cursors(ScreenPtr screen) {}
      |                                     ^~~~~~~~~~~~~~~~~~~
via_display.c: In function &#x27;iga2_crtc_commit&#x27;:
via_display.c:4254:9: warning: &#x27;xf86_reload_cursors&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
 4254 |         xf86_reload_cursors(crtc-&gt;scrn-&gt;pScreen);
      |         ^~~~~~~~~~~~~~~~~~~
/nix/store/4swfjbc6gsn2qgfwfr34h367x2pw7z8x-xorg-server-21.1.20-dev/include/xorg/xf86Crtc.h:1075:37: note: declared here
 1075 | static _X_INLINE _X_DEPRECATED void xf86_reload_cursors(ScreenPtr screen) {}
      |                                     ^~~~~~~~~~~~~~~~~~~
make[4]: Leaving directory &#x27;/build/xf86-video-openchrome-0.6.0/src&#x27;
make[3]: *** [Makefile:503: all-recursive] Error 1
make[3]: Leaving directory &#x27;/build/xf86-video-openchrome-0.6.0/src&#x27;
make[2]: *** [Makefile:368: all] Error 2
make[2]: Leaving directory &#x27;/build/xf86-video-openchrome-0.6.0/src&#x27;
make[1]: *** [Makefile:347: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/xf86-video-openchrome-0.6.0&#x27;
make: *** [Makefile:278: all] Error 2</pre>

xpraWithNvenc
<pre>
/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
