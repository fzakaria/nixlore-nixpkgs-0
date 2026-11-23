From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: enable dav1d decoder for av1
Date: Mon, 23 Nov 2026 22:49:12 +0000
Message-ID: <589666.c7116220191@nixpkgs.nixlore.dev>
In-Reply-To: <589666@nixpkgs.nixlore.dev>
References: <589666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589666#issuecomment-7116220191
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589666`
Commit: `7c3dec9eaf93df6c35748dfc0378ae90367a424d`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- kphotoalbum
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-stroke-glow-shadow
- castero

  ✅ 79 packages built:

- arcan
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- ideamaker
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- libvlc
- libvlcpp
- megaglest
- mfaomp
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- ctune
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gstreamer
- cantata
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- arcan-wrapped
- python314Packages.python-vlc
- obs-studio-plugins.obs-gradient-source
- vlc
- vlc-bittorrent
- cat9-wrapped
- python313Packages.python-vlc
- xarcan
- arcan-all-wrapped
- reaper
- obs-studio-plugins.obs-vkcapture

---

Error logs: `x86_64-linux`

kphotoalbum
<pre>   63 |     m_tmpFileForThumbnailView-&gt;open();
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/include/QtCore/QTemporaryFile:1,
                 from /build/kphotoalbum-6.1.0/Utilities/ToolTip.cpp:16:
/nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/include/QtCore/qtemporaryfile.h:52:32: note: declared here
   52 |     QFILE_MAYBE_NODISCARD bool open() { return open(QIODevice::ReadWrite); }
      |                                ^~~~
[ 98%] Building CXX object CMakeFiles/kphotoalbum.dir/Viewer/PhononDisplay.cpp.o
[100%] Building CXX object CMakeFiles/kphotoalbum.dir/kphotoalbum_autogen/EWIEGA46WW/qrc_kphotoalbum.cpp.o
In file included from /build/kphotoalbum-6.1.0/Viewer/PhononDisplay.cpp:35:
/nix/store/84bs4jbwhy2fks3cp3m1f4vnl3q18xjx-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:17: error: ‘AspectRatio’ has not been declared
   58 |         Q_ENUMS(AspectRatio ScaleMode)
      |                 ^~~~~~~~~~~
/nix/store/84bs4jbwhy2fks3cp3m1f4vnl3q18xjx-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:38: error: expected ‘;’ at end of member declaration
   58 |         Q_ENUMS(AspectRatio ScaleMode)
      |                                      ^
      |                                       ;
make[2]: *** [CMakeFiles/kphotoalbum.dir/build.make:3339: CMakeFiles/kphotoalbum.dir/Viewer/PhononDisplay.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:612: CMakeFiles/kphotoalbum.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

obs-studio-plugins.obs-advanced-masks
<pre>build flags: -j8 SHELL=/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash
[ 11%] Building C object CMakeFiles/obs-advanced-masks.dir/src/advanced-masks-filter.c.o
[ 22%] Building C object CMakeFiles/obs-advanced-masks.dir/src/color-adjustments.c.o
[ 33%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-advanced-masks-plugin.c.o
[ 44%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-bsm.c.o
[ 55%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-gradient.c.o
[ 66%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-source.c.o
[ 77%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-utils.c.o
[ 88%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-shape.c.o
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
build flags: -j8 SHELL=/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash
[ 25%] Building C object CMakeFiles/plugin-support.dir/plugin-support.c.o
[ 50%] Linking C static library libplugin-support.a
[ 50%] Built target plugin-support
[ 75%] Building C object CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o
/build/source/src/plugin-main.c: In function &#x27;dvd_source_properties&#x27;:
/build/source/src/plugin-main.c:417:25: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  417 |                         obs_properties_add_button(props, S_RESET, T_RESET,
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/ry9xzjzaixrccvw48gvrgaqim70x6wb8-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/ry9xzjzaixrccvw48gvrgaqim70x6wb8-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/src/plugin-main.c:21:
/nix/store/ry9xzjzaixrccvw48gvrgaqim70x6wb8-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-dvd-screensaver.dir/build.make:79: CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/obs-dvd-screensaver.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-stroke-glow-shadow
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j8 SHELL=/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash
[ 10%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/glow.c.o
[ 20%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/anti-alias.c.o
[ 30%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-glow-filter.c.o
[ 40%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-filter.c.o
[ 50%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/blur/alpha-blur.c.o
[ 60%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-plugin.c.o
[ 70%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/stroke.c.o
[ 80%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-utils.c.o
[ 90%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/blur/dual-kawase.c.o
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:117:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  117 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-stroke-glow-shadow.dir/build.make:149: CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-stroke-glow-shadow.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

castero
<pre>      self._context.run(self.run)
      ~~~~~~~~~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/python3.14/threading.py&quot;, line 1025, in run
      self._target(*self._args, **self._kwargs)
      ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/build/source/castero/menus/episodemenu.py&quot;, line 90, in _request_source_episodes
      episodes = self._source.episodes(feed)
    File &quot;/build/source/castero/database.py&quot;, line 389, in episodes
      cursor.execute(self.SQL_EPISODES_BY_FEED_WITH_PROGRESS, (feed.key,))
      ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  sqlite3.InterfaceError: bad parameter or other API misuse

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_perspective_primary.py::test_perspective_primary_create_player - assert 0 == 2
=========== 1 failed, 226 passed, 7 deselected, 46 warnings in 3.31s ===========</pre>
