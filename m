From: "Llamato" <Llamato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 08 Oct 2026 23:04:48 +0000
Message-ID: <571896.c6070788563@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-6070788563
X-GitHub-Login: Llamato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571896`
Commit: `6fd7622fed5a304aedf29faf22b952ab8f778218`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- intellij-idea-oss
- pycharm-oss

  :x: 9 packages failed to build:

- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow

  :white_check_mark: 53 packages built:

- bolt-launcher
- cef-binary
- graphite
- jetbrains.jcef
- jetbrains.jcef-21
- jetbrains.jdk
- jetbrains.jdk-21
- linux-wallpaperengine
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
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
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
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

---

Error logs: `x86_64-linux`

obs-studio-plugins.obs-advanced-masks
<pre>build flags: -j32 SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash
[ 55%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-bsm.c.o
[ 55%] Building C object CMakeFiles/obs-advanced-masks.dir/src/advanced-masks-filter.c.o
[ 22%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-advanced-masks-plugin.c.o
[ 55%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-shape.c.o
[ 55%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-source.c.o
[ 66%] Building C object CMakeFiles/obs-advanced-masks.dir/src/color-adjustments.c.o
[ 77%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-gradient.c.o
[ 88%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-utils.c.o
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
build flags: -j32 SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash
[ 25%] Building C object CMakeFiles/plugin-support.dir/plugin-support.c.o
[ 50%] Linking C static library libplugin-support.a
[ 50%] Built target plugin-support
[ 75%] Building C object CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o
/build/source/src/plugin-main.c: In function &#x27;dvd_source_properties&#x27;:
/build/source/src/plugin-main.c:417:25: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  417 |                         obs_properties_add_button(props, S_RESET, T_RESET,
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/src/plugin-main.c:21:
/nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-dvd-screensaver.dir/build.make:79: CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/obs-dvd-screensaver.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-move-transition
<pre>In file included from /nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/move-transition.h:3,
                 from /build/source/move-filter.c:1:
/nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:135: CMakeFiles/move-transition.dir/move-source-swap-filter.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:121: CMakeFiles/move-transition.dir/move-source-filter.c.o] Error 1
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:107: CMakeFiles/move-transition.dir/move-filter.c.o] Error 1
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:163: CMakeFiles/move-transition.dir/move-action-filter.c.o] Error 1
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/move-transition.dir/build.make:149: CMakeFiles/move-transition.dir/move-value-filter.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/move-transition.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-noise
<pre>  111 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
/build/source/src/obs-noise-source.c: In function &#x27;load_noise_shader_from_file&#x27;:
/build/source/src/obs-noise-source.c:1580:29: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
 1580 |                 char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                             ^~~~~~~
/build/source/src/obs-noise-source.c:1598:45: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
 1598 |                                 char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                             ^~~~~~~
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

obs-studio-plugins.obs-replay-source
<pre>build flags: -j32 SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash
[ 66%] Building C object CMakeFiles/replay-source.dir/replay.c.o
[ 66%] Building C object CMakeFiles/replay-source.dir/replay-filter.c.o
[ 66%] Building C object CMakeFiles/replay-source.dir/replay-filter-audio.c.o
[ 66%] Building C object CMakeFiles/replay-source.dir/replay-source.c.o
[ 83%] Building C object CMakeFiles/replay-source.dir/replay-filter-async.c.o
/build/source/replay-source.c: In function &#x27;replay_source_properties&#x27;:
/build/source/replay-source.c:3098:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
 3098 |         obs_properties_add_button(props, &quot;replay_button&quot;, obs_module_text(&quot;LoadReplay&quot;), replay_button);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/replay-source.c:1:
/nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/replay-source.dir/build.make:93: CMakeFiles/replay-source.dir/replay-source.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/replay-source.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-retro-effects
<pre>[ 59%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/digital-glitch.c.o
[ 63%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/dither.c.o
[ 72%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/frame-skip.c.o
[ 72%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/matrix-rain.c.o
[ 77%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/interlace.c.o
[ 81%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/ntsc.c.o
[ 86%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/scan-lines.c.o
[ 90%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/posterize.c.o
[ 95%] Building C object CMakeFiles/obs-retro-effects.dir/src/filters/vhs.c.o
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

obs-studio-plugins.obs-shaderfilter
<pre>build flags: -j32 SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash
[ 50%] Building C object CMakeFiles/obs-shaderfilter.dir/obs-shaderfilter.c.o
/build/source/obs-shaderfilter.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/obs-shaderfilter.c:298:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  298 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
/build/source/obs-shaderfilter.c: In function &#x27;shader_filter_properties&#x27;:
/build/source/obs-shaderfilter.c:2218:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
 2218 |         obs_properties_add_button(props, &quot;reload_effect&quot;, obs_module_text(&quot;ShaderFilter.ReloadEffect&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/obs-shaderfilter.c:4:
/nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-shaderfilter.dir/build.make:79: CMakeFiles/obs-shaderfilter.dir/obs-shaderfilter.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-shaderfilter.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-source-switcher
<pre>                 from /build/source/source-switcher.c:1:
/nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:939:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  939 |         obs_properties_add_button(transition_group, S_SHOW_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/source-switcher.c:946:9: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  946 |         obs_properties_add_button(transition_group, S_HIDE_TRANSITION_PROPERTIES, obs_module_text(&quot;Properties&quot;),
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/x87p3wdbq6ywkddal5p3z006mpazbsdz-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/source-switcher.dir/build.make:79: CMakeFiles/source-switcher.dir/source-switcher.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/source-switcher.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

obs-studio-plugins.obs-stroke-glow-shadow
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j32 SHELL=/nix/store/10dxp0qxqxxsyiljrh2kp0xqhz6arhcx-bash-5.3p15/bin/bash
[ 10%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/anti-alias.c.o
[ 20%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/glow.c.o
[ 30%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-glow-filter.c.o
[ 40%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-filter.c.o
[ 50%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/blur/alpha-blur.c.o
[ 60%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/stroke.c.o
[ 70%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-plugin.c.o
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
