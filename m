From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switchfin: init at 0.7.5
Date: Sat, 11 Oct 2025 14:30:41 +0000
Message-ID: <450977.c3393383799@nixpkgs.nixlore.dev>
In-Reply-To: <450977@nixpkgs.nixlore.dev>
References: <450977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450977#issuecomment-3393383799
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450977`
Commit: `bebccfbaa568c8ad526d8de733ff247f7aab8489`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- lgogdownloader-gui

  :x: 1 package failed to build:

- stuntrally

  :white_check_mark: 119 packages built:

- _2ship2harkinian
- aligator
- aligator.doc
- aseprite
- backintime (backintime-qt)
- backintime-common
- casadi
- crocoddyl
- crocoddyl.doc
- dartsim
- encfs
- gencfsm
- haskellPackages.casadi-bindings-internal
- haskellPackages.casadi-bindings-internal.doc
- kdePackages.plasma-vault
- kdePackages.plasma-vault.debug
- kdePackages.plasma-vault.dev
- kdePackages.plasma-vault.devtools
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- lgogdownloader
- libresprite
- mim-solvers
- musescore
- ndcurves
- ndcurves.doc
- openvpn3
- pinocchio
- pinocchio.doc
- pro-office-calculator
- progress-tracker
- proxsuite-nlp
- proxsuite-nlp.doc
- python312Packages.aerosandbox
- python312Packages.aerosandbox.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.casadi
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.dartsim
- python312Packages.example-robot-data
- python312Packages.example-robot-data.doc
- python312Packages.mim-solvers
- python312Packages.ndcurves
- python312Packages.ndcurves.doc
- python312Packages.neuralfoil
- python312Packages.neuralfoil.dist
- python312Packages.pinocchio
- python312Packages.pinocchio.doc
- python312Packages.proxsuite-nlp
- python312Packages.proxsuite-nlp.doc
- python312Packages.tsid
- python312Packages.tsid.doc
- python313Packages.aerosandbox
- python313Packages.aerosandbox.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.dartsim
- python313Packages.example-robot-data
- python313Packages.example-robot-data.doc
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.ndcurves.doc
- python313Packages.neuralfoil
- python313Packages.neuralfoil.dist
- python313Packages.pinocchio
- python313Packages.pinocchio.doc
- python313Packages.proxsuite-nlp
- python313Packages.proxsuite-nlp.doc
- python313Packages.tsid
- python313Packages.tsid.doc
- shipwright
- sirikali
- sofa
- spaghettikart
- switchfin
- tinyxml-2
- trigger
- tsid
- tsid.doc
- urdfdom
- uuu
- vvvvvv

---

Error logs: `x86_64-linux`

stuntrally
<pre>
Call Stack (most recent call first):
  cmake/DependenciesFunctions.cmake:294 (include)
  CMakeLists.txt:92 (resolve_conan_dependencies)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/nbsja6vgwdy7k881iya4hz1rb2yvww3p-boost-1.83.0-dev/lib/cmake/Boost-1.83.0/BoostConfig.cmake (found version &quot;1.83.0&quot;) found components: system thread filesystem wave
-- Adding Boost::Boost target
-- Adding OGRE::OGRE target
CMake Error at data/tracks/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
