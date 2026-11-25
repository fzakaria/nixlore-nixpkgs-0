From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cef-binary: add libpulseaudio to runpath
Date: Wed, 25 Nov 2026 10:38:57 +0000
Message-ID: <592714.c7159984223@nixpkgs.nixlore.dev>
In-Reply-To: <592714@nixpkgs.nixlore.dev>
References: <592714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592714#issuecomment-7159984223
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592714 --extra-nixpkgs-config '{ allowBroken = false; }'`
Commit: `ab1217e4e7991a82bcbf3ed9136013df0ea1c0c4`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- obs-studio-plugins.distroav
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-stroke-glow-shadow

  :white_check_mark: 61 packages built:

- bolt-launcher
- cef-binary
- deadlock-mod-manager-cef
- graphite
- jetbrains.jcef
- jetbrains.jcef-21
- jetbrains.jdk
- jetbrains.jdk-21
- linux-wallpaperengine
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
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
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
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
- obs-studio-plugins.obs-source-switcher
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
- readest

---

Error logs: `x86_64-linux`

obs-studio-plugins.obs-advanced-masks
<pre>build flags: -j3 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 33%] Building C object CMakeFiles/obs-advanced-masks.dir/src/advanced-masks-filter.c.o
[ 33%] Building C object CMakeFiles/obs-advanced-masks.dir/src/color-adjustments.c.o
[ 33%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-advanced-masks-plugin.c.o
[ 55%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-gradient.c.o
[ 55%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-bsm.c.o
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
make[2]: *** [CMakeFiles/obs-advanced-masks.dir/build.make:180: CMakeFiles/obs-advanced-masks.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/obs-advanced-masks.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

obs-studio-plugins.obs-dvd-screensaver
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 25%] Building C object CMakeFiles/plugin-support.dir/plugin-support.c.o
[ 50%] Linking C static library libplugin-support.a
[ 50%] Built target plugin-support
[ 75%] Building C object CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o
/build/source/src/plugin-main.c: In function &#x27;dvd_source_properties&#x27;:
/build/source/src/plugin-main.c:417:25: error: &#x27;obs_properties_add_button&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Werror=deprecated-declarations8;;]
  417 |                         obs_properties_add_button(props, S_RESET, T_RESET,
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/03mq8dx471z4bf8qnplrhjhx3xnq46vw-obs-studio-32.2.2/include/obs/obs.h:35,
                 from /nix/store/03mq8dx471z4bf8qnplrhjhx3xnq46vw-obs-studio-32.2.2/include/obs/obs-module.h:20,
                 from /build/source/src/plugin-main.c:21:
/nix/store/03mq8dx471z4bf8qnplrhjhx3xnq46vw-obs-studio-32.2.2/include/obs/obs-properties.h:217:39: note: declared here
  217 | OBS_DEPRECATED EXPORT obs_property_t *obs_properties_add_button(obs_properties_t *props, const char *name,
      |                                       ^~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-dvd-screensaver.dir/build.make:82: CMakeFiles/obs-dvd-screensaver.dir/src/plugin-main.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:125: CMakeFiles/obs-dvd-screensaver.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

obs-studio-plugins.obs-stroke-glow-shadow
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 30%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/anti-alias.c.o
[ 30%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-glow-filter.c.o
[ 30%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/glow.c.o
[ 40%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-filter.c.o
[ 50%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-stroke-plugin.c.o
[ 60%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-utils.c.o
/build/source/src/obs-utils.c: In function &#x27;load_shader_from_file&#x27;:
/build/source/src/obs-utils.c:117:37: error: initialization discards &#x27;const&#x27; qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Werror=discarded-qualifiers8;;]
  117 |                         char *pos = strrchr(file_name, &#x27;/&#x27;);
      |                                     ^~~~~~~
[ 70%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/stroke.c.o
[ 80%] Building C object CMakeFiles/obs-stroke-glow-shadow.dir/src/blur/alpha-blur.c.o
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/obs-stroke-glow-shadow.dir/build.make:152: CMakeFiles/obs-stroke-glow-shadow.dir/src/obs-utils.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/obs-stroke-glow-shadow.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

I don't think any of the failures are caused by this PR:
- obs-studio-plugins.distroav: dependency `ndi` fails on master with a source hash mismatch
- obs-studio-plugins.obs-advanced-masks: https://hydra.nixos.org/build/355488162/log
- obs-studio-plugins.obs-dvd-screensaver: https://hydra.nixos.org/build/355488161/log
- obs-studio-plugins.obs-stroke-glow-shadow: https://hydra.nixos.org/build/355488236/log
