From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.test2ref: 1.1.1 -> 1.2.3
Date: Mon, 27 Apr 2026 09:37:18 +0000
Message-ID: <513821.c4325837973@nixpkgs.nixlore.dev>
In-Reply-To: <513821@nixpkgs.nixlore.dev>
References: <513821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513821#issuecomment-4325837973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513821`
Commit: `77ada69c8aded144cea784f2260457d30bfa8b60`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- cfclient
- cfclient.dist
- gnuradioPackages.fosphor

  :white_check_mark: 61 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- caerbannog
- dpt-rp1-py
- dpt-rp1-py.dist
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
- oelint-adv
- oelint-adv.dist
- opcua-client-gui
- opcua-client-gui.dist
- python313Packages.anytree
- python313Packages.anytree.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.pickpack
- python313Packages.pickpack.dist
- python313Packages.pyebus
- python313Packages.pyebus.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.test2ref
- python313Packages.test2ref.dist
- python314Packages.anytree
- python314Packages.anytree.dist
- python314Packages.devito
- python314Packages.devito.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist
- python314Packages.pglive
- python314Packages.pglive.dist
- python314Packages.pickpack
- python314Packages.pickpack.dist
- python314Packages.pyebus
- python314Packages.pyebus.dist
- python314Packages.pyqtgraph
- python314Packages.pyqtgraph.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- python314Packages.test2ref
- python314Packages.test2ref.dist
- qradiolink
- trunk-recorder

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- cfclient
- cfclient.dist
- gnuradioPackages.fosphor

  :white_check_mark: 61 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- caerbannog
- dpt-rp1-py
- dpt-rp1-py.dist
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
- oelint-adv
- oelint-adv.dist
- opcua-client-gui
- opcua-client-gui.dist
- python313Packages.anytree
- python313Packages.anytree.dist
- python313Packages.devito
- python313Packages.devito.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.pickpack
- python313Packages.pickpack.dist
- python313Packages.pyebus
- python313Packages.pyebus.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.test2ref
- python313Packages.test2ref.dist
- python314Packages.anytree
- python314Packages.anytree.dist
- python314Packages.devito
- python314Packages.devito.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist
- python314Packages.pglive
- python314Packages.pglive.dist
- python314Packages.pickpack
- python314Packages.pickpack.dist
- python314Packages.pyebus
- python314Packages.pyebus.dist
- python314Packages.pyqtgraph
- python314Packages.pyqtgraph.dist
- python314Packages.stytra
- python314Packages.stytra.dist
- python314Packages.test2ref
- python314Packages.test2ref.dist
- qradiolink
- trunk-recorder

---

Error logs: `x86_64-linux`

gnuradioPackages.fosphor
<pre>Call Stack (most recent call first):
  /nix/store/90a3pbfna9kk2xrj1lykjxy52lk7sbb1-gnuradio-3.10.12.0/lib/cmake/gnuradio/GnuradioConfig.cmake:37 (include)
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

Error logs: `aarch64-linux`

gnuradioPackages.fosphor
<pre>Call Stack (most recent call first):
  /nix/store/wh86f18lrsmh5ym56bibvx59xl3sd401-gnuradio-3.10.12.0/lib/cmake/gnuradio/GnuradioConfig.cmake:37 (include)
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
