From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkvtoolnix: 100.0 -> 102.0
Date: Tue, 22 Sep 2026 08:17:13 +0000
Message-ID: <564959.r5275625350@nixpkgs.nixlore.dev>
In-Reply-To: <564959@nixpkgs.nixlore.dev>
References: <564959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564959#pullrequestreview-5275625350
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, the build failures do not seem to be related to this change I'm also seeing them on Hydra.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564959 --tests`
Commit: `8d4b64a98432ed80562a7b1224d9189145a9156c`

---
### `aarch64-linux`

  ❌ 8 packages failed to build:

- castero
- gerbera
- gerbera.tests.mediatomb
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-switcher

  ✅ 6 tests built:

- av1an.tests.version
- gopro-tool.tests.gopro-tool
- libmatroska.tests.pkg-config
- mpvScripts.autosub.tests.scriptName-is-valid
- mpvScripts.convert.tests.scriptName-is-valid
- tdarr.tests.nixos (tdarr-node.tests.nixos)

  ✅ 90 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- av1an
- cantata
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- fastflix
- flexget
- gemrb
- gopro-tool
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- kphotoalbum
- libebml
- libmatroska
- libvlc
- libvlcpp
- megaglest
- mfaomp
- mkvtoolnix
- mkvtoolnix-cli
- mpvScripts.autosub
- mpvScripts.convert
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- python313Packages.knowit
- python313Packages.python-vlc
- python313Packages.subliminal
- python314Packages.knowit
- python314Packages.python-vlc
- python314Packages.subliminal
- reaper
- tdarr
- tdarr-node
- tdarr-server
- vlc
- vlc-bittorrent
- xarcan

---

Error logs: `aarch64-linux`

castero
<pre>  Binary file &quot;linux-vdso.so.1&quot;, at __kernel_rt_sigreturn+0x0 [0x7ffff7fb8850]
  Binary file &quot;/nix/store/1z13nb8zh15n25d3ym19079kd3qb0yyl-sqlite-3.53.3/lib/libsqlite3.so&quot;, at sqlite3_last_insert_rowid+0x10 [0x7ffff3779f70]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/python3.14/lib-dynload/_sqlite3.cpython-314-aarch64-linux-gnu.so&quot;, at +0x15044 [0x7ffff3935044]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x4bcc [0x7ffff7afc36c]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2e8a8c [0x7ffff7b08a8c]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x115168 [0x7ffff7935168]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x54f8 [0x7ffff7afcc98]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2e8a8c [0x7ffff7b08a8c]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1152cc [0x7ffff79352cc]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x3106d0 [0x7ffff7b306d0]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x49a4 [0x7ffff7afc144]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2e8a8c [0x7ffff7b08a8c]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1152cc [0x7ffff79352cc]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x46f844 [0x7ffff7c8f844]
  Binary file &quot;/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x3a90d0 [0x7ffff7bc90d0]
  Binary file &quot;/nix/store/m54cs0m994hc3n9lax7sg98sgy729qsa-glibc-2.42-84/lib/libc.so.6&quot;, at +0x92d80 [0x7ffff7592d80]
  Binary file &quot;/nix/store/m54cs0m994hc3n9lax7sg98sgy729qsa-glibc-2.42-84/lib/libc.so.6&quot;, at +0x10225c [0x7ffff760225c]

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, charset_normalizer.md, charset_normalizer.cd, requests.packages.charset_normalizer.md, requests.packages.chardet.md, requests.packages.charset_normalizer.cd, requests.packages.chardet.cd, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 22)
/nix/store/i0igfsdmz66sk5c4w8qm1jmbkzndg6hr-pytest-check-hook/nix-support/setup-hook: line 23:   350 Segmentation fault         (core dumped) /nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

gerbera
<pre>      |             ^~~~~~~~~
[  6%] Building CXX object CMakeFiles/libgerbera.dir/src/config/config_manager.cc.o
[  6%] Building CXX object CMakeFiles/libgerbera.dir/src/config/config_options.cc.o
[  7%] Building CXX object CMakeFiles/libgerbera.dir/src/config/config_setup.cc.o
In file included from /build/source/src/util/logger.h:43,
                 from /build/source/src/config/result/edit_helper.h:30,
                 from /build/source/src/config/result/autoscan.h:39,
                 from /build/source/src/config/config_manager.cc:37:
