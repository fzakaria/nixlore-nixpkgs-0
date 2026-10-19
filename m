From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli11: 2.6.2 -> 2.7.2
Date: Mon, 19 Oct 2026 10:33:35 +0000
Message-ID: <547625.r5570284502@nixpkgs.nixlore.dev>
In-Reply-To: <547625@nixpkgs.nixlore.dev>
References: <547625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547625#pullrequestreview-5570284502
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

noctalia-qs ([build](https://hydra.nixos.org/build/349494655)), noctalia-shell ([build](https://hydra.nixos.org/build/349494658)), and sasview ([build](https://hydra.nixos.org/build/349909983)) already fail on Hydra and are unrelated to this PR.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547625`
Commit: `e6b7b98223da7b257354f0f87dbae71fd135ed9c`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- envision
- python313Packages.pydicom-seg
- python314Packages.pydicom-seg

  :x: 3 packages failed to build:

- noctalia-qs
- noctalia-shell
- sasview

  :white_check_mark: 114 packages built:

- airlock
- ants
- appcsxcad
- ausaxs
- bambuddy
- bb-launcher
- c3d
- caelestia-shell
- cli11
- cloudcompare
- csxcad
- ctpv
- elastix
- elmerfem
- exhibit
- ezminc
- f3d
- freecad
- gdcm
- gummy
- gz-math (python313Packages.gz-math, python314Packages.gz-math)
- gz-utils
- howdy
- hyprquickframe
- iptsd
- itk
- itk_5_2
- justbuild
- lbdb
- linux-enable-ir-emitter
- linyaps
- linyaps-box
- mamba-cpp
- micromamba
- mirtk
- mrtrix
- mu
- nominatim
- octavePackages.dicom
- openems
- openfoam
- optiland
- osm2pgsql
- otb
- paraview
- parmmg
- pcl
- python313Packages.dicom2nifti
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.gdcm
- python313Packages.gstools
- python313Packages.itk
- python313Packages.mayavi
- python313Packages.medpy
- python313Packages.medvol
- python313Packages.multiscale-spatial-image
- python313Packages.napari-nifti
- python313Packages.ngff-zarr
- python313Packages.opencv4Full
- python313Packages.optiland
- python313Packages.pykrige
- python313Packages.pyotb
- python313Packages.pyradiomics
- python313Packages.python-csxcad
- python313Packages.pyvista
- python313Packages.simpleitk
- python313Packages.torchio
- python313Packages.vtk
- python314Packages.dicom2nifti
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.f3d
- python314Packages.fast-simplification
- python314Packages.gdcm
- python314Packages.gstools
- python314Packages.itk
- python314Packages.mayavi
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.multiscale-spatial-image
- python314Packages.napari-nifti
- python314Packages.ngff-zarr
- python314Packages.opencv4Full
- python314Packages.optiland
- python314Packages.pykrige
- python314Packages.pyotb
- python314Packages.pyradiomics
- python314Packages.python-csxcad
- python314Packages.pyvista
- python314Packages.simpleitk
- python314Packages.torchio
- python314Packages.vtk
- qcsxcad
- quickshell
- rtabmap
- sail-riscv
- shadps4
- shadps4-qtlauncher
- simpleitk
- stowaway
- therion
- ueberzugpp
- vtk
- vtk-dicom
- vtk-full
- vtkWithQt6
- vtk_9_6
- wivrn
- ytfzf

---

noctalia-qs
<pre>/nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/include/QtCore/qmetatype.h:390:23: error: static assertion failed
  390 |         static_assert(TypeIsSuitableForMetaType&lt;T&gt;);
      |                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
  • &#x27;QtPrivate::TypeIsSuitableForMetaType&lt;qs::hyprland::ipc::HyprlandWorkspace, void&gt;&#x27; evaluates to false
[808/1392] Building CXX object src/wayland/hyprland/focus_grab/CMakeFiles/quickshell-hyprland-focus-grab.dir/manager.cpp.o
[809/1392] Building CXX object src/wayland/hyprland/focus_grab/CMakeFiles/quickshell-hyprland-focus-grab.dir/quickshell-hyprland-focus-grab_qmltyperegistrations.cpp.o
[810/1392] Building CXX object src/wayland/hyprland/ipc/CMakeFiles/quickshell-hyprland-ipc.dir/quickshell-hyprland-ipc_qmltyperegistrations.cpp.o
[811/1392] Building CXX object src/wayland/hyprland/ipc/CMakeFiles/quickshell-hyprland-ipc.dir/monitor.cpp.o
[812/1392] Building CXX object src/wayland/hyprland/focus_grab/CMakeFiles/quickshell-hyprland-focus-grab.dir/grab.cpp.o
[813/1392] Building CXX object src/wayland/hyprland/ipc/CMakeFiles/quickshell-hyprland-ipc.dir/hyprland_toplevel.cpp.o
[814/1392] Building CXX object src/wayland/hyprland/ipc/CMakeFiles/quickshell-hyprland-ipc.dir/workspace.cpp.o
[815/1392] Building CXX object src/wayland/hyprland/focus_grab/CMakeFiles/quickshell-hyprland-focus-grab.dir/qml.cpp.o
[816/1392] Building CXX object src/wayland/hyprland/focus_grab/CMakeFiles/quickshell-hyprland-focus-grab.dir/quickshell-hyprland-focus-grab_autogen/mocs_compilation.cpp.o
[817/1392] Building CXX object src/wayland/hyprland/global_shortcuts/CMakeFiles/quickshell-hyprland-global-shortcuts.dir/quickshell-hyprland-global-shortcuts_autogen/mocs_compilation.cpp.o
[818/1392] Building CXX object src/wayland/hyprland/global_shortcuts/CMakeFiles/quickshell-hyprland-global-shortcuts.dir/qml.cpp.o
[819/1392] Building CXX object src/wayland/hyprland/global_shortcuts/CMakeFiles/quickshell-hyprland-global-shortcuts.dir/manager.cpp.o
[820/1392] Building CXX object src/dbus/dbusmenu/CMakeFiles/quickshell-dbusmenu.dir/dbusmenu.cpp.o
[821/1392] Building CXX object src/wayland/hyprland/CMakeFiles/quickshell-hyprland.dir/quickshell-hyprland_qmltyperegistrations.cpp.o
[822/1392] Building CXX object src/wayland/hyprland/ipc/CMakeFiles/quickshell-hyprland-ipc.dir/connection.cpp.o
ninja: build stopped: subcommand failed.</pre>

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
