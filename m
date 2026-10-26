From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: update ffmpeg in accordance with upstream
Date: Mon, 26 Oct 2026 18:11:44 +0000
Message-ID: <579228.c6423782016@nixpkgs.nixlore.dev>
In-Reply-To: <579228@nixpkgs.nixlore.dev>
References: <579228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579228#issuecomment-6423782016
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579228`
Commit: `44e6444698d3e7105eab6a875b3a4ca00f55cee5`

---
### `x86_64-linux`

  ❌ 8 packages failed to build:

- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-noise
- kphotoalbum
- castero

  ✅ 76 packages built:

- ctune
- obs-studio-plugins.obs-3d-effect
- libvlc
- obs-studio
- kdePackages.elisa
- eaglemode
- obs-studio-plugins.input-overlay
- ideamaker
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.distroav
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-pipewire-audio-capture
- libvlcpp
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-scale-to-sound
- kdePackages.kasts
- arcan
- cat9-wrapped
- mfaomp
- obs-studio-plugins.obs-rgb-levels
- durden-wrapped
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-source-record
- gopro-tool
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-recursion-effect
- arcan-wrapped
- obs-studio-plugins.wlrobs
- gemrb
- obs-studio-plugins.obs-scene-as-transition
- vlc
- kdePackages.phonon-vlc
- vlc-bittorrent
- pipeworld-wrapped
- xarcan
- obs-studio-plugins.obs-tuna
- prio-wrapped
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.waveform
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.pixel-art
- obs-studio-plugins.obs-wayland-hotkeys
- arcan-all-wrapped
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-teleport
- python314Packages.python-vlc
- python313Packages.python-vlc
- pympress
- obs-studio-plugins.obs-vertical-canvas
- megaglest
- obs-studio-plugins.obs-vkcapture
- reaper
- cantata
- obs-studio-plugins.obs-backgroundremoval

---
### `aarch64-linux`

  ❌ 7 packages failed to build:

- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-retro-effects
- kphotoalbum

  ✅ 74 packages built:

- libvlc
- libvlcpp
- gemrb
- kdePackages.phonon-vlc
- gopro-tool
- mfaomp
- ctune
- eaglemode
- obs-studio
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.pixel-art
- obs-studio-plugins.obs-gstreamer
- vlc
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.wlrobs
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.distroav
- obs-studio-plugins.obs-backgroundremoval
- reaper
- arcan
- arcan-wrapped
- durden-wrapped
- xarcan
- vlc-bittorrent
- prio-wrapped
- pipeworld-wrapped
- python314Packages.python-vlc
- arcan-all-wrapped
- pympress
- cat9-wrapped
- python313Packages.python-vlc
- megaglest
- castero
- kdePackages.kasts
- cantata
- kdePackages.elisa

---

Error logs: `x86_64-linux`

obs-studio-plugins.obs-advanced-masks
<pre>build flags: -j32 SHELL=/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash
[ 11%] Building C object CMakeFiles/obs-advanced-masks.dir/src/advanced-masks-filter.c.o
[ 22%] Building C object CMakeFiles/obs-advanced-masks.dir/src/color-adjustments.c.o
[ 33%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-utils.c.o
[ 44%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-gradient.c.o
[ 66%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-bsm.c.o
[ 66%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-shape.c.o
[ 77%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-advanced-masks-plugin.c.o
[ 88%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-source.c.o
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:111:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  111 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-unused-command-line-argument&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-advanced-masks.dir/build.make:177: CMakeFiles/obs-advanced-masks.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-advanced-masks.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-dvd-screensaver
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash
[ 25%] Building C object CMakeFiles/plugin-support.dir/plugin-support.c.o
[ 50%] Linking C static library libplugin-support.a
[ 50%] Built target plugin-support
[ 75%] Building C object CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o
/build/source/src/plugin-main.c: In function &#x27;dvd_source_properties&#x27;:
/build/source/src/plugin-main.c:417:25: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  417 |                         obs_properties_add_button(props, S_RESET, T_RESET,
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/pdingv1w6rs0hbgj877s6l6y3gijas8m-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/pdingv1w6rs0hbgj877s6l6y3gijas8m-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/src/plugin-main.c:21:
/nix/store/pdingv1w6rs0hbgj877s6l6y3gijas8m-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-dvd-screensaver.dir/build.make:79: CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/obs-dvd-screensaver.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-retro-effects
<pre>[ 59%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/matrix-rain.c.o
[ 63%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/ntsc.c.o
[ 68%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/crt.c.o
[ 72%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/interlace.c.o
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:105:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  105 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
[ 77%] Building C object CMakeFiles/obs-retro-effects.dir/src/blur/gaussian-kernel.c.o
[ 81%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/posterize.c.o
[ 86%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/vhs.c.o
[ 90%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/dither.c.o
[ 95%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/scan-lines.c.o
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-unused-command-line-argument&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-retro-effects.dir/build.make:107: CMakeFiles/obs-retro-effects.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-retro-effects.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-stroke-glow-shadow
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash
[ 10%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/anti-alias.c.o
[ 20%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-glow-filter.c.o
[ 30%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-filter.c.o
[ 40%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-utils.c.o
[ 50%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/glow.c.o
[ 60%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-plugin.c.o
[ 70%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/stroke.c.o
[ 80%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/blur/dual-kawase.c.o
[ 90%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/blur/alpha-blur.c.o
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:117:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  117 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-stroke-glow-shadow.dir/build.make:149: CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-stroke-glow-shadow.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-source-switcher
<pre>                 from /build/source/source-switcher.c:1:
/nix/store/pdingv1w6rs0hbgj877s6l6y3gijas8m-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:939:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  939 |         obs_properties_add_button(transition_group, S_SHOW_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/pdingv1w6rs0hbgj877s6l6y3gijas8m-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:946:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  946 |         obs_properties_add_button(transition_group, S_HIDE_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/pdingv1w6rs0hbgj877s6l6y3gijas8m-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/source-switcher.dir/build.make:79: CMakeFiles/source-switcher.dir/source-switcher.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/source-switcher.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-noise
<pre> 1580 |                 char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                             ^~~~~~~
/build/source/src/obs-noise-source.c:1598:45: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
 1598 |                                 char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                             ^~~~~~~
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:111:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  111 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-unused-command-line-argument&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-noise.dir/build.make:107: CMakeFiles/obs-noise.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-unused-command-line-argument&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-noise.dir/build.make:79: CMakeFiles/obs-noise.dir/src/obs-noise-source.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-noise.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kphotoalbum
<pre>/nix/store/hj5rdf8cwxf9dqsnf1vx1j9x20v91dqa-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:17: error: ‘AspectRatio’ has not been declared
   58 |         Q_ENUMS(AspectRatio ScaleMode)
      |                 ^~~~~~~~~~~
/nix/store/hj5rdf8cwxf9dqsnf1vx1j9x20v91dqa-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:38: error: expected ‘;’ at end of member declaration
   58 |         Q_ENUMS(AspectRatio ScaleMode)
      |                                      ^
      |                                       ;
/build/kphotoalbum-6.1.0/Utilities/ToolTip.cpp: In member function ‘virtual void Utilities::ToolTip::pixmapLoaded(ImageManager::ImageRequest*, const QImage&amp;)’:
/build/kphotoalbum-6.1.0/Utilities/ToolTip.cpp:63:36: warning: ignoring return value of ‘bool QTemporaryFile::open()’, declared with attribute ‘nodiscard’ [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   63 |     m_tmpFileForThumbnailView-&gt;open();
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/h7wxgv3wpq6vm4367px3jdg7k4dhf1hz-qtbase-6.12.0/include/QtCore/QTemporaryFile:1,
                 from /build/kphotoalbum-6.1.0/Utilities/ToolTip.cpp:16:
/nix/store/h7wxgv3wpq6vm4367px3jdg7k4dhf1hz-qtbase-6.12.0/include/QtCore/qtemporaryfile.h:52:32: note: declared here
   52 |     QFILE_MAYBE_NODISCARD bool open() { return open(QIODevice::ReadWrite); }
      |                                ^~~~
make[2]: *** [CMakeFiles/kphotoalbum.dir/build.make:3339: CMakeFiles/kphotoalbum.dir/Viewer/PhononDisplay.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:612: CMakeFiles/kphotoalbum.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

castero
<pre>  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x31b439 [0x7ffff7b72439]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _Py_HandlePending+0x1e2 [0x7ffff7b80702]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0xbd3d [0x7ffff7b259fd]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x2d4a54 [0x7ffff7b2ba54]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x110b62 [0x7ffff7967b62]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x1fb3db [0x7ffff7a523db]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x1de2d7 [0x7ffff7a352d7]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x1123cd [0x7ffff79693cd]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x5a2a [0x7ffff7b1f6ea]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x13c745 [0x7ffff7993745]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x2bce4d [0x7ffff7b13e4d]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x5f43 [0x7ffff7b1fc03]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x2d4a54 [0x7ffff7b2ba54]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x110b62 [0x7ffff7967b62]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at +0x1fb7c1 [0x7ffff7a527c1]
  Binary file &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xca [0x7ffff79676ba]
  &lt;truncated rest of calls&gt;

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 16)
/nix/store/j5wkxxf93gxc00mc9zl832sb6w0digjz-pytest-check-hook/nix-support/setup-hook: line 23:   350 Aborted                    (core dumped) /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---

Error logs: `aarch64-linux`

obs-studio-plugins.obs-advanced-masks
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: -j2 SHELL=/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash
[ 22%] Building C object CMakeFiles/obs-advanced-masks.dir/src/color-adjustments.c.o
[ 22%] Building C object CMakeFiles/obs-advanced-masks.dir/src/advanced-masks-filter.c.o
[ 33%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-advanced-masks-plugin.c.o
[ 44%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-bsm.c.o
[ 55%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-gradient.c.o
[ 66%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-shape.c.o
[ 77%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-source.c.o
[ 88%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-utils.c.o
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:111:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  111 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-unused-command-line-argument&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-advanced-masks.dir/build.make:177: CMakeFiles/obs-advanced-masks.dir/src/obs-utils.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-advanced-masks.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-dvd-screensaver
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: -j2 SHELL=/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash
[ 25%] Building C object CMakeFiles/plugin-support.dir/plugin-support.c.o
[ 50%] Linking C static library libplugin-support.a
[ 50%] Built target plugin-support
[ 75%] Building C object CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o
/build/source/src/plugin-main.c: In function &#x27;dvd_source_properties&#x27;:
/build/source/src/plugin-main.c:417:25: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  417 |                         obs_properties_add_button(props, S_RESET, T_RESET,
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/95cdrrprv43i2vgssl6sijibs34c0kf2-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/95cdrrprv43i2vgssl6sijibs34c0kf2-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/src/plugin-main.c:21:
/nix/store/95cdrrprv43i2vgssl6sijibs34c0kf2-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-dvd-screensaver.dir/build.make:79: CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/obs-dvd-screensaver.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-noise
<pre>      |                             ^~~~~~~
/build/source/src/obs-noise-source.c:1598:45: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
 1598 |                                 char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                             ^~~~~~~
[ 60%] Building C object CMakeFiles/obs-noise.dir/src/obs-utils.c.o
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:111:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  111 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-unused-command-line-argument&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-noise.dir/build.make:107: CMakeFiles/obs-noise.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-unused-command-line-argument&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-noise.dir/build.make:79: CMakeFiles/obs-noise.dir/src/obs-noise-source.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-noise.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-stroke-glow-shadow
<pre>cmake: enabled parallel installing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: -j2 SHELL=/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash
[ 20%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/anti-alias.c.o
[ 20%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/glow.c.o
[ 30%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-glow-filter.c.o
[ 40%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-filter.c.o
[ 50%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-plugin.c.o
[ 60%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-utils.c.o
[ 70%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/stroke.c.o
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:117:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  117 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-stroke-glow-shadow.dir/build.make:149: CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-stroke-glow-shadow.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-source-switcher
<pre>                 from /build/source/source-switcher.c:1:
/nix/store/95cdrrprv43i2vgssl6sijibs34c0kf2-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:939:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  939 |         obs_properties_add_button(transition_group, S_SHOW_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/95cdrrprv43i2vgssl6sijibs34c0kf2-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:946:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  946 |         obs_properties_add_button(transition_group, S_HIDE_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/95cdrrprv43i2vgssl6sijibs34c0kf2-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/source-switcher.dir/build.make:79: CMakeFiles/source-switcher.dir/source-switcher.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/source-switcher.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-retro-effects
<pre>cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: -j2 SHELL=/nix/store/czx7cscpnqqmc9nwmbpnv2zcvck64mmf-bash-5.3p20/bin/bash
[  9%] Building C object CMakeFiles/obs-retro-effects.dir/src/obs-retro-effects-filter.c.o
[  9%] Building C object CMakeFiles/obs-retro-effects.dir/src/obs-retro-effects-plugin.c.o
[ 13%] Building C object CMakeFiles/obs-retro-effects.dir/src/obs-utils.c.o
[ 18%] Building C object CMakeFiles/obs-retro-effects.dir/src/blur/bloom.c.o
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:105:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  105 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-unused-command-line-argument&#x27; may have been intended to silence earlier diagnostics
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-retro-effects.dir/build.make:107: CMakeFiles/obs-retro-effects.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-retro-effects.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kphotoalbum
<pre>[ 96%] Building CXX object CMakeFiles/kphotoalbum.dir/Utilities/JpeglibWithFix.cpp.o
[ 96%] Building CXX object CMakeFiles/kphotoalbum.dir/Utilities/FastJpeg.cpp.o
[ 97%] Building CXX object CMakeFiles/kphotoalbum.dir/Utilities/DemoUtil.cpp.o
[ 97%] Building CXX object CMakeFiles/kphotoalbum.dir/Utilities/DescriptionUtil.cpp.o
[ 97%] Building CXX object CMakeFiles/kphotoalbum.dir/Utilities/FastDateTime.cpp.o
[ 98%] Building CXX object CMakeFiles/kphotoalbum.dir/Utilities/Timespan.cpp.o
[ 98%] Building CXX object CMakeFiles/kphotoalbum.dir/Viewer/VLCDisplay.cpp.o
[ 98%] Building CXX object CMakeFiles/kphotoalbum.dir/Viewer/PhononDisplay.cpp.o
[100%] Building CXX object CMakeFiles/kphotoalbum.dir/kphotoalbum_autogen/EWIEGA46WW/qrc_kphotoalbum.cpp.o
In file included from /build/kphotoalbum-6.1.0/Viewer/PhononDisplay.cpp:35:
/nix/store/vng911iw16cbk5i7sz4r473c6rnvivh7-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:17: error: ‘AspectRatio’ has not been declared
   58 |         Q_ENUMS(AspectRatio ScaleMode)
      |                 ^~~~~~~~~~~
/nix/store/vng911iw16cbk5i7sz4r473c6rnvivh7-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:38: error: expected ‘;’ at end of member declaration
   58 |         Q_ENUMS(AspectRatio ScaleMode)
      |                                      ^
      |                                       ;
make[2]: *** [CMakeFiles/kphotoalbum.dir/build.make:3339: CMakeFiles/kphotoalbum.dir/Viewer/PhononDisplay.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:612: CMakeFiles/kphotoalbum.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