/build/source/src/util/thread_runner.h: In member function &#x27;void ThreadRunner&lt;Condition, Mutex&gt;::startThread()&#x27;:
/build/source/src/util/thread_runner.h:194:73: error: &#x27;strerror&#x27; is not a member of &#x27;std&#x27;; did you mean &#x27;perror&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-body-Wtemplate-body8;;]
  194 |             log_error(&quot;Could not start thread {}: {}&quot;, threadName, std::strerror(ret));
      |                                                                         ^~~~~~~~
/build/source/src/util/thread_runner.h:194:13: note: in expansion of macro &#x27;log_error&#x27;
  194 |             log_error(&quot;Could not start thread {}: {}&quot;, threadName, std::strerror(ret));
      |             ^~~~~~~~~
make[2]: *** [CMakeFiles/libgerbera.dir/build.make:163: CMakeFiles/libgerbera.dir/src/config/config_definition.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/libgerbera.dir/build.make:191: CMakeFiles/libgerbera.dir/src/config/config_manager.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/libgerbera.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-dvd-screensaver
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j8 SHELL=/nix/store/idnyqaaix26szkvhs1mjgi7990jajz9a-bash-5.3p15/bin/bash
[ 25%] Building C object CMakeFiles/plugin-support.dir/plugin-support.c.o
[ 50%] Linking C static library libplugin-support.a
[ 50%] Built target plugin-support
[ 75%] Building C object CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o
/build/source/src/plugin-main.c: In function &#x27;dvd_source_properties&#x27;:
/build/source/src/plugin-main.c:417:25: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  417 |                         obs_properties_add_button(props, S_RESET, T_RESET,
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/src/plugin-main.c:21:
/nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-dvd-screensaver.dir/build.make:79: CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/obs-dvd-screensaver.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-move-transition
<pre>      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/move-value-filter.c:1788:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
 1788 |         obs_properties_add_button(settings, &quot;values_get&quot;, obs_module_text(&quot;GetValues&quot;), move_value_get_values);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:135: CMakeFiles/move-transition.dir/move-source-swap-filter.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:107: CMakeFiles/move-transition.dir/move-filter.c.o] Error 1
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:121: CMakeFiles/move-transition.dir/move-source-filter.c.o] Error 1
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:163: CMakeFiles/move-transition.dir/move-action-filter.c.o] Error 1
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:149: CMakeFiles/move-transition.dir/move-value-filter.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/move-transition.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-replay-source
<pre>build flags: -j8 SHELL=/nix/store/idnyqaaix26szkvhs1mjgi7990jajz9a-bash-5.3p15/bin/bash
[ 16%] Building C object CMakeFiles/replay-source.dir/replay-source.c.o
[ 33%] Building C object CMakeFiles/replay-source.dir/replay.c.o
[ 50%] Building C object CMakeFiles/replay-source.dir/replay-filter.c.o
[ 66%] Building C object CMakeFiles/replay-source.dir/replay-filter-audio.c.o
[ 83%] Building C object CMakeFiles/replay-source.dir/replay-filter-async.c.o
/build/source/replay-source.c: In function &#x27;replay_source_properties&#x27;:
/build/source/replay-source.c:3098:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
 3098 |         obs_properties_add_button(props, &quot;replay_button&quot;, obs_module_text(&quot;LoadReplay&quot;), replay_button);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/replay-source.c:1:
/nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/replay-source.dir/build.make:93: CMakeFiles/replay-source.dir/replay-source.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/replay-source.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-shaderfilter
<pre>cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j8 SHELL=/nix/store/idnyqaaix26szkvhs1mjgi7990jajz9a-bash-5.3p15/bin/bash
[ 50%] Building C object CMakeFiles/obs-shaderfilter.dir/obs-shaderfilter.c.o
/build/source/obs-shaderfilter.c: In function &#x27;shader_filter_properties&#x27;:
/build/source/obs-shaderfilter.c:2218:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
 2218 |         obs_properties_add_button(props, &quot;reload_effect&quot;, obs_module_text(&quot;ShaderFilter.ReloadEffect&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/obs-shaderfilter.c:4:
/nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-shaderfilter.dir/build.make:79: CMakeFiles/obs-shaderfilter.dir/obs-shaderfilter.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-shaderfilter.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-source-switcher
<pre>                 from /build/source/source-switcher.c:1:
/nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:939:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  939 |         obs_properties_add_button(transition_group, S_SHOW_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:946:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  946 |         obs_properties_add_button(transition_group, S_HIDE_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/brhij78rcvp97ibisqd44dgp8rbxmdql-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/source-switcher.dir/build.make:79: CMakeFiles/source-switcher.dir/source-switcher.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/source-switcher.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
