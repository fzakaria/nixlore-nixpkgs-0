From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyqtgraph: skip the failing tests
Date: Mon, 27 Apr 2026 11:13:31 +0000
Message-ID: <513973.c4326491559@nixpkgs.nixlore.dev>
In-Reply-To: <513973@nixpkgs.nixlore.dev>
References: <513973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513973#issuecomment-4326491559
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513973`
Commit: [`0fa69e46dcae5fd82c6e989af230d7ccaa732123`](https://github.com/NixOS/nixpkgs/commit/0fa69e46dcae5fd82c6e989af230d7ccaa732123) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fa69e46dcae5fd82c6e989af230d7ccaa732123..pull/513973/head))
Merge: [`3a28f9f34ceff5f1e41130acccbf70620d45ca04`](https://github.com/NixOS/nixpkgs/commit/3a28f9f34ceff5f1e41130acccbf70620d45ca04)

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/24989503625

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- cfclient
- cfclient.dist
- gnuradioPackages.fosphor

  :white_check_mark: 34 packages built:

- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- opcua-client-gui
- opcua-client-gui.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist
- python314Packages.pglive
- python314Packages.pglive.dist
- python314Packages.pyqtgraph
- python314Packages.pyqtgraph.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- qradiolink
- trunk-recorder

---

Error logs: `x86_64-linux`

gnuradioPackages.fosphor
<pre>Call Stack (most recent call first):
  /nix/store/drywpnahhww2xyghl861rlkh32arzzsx-gnuradio-3.10.12.0/lib/cmake/gnuradio/GnuradioConfig.cmake:37 (include)
  CMakeLists.txt:34 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/libpython3.13.so (found suitable exact version &quot;3.13.12&quot;)
-- Could NOT find Git (missing: GIT_EXECUTABLE)
CMake Warning (dev) at CMakeLists.txt:94 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run &quot;cmake
  --help-policy CMP0167&quot; for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Could NOT find Boost: missing: system (found /nix/store/f1jzlprx190bfspq1i56bd0r8q9lwy0x-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake (found suitable version &quot;1.89.0&quot;, minimum required is &quot;1.65&quot;))
CMake Error at CMakeLists.txt:97 (message):
  Boost required to compile gr-fosphor

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- cfclient
- cfclient.dist
- gnuradioPackages.fosphor

  :white_check_mark: 34 packages built:

- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- opcua-client-gui
- opcua-client-gui.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist
- python314Packages.pglive
- python314Packages.pglive.dist
- python314Packages.pyqtgraph
- python314Packages.pyqtgraph.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- qradiolink
- trunk-recorder

---

Error logs: `aarch64-linux`

gnuradioPackages.fosphor
<pre>Call Stack (most recent call first):
  /nix/store/xcsvhnnqh96j0drdmk4g450hx26nnm22-gnuradio-3.10.12.0/lib/cmake/gnuradio/GnuradioConfig.cmake:37 (include)
  CMakeLists.txt:34 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/lib/libpython3.13.so (found suitable exact version &quot;3.13.12&quot;)
-- Could NOT find Git (missing: GIT_EXECUTABLE)
CMake Warning (dev) at CMakeLists.txt:94 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run &quot;cmake
  --help-policy CMP0167&quot; for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Could NOT find Boost: missing: system (found /nix/store/z0lhkr2ald5wrz5ziffv1glvc3n0qcim-boost-1.89.0-dev/lib/cmake/Boost-1.89.0/BoostConfig.cmake (found suitable version &quot;1.89.0&quot;, minimum required is &quot;1.65&quot;))
CMake Error at CMakeLists.txt:97 (message):
  Boost required to compile gr-fosphor

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 24 packages failed to build:

- gnuradio
- gnuradio.man
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist
- python314Packages.pglive
- python314Packages.pglive.dist
- python314Packages.pyqtgraph
- python314Packages.pyqtgraph.dist
- trunk-recorder

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 28 packages failed to build:

- gnuradio
- gnuradio.man
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist
- python314Packages.pglive
- python314Packages.pglive.dist
- python314Packages.pyqtgraph
- python314Packages.pyqtgraph.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- trunk-recorder
