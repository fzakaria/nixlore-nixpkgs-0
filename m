From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: fix runtime errors
Date: Sat, 20 Dec 2025 01:33:44 +0000
Message-ID: <472543.c3677189102@nixpkgs.nixlore.dev>
In-Reply-To: <472543@nixpkgs.nixlore.dev>
References: <472543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472543#issuecomment-3677189102
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472543`
Commit: `9cf81be72f8867911b190dd56fea038c5e459840`

---
### `x86_64-linux`

  :x: 72 packages failed to build:

- autotiling
- autotiling.dist
- flashfocus
- flashfocus.dist
- herbstluftwm
- herbstluftwm.doc
- herbstluftwm.man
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
- kitti3
- kitti3.dist
- lutris
- lutris-free
- lutris-unwrapped
- nwg-displays
- nwg-displays.dist
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- owocr
- owocr.dist
- polybarFull
- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.py3status
- python313Packages.py3status.dist
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- python313Packages.qtile-extras
- python313Packages.qtile-extras.dist
- python314Packages.i3ipc
- python314Packages.i3ipc.dist
- python314Packages.mss
- python314Packages.mss.dist
- python314Packages.nocturne
- python314Packages.nocturne.dist
- python314Packages.nodriver
- python314Packages.nodriver.dist
- python314Packages.powerline
- python314Packages.powerline.dist
- python314Packages.py3status
- python314Packages.py3status.dist
- python314Packages.pyscreenshot
- python314Packages.pyscreenshot.dist
- python314Packages.qtile-extras
- python314Packages.qtile-extras.dist
- raiseorlaunch
- raiseorlaunch.dist
- rimsort
- sitespeed-io
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- xf86-input-cmt
- xkb-switch-i3
- xorg.xf86videoopenchrome
- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 226 packages built:

- adapta-gtk-theme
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
- python313Packages.mss
- python313Packages.mss.dist
- python313Packages.nocturne
- python313Packages.nocturne.dist
- python313Packages.nodriver
- python313Packages.nodriver.dist
- python313Packages.pyscreenshot
- python313Packages.pyscreenshot.dist
- python313Packages.pytest-xvfb
- python313Packages.pytest-xvfb.dist
- python313Packages.pyvirtualdisplay
- python313Packages.pyvirtualdisplay.dist
- vncdo (python313Packages.vncdo)
- vncdo.dist (python313Packages.vncdo.dist)
- python314Packages.pytest-xvfb
- python314Packages.pytest-xvfb.dist
- python314Packages.pyvirtualdisplay
- python314Packages.pyvirtualdisplay.dist
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.vncdo
- python314Packages.vncdo.dist
- selinux-sandbox
- sx
- taffybar
- themechanger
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
- xfce.xfce4-settings.dev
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

i3
<pre>[135/143] Compiling C object i3.p/src_config_parser.c.o
[136/143] Compiling C object i3bar.p/i3bar_src_xcb.c.o
[137/143] Linking target i3bar
[138/143] Compiling C object i3.p/src_commands.c.o
[139/143] Compiling C object test.commands_parser.p/src_commands_parser.c.o
[140/143] Linking target test.commands_parser
[141/143] Linking target i3
[142/143] Compiling C object test.config_parser.p/src_config_parser.c.o
[143/143] Linking target test.config_parser
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Can&#x27;t load &#x27;/nix/store/66jy5k0shlfl0cxgjxb3z4xlkq0s0bj1-perl5.42.0-X11-XCB-0.24/lib/perl5/site_perl/5.42.0/x86_64-linux-thread-multi/auto/X11/XCB/XCB.so&#x27; for module X11::XCB: /nix/store/66jy5k0shlfl0cxgjxb3z4xlkq0s0bj1-perl5.42.0-X11-XCB-0.24/lib/perl5/site_perl/5.42.0/x86_64-linux-thread-multi/auto/X11/XCB/XCB.so: undefined symbol: xcb_composite_unredirect_window at /nix/store/d22ak2kndm1z2c7fmx3s4lim9w44wk7s-perl-5.42.0/lib/perl5/5.42.0/XSLoader.pm line 94.
� at /nix/store/66jy5k0shlfl0cxgjxb3z4xlkq0s0bj1-perl5.42.0-X11-XCB-0.24/lib/perl5/site_perl/5.42.0/x86_64-linux-thread-multi/X11/XCB.pm line 16.
Compilation failed in require at /build/source/testcases/lib/i3test/Util.pm line 8.
BEGIN failed--compilation aborted at /build/source/testcases/lib/i3test/Util.pm line 8.
Compilation failed in require at ./complete-run.pl line 22.
BEGIN failed--compilation aborted at ./complete-run.pl line 22.
***** Error: complete-run.pl returned 2
===== Test log =====
cat: latest/complete-run.log: No such file or directory</pre>

python314Packages.mss
<pre>        self._handles.original_error_handler = self.xlib.XSetErrorHandler(_error_handler)

        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f&quot;Unable to open display: {display!r}.&quot;
&gt;           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b&#x27;:0&#x27;.

__class__  = &lt;class &#x27;mss.linux.MSS&#x27;&gt;
display    = b&#x27;:0&#x27;
kwargs     = {&#x27;display&#x27;: &#x27;:0&#x27;, &#x27;with_cursor&#x27;: True}
msg        = &quot;Unable to open display: b&#x27;:0&#x27;.&quot;
self       = &lt;mss.linux.MSS object at 0x7ffff4a02560&gt;

src/mss/linux.py:319: ScreenShotError
=========================== short test summary info ============================
FAILED src/tests/test_find_monitors.py::test_dimensions - mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.
FAILED src/tests/test_gnu_linux.py::test_missing_fast_function_for_monitor_details_retrieval - mss.exception.ScreenShotError: Unable to open display: b&#x27;:0&#x27;.
FAILED src/tests/test_gnu_linux.py::test_with_cursor - mss.exception.ScreenShotError: Unable to open display: b&#x27;:0&#x27;.
============ 3 failed, 56 passed, 11 skipped, 7 deselected in 5.50s ============</pre>

python314Packages.qtile-extras
<pre>ERROR test/widget/test_tooltip.py::test_tooltip_padding[1-x11-tooltip_manager4-expected4] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestManager.star...
ERROR test/widget/test_tooltip.py::test_tooltip_padding[1-x11-tooltip_manager4-expected4] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_tooltip.py::test_tooltip_cancel_timer[1-x11-tooltip_manager0] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestManager.star...
ERROR test/widget/test_tooltip.py::test_tooltip_cancel_timer[1-x11-tooltip_manager0] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_tvhwidget.py::test_tvh_widget_not_recording[1-x11-tvh_manager0] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestManager.star...
ERROR test/widget/test_tvhwidget.py::test_tvh_widget_not_recording[1-x11-tvh_manager0] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_tvhwidget.py::test_tvh_widget_recording[1-x11-tvh_manager0] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestManager.star...
ERROR test/widget/test_tvhwidget.py::test_tvh_widget_recording[1-x11-tvh_manager0] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_tvhwidget.py::test_tvh_widget_popup[1-x11-tvh_manager0] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestManager.star...
ERROR test/widget/test_tvhwidget.py::test_tvh_widget_popup[1-x11-tvh_manager0] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_unitstatus.py::test_unit_status_defaults[1-x11] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function TestManager.star...
ERROR test/widget/test_unitstatus.py::test_unit_status_defaults[1-x11] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_wordclock.py::test_wordclock_language[1-x11-dutch] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_wordclock.py::test_wordclock_language[1-x11-english] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_wordclock.py::test_wordclock_language[1-x11-finnish] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_wordclock.py::test_wordclock_language[1-x11-french] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_wordclock.py::test_wordclock_language[1-x11-portuguese] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_wordclock.py::test_wordclock_language[1-x11-spanish] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
ERROR test/widget/test_wordclock.py::test_wordclock_language[1-x11-swedish] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;terminate&#x27;
= 93 failed, 141 passed, 1 skipped, 80 deselected, 2 warnings, 327 errors, 25 rerun in 23.65s =</pre>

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
<pre> 1678 |         if (!shadowAdd(pScreen, rootPixmap, shadowUpdatePackedWeak(),
      |                                             ^~~~~~~~~~~~~~~~~~~~~~
      |                                             shadowUpdatePacked
via_driver.c:1678:45: error: passing argument 3 of &#x27;shadowAdd&#x27; makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
 1678 |         if (!shadowAdd(pScreen, rootPixmap, shadowUpdatePackedWeak(),
      |                                             ^~~~~~~~~~~~~~~~~~~~~~~~
      |                                             |
      |                                             int
In file included from via_driver.c:33:
xorg-server-21.1.20/include/xorg/shadow.h:78:28: note: expected &#x27;ShadowUpdateProc&#x27; {aka &#x27;void (*)(struct _Screen *, struct _shadowBuf *)&#x27;} but argument is of type &#x27;int&#x27;
make[4]: *** [Makefile:488: via_driver.lo] Error 1
make[4]: *** Waiting for unfinished jobs....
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

---

Failures seem unrelated.
