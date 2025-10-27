From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmidi: 2.0.6 -> 2.0.7
Date: Mon, 27 Oct 2025 00:37:08 +0000
Message-ID: <455906.c3449091432@nixpkgs.nixlore.dev>
In-Reply-To: <455906@nixpkgs.nixlore.dev>
References: <455906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455906#issuecomment-3449091432
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455906`
Commit: `8cd51bd98a331abad04ec442390107116af8d873`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- amiberry

  :white_check_mark: 126 packages built:

- _20kly
- ardour
- audacity
- butt
- cantoolz
- cantoolz.dist
- darktable
- denemo
- drum-machine
- dsda-doom
- easyabc
- endgame-singularity
- endgame-singularity.dist
- lenmus
- mame
- mame-tools (mame-tools.tools, mame.tools)
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- mixxx
- musescore
- nixpkgs-manual
- nodezator
- nodezator.dist
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- orca-c
- photoprism
- pianotrans
- pianotrans.dist
- portmidi
- pysolfc
- pysolfc.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.mido
- python312Packages.mido.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.open-interpreter
- python312Packages.open-interpreter.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyautogui
- python312Packages.pyautogui.dist
- python312Packages.pygame
- python312Packages.pygame-ce
- python312Packages.pygame-ce.dist
- python312Packages.pygame-gui
- python312Packages.pygame-gui.dist
- python312Packages.pygame.dist
- python312Packages.pygetwindow
- python312Packages.pygetwindow.dist
- python312Packages.pyrect
- python312Packages.pyrect.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.mido
- python313Packages.mido.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyautogui
- python313Packages.pyautogui.dist
- python313Packages.pygame
- python313Packages.pygame-ce
- python313Packages.pygame-ce.dist
- python313Packages.pygame-gui
- python313Packages.pygame-gui.dist
- python313Packages.pygame.dist
- python313Packages.pygetwindow
- python313Packages.pygetwindow.dist
- python313Packages.pyrect
- python313Packages.pyrect.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- video2midi
- xjadeo

---

Error logs: `x86_64-linux`

amiberry
<pre>-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc
-- Target architecture: x86_64
-- Found SDL2_image: /nix/store/b65d06p4vxnyksdp0qjpjzz55l7zzkh1-SDL2_image-2.8.8/lib/libSDL2_image.so
-- Found SDL2_ttf: /nix/store/3rj5y2589i37w90hkym2bc002xh3520q-SDL2_ttf-2.24.0/include/SDL2 (found version &quot;2.24.0&quot;)
-- Found FLAC: /nix/store/wm4wszk9k1jsk0v1hx08scp9lkar231i-flac-1.5.0/lib/libFLAC.so
-- Found mpg123: /nix/store/4289fvlrw98mni47sncsj42cj8qzy2dz-libmpg123-1.33.3/lib/libmpg123.so
-- Found ZLIB: /nix/store/z55x0q74zldi64iwamqf8wgrm2iza5rk-zlib-1.3.1/lib/libz.so (found version &quot;1.3.1&quot;)
-- Found PNG: /nix/store/x23lssxwyj35r3d3y1x12bs3xgg84jz5-libpng-apng-1.6.50/lib/libpng.so (found version &quot;1.6.50&quot;)
CMake Error at external/capsimage/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
