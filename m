From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] astal.source: 0-unstable-2025-10-09 -> 0-unstable-2025-10-23; libcava: 0.10.4 -> 0.10.6
Date: Sat, 25 Oct 2025 06:17:48 +0000
Message-ID: <455452.c3445976448@nixpkgs.nixlore.dev>
In-Reply-To: <455452@nixpkgs.nixlore.dev>
References: <455452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455452#issuecomment-3445976448
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455452`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18799118304

---
### `x86_64-linux`

  :x: 1 package failed to build:

- waybar

  :white_check_mark: 22 packages built:

- ags
- astal.apps
- astal.astal3
- astal.astal4
- astal.auth
- astal.battery
- astal.bluetooth
- astal.cava
- astal.gjs
- astal.greet
- astal.hyprland
- astal.io
- astal.mpris
- astal.network
- astal.notifd
- astal.powerprofiles
- astal.river
- astal.source
- astal.tray
- astal.wireplumber
- hyprpanel
- libcava

---

Error logs: `x86_64-linux`

waybar
<pre>      |        ~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from ../subprojects/cava-0.10.4/include/cava/common.h:4,
                 from ../include/modules/cava.hpp:13,
                 from ../src/modules/cava.cpp:1:
../subprojects/cava-0.10.4/include/cava/config.h:140:6: note: declared here
  140 | bool load_config(char configPath[PATH_MAX], struct config_params *p, bool colorsOnly,
      |      ^~~~~~~~~~~
../src/modules/cava.cpp:94:52: error: cannot convert &#x27;cava::cava_plan*&#x27; to &#x27;cava::cava_plan**&#x27;
   94 |   audio_raw_init(&amp;audio_data_, &amp;audio_raw_, &amp;prm_, plan_);
      |                                                    ^~~~~
      |                                                    |
      |                                                    cava::cava_plan*
In file included from ../subprojects/cava-0.10.4/include/cava/common.h:6:
../subprojects/cava-0.10.4/include/cava/output/common.h:49:39: note:   initializing argument 4 of &#x27;int cava::audio_raw_init(audio_data*, audio_raw*, config_params*, cava_plan**)&#x27;
   49 |                    struct cava_plan **plan);
      |                    ~~~~~~~~~~~~~~~~~~~^~~~
[164/237] Compiling C++ object waybar.p/src_modules_gps.cpp.o
[165/237] Compiling C++ object test/waybar_test.p/config.cpp.o
[166/237] Compiling C++ object waybar.p/src_modules_clock.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- waybar

  :white_check_mark: 22 packages built:

- ags
- astal.apps
- astal.astal3
- astal.astal4
- astal.auth
- astal.battery
- astal.bluetooth
- astal.cava
- astal.gjs
- astal.greet
- astal.hyprland
- astal.io
- astal.mpris
- astal.network
- astal.notifd
- astal.powerprofiles
- astal.river
- astal.source
- astal.tray
- astal.wireplumber
- hyprpanel
- libcava

---

Error logs: `aarch64-linux`

waybar
<pre>      |        ~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from ../subprojects/cava-0.10.4/include/cava/common.h:4,
                 from ../include/modules/cava.hpp:13,
                 from ../src/modules/cava.cpp:1:
../subprojects/cava-0.10.4/include/cava/config.h:140:6: note: declared here
  140 | bool load_config(char configPath[PATH_MAX], struct config_params *p, bool colorsOnly,
      |      ^~~~~~~~~~~
../src/modules/cava.cpp:94:52: error: cannot convert &#x27;cava::cava_plan*&#x27; to &#x27;cava::cava_plan**&#x27;
   94 |   audio_raw_init(&amp;audio_data_, &amp;audio_raw_, &amp;prm_, plan_);
      |                                                    ^~~~~
      |                                                    |
      |                                                    cava::cava_plan*
In file included from ../subprojects/cava-0.10.4/include/cava/common.h:6:
../subprojects/cava-0.10.4/include/cava/output/common.h:49:39: note:   initializing argument 4 of &#x27;int cava::audio_raw_init(audio_data*, audio_raw*, config_params*, cava_plan**)&#x27;
   49 |                    struct cava_plan **plan);
      |                    ~~~~~~~~~~~~~~~~~~~^~~~
[164/237] Compiling C++ object test/waybar_test.p/config.cpp.o
[165/237] Compiling C++ object waybar.p/src_modules_gps.cpp.o
[166/237] Compiling C++ object waybar.p/src_modules_clock.cpp.o
ninja: build stopped: subcommand failed.</pre>
