From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libmatroska: 1.7.1 -> 1.7.2
Date: Sun, 06 Sep 2026 04:42:10 +0000
Message-ID: <560418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560418
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/Matroska-Org/libmatroska/blob/release-1.7.2/NEWS.md
diff: https://github.com/Matroska-Org/libmatroska/compare/release-1.7.1...release-1.7.2

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560418`
Commit: `285bce17fd6df53f563f3e65562baf960c6ff03b`

### `x86_64-linux`

  :x: 6 packages failed to build:

- gerbera (https://hydra.nixos.org/build/343485830)
- obs-studio-plugins.obs-dvd-screensaver (https://hydra.nixos.org/build/344809615)
- obs-studio-plugins.obs-move-transition (https://hydra.nixos.org/build/344809643)
- obs-studio-plugins.obs-replay-source (https://hydra.nixos.org/build/344809637)
- obs-studio-plugins.obs-shaderfilter (https://hydra.nixos.org/build/344809652)
- obs-studio-plugins.obs-source-switcher (https://hydra.nixos.org/build/344809653)

  :white_check_mark: 92 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- av1an
- cantata
- castero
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
- obs-studio-plugins.looking-glass-obs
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
- obs-studio-plugins.waveform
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

Error logs: `x86_64-linux`

gerbera
<pre>      |             ^~~~~~~~~
In file included from /build/source/src/util/logger.h:43,
                 from /build/source/src/config/result/edit_helper.h:30,
                 from /build/source/src/config/result/autoscan.h:39,
                 from /build/source/src/config/config_definition.cc:31:
/build/source/src/util/thread_runner.h: In member function &#x27;void ThreadRunner&lt;Condition, Mutex&gt;::startThread()&#x27;:
/build/source/src/util/thread_runner.h:194:73: error: &#x27;strerror&#x27; is not a member of &#x27;std&#x27;; did you mean &#x27;perror&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-template-body-Wtemplate-body8;;]
  194 |             log_error(&quot;Could not start thread {}: {}&quot;, threadName, std::strerror(ret));
      |                                                                         ^~~~~~~~
/build/source/src/util/thread_runner.h:194:13: note: in expansion of macro &#x27;log_error&#x27;
  194 |             log_error(&quot;Could not start thread {}: {}&quot;, threadName, std::strerror(ret));
      |             ^~~~~~~~~
[ 11%] Building CXX object CMakeFiles/libgerbera.dir/src/config/result/directory_tweak.cc.o
[ 11%] Building CXX object CMakeFiles/libgerbera.dir/src/config/result/dynamic_content.cc.o
make[2]: *** [CMakeFiles/libgerbera.dir/build.make:191: CMakeFiles/libgerbera.dir/src/config/config_manager.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/libgerbera.dir/build.make:261: CMakeFiles/libgerbera.dir/src/config/result/autoscan.cc.o] Error 1
make[2]: *** [CMakeFiles/libgerbera.dir/build.make:163: CMakeFiles/libgerbera.dir/src/config/config_definition.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/libgerbera.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-dvd-screensaver
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash
[ 25%] Building C object CMakeFiles/plugin-support.dir/plugin-support.c.o
[ 50%] Linking C static library libplugin-support.a
[ 50%] Built target plugin-support
[ 75%] Building C object CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o
/build/source/src/plugin-main.c: In function &#x27;dvd_source_properties&#x27;:
/build/source/src/plugin-main.c:417:25: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  417 |                         obs_properties_add_button(props, S_RESET, T_RESET,
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/src/plugin-main.c:21:
/nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-dvd-screensaver.dir/build.make:79: CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/obs-dvd-screensaver.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-move-transition
<pre>      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/move-value-filter.c:1788:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
 1788 |         obs_properties_add_button(settings, &quot;values_get&quot;, obs_module_text(&quot;GetValues&quot;), move_value_get_values);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:107: CMakeFiles/move-transition.dir/move-filter.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
cc1: all warnings being treated as errors
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:121: CMakeFiles/move-transition.dir/move-source-filter.c.o] Error 1
make[2]: *** [CMakeFiles/move-transition.dir/build.make:135: CMakeFiles/move-transition.dir/move-source-swap-filter.c.o] Error 1
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:163: CMakeFiles/move-transition.dir/move-action-filter.c.o] Error 1
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:149: CMakeFiles/move-transition.dir/move-value-filter.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/move-transition.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-replay-source
<pre>build flags: -j16 SHELL=/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash
[ 66%] Building C object CMakeFiles/replay-source.dir/replay-filter.c.o
[ 66%] Building C object CMakeFiles/replay-source.dir/replay-source.c.o
[ 66%] Building C object CMakeFiles/replay-source.dir/replay.c.o
[ 66%] Building C object CMakeFiles/replay-source.dir/replay-filter-async.c.o
[ 83%] Building C object CMakeFiles/replay-source.dir/replay-filter-audio.c.o
/build/source/replay-source.c: In function &#x27;replay_source_properties&#x27;:
/build/source/replay-source.c:3098:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
 3098 |         obs_properties_add_button(props, &quot;replay_button&quot;, obs_module_text(&quot;LoadReplay&quot;), replay_button);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/replay-source.c:1:
/nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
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
build flags: -j16 SHELL=/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/bash
[ 50%] Building C object CMakeFiles/obs-shaderfilter.dir/obs-shaderfilter.c.o
/build/source/obs-shaderfilter.c: In function &#x27;shader_filter_properties&#x27;:
/build/source/obs-shaderfilter.c:2218:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
 2218 |         obs_properties_add_button(props, &quot;reload_effect&quot;, obs_module_text(&quot;ShaderFilter.ReloadEffect&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/obs-shaderfilter.c:4:
/nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-shaderfilter.dir/build.make:79: CMakeFiles/obs-shaderfilter.dir/obs-shaderfilter.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-shaderfilter.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-source-switcher
<pre>                 from /build/source/source-switcher.c:1:
/nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:939:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  939 |         obs_properties_add_button(transition_group, S_SHOW_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:946:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  946 |         obs_properties_add_button(transition_group, S_HIDE_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/ld9fqhj030bxrp40mxrbz52nn7pai287-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/source-switcher.dir/build.make:79: CMakeFiles/source-switcher.dir/source-switcher.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/source-switcher.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

all failures are preexisting, added links to the hydra logs with each failing one

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560418
base-commit: f62c938150030a998c006b5499ab519966671e00
