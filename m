From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pangomm*: add explicit version suffix to attr, enable structuredAttrs and strictDeps, move to pkgs/by-name
Date: Sat, 05 Sep 2026 09:50:56 +0000
Message-ID: <560130.c5550999175@nixpkgs.nixlore.dev>
In-Reply-To: <560130@nixpkgs.nixlore.dev>
References: <560130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560130#issuecomment-5550999175
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cadabra2 and snes9x-gtk are existing failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560130 --additional-package nixosTests.gnome`
Commit: `b5c1b43ff3aca6b76977131e8aff69e6092ed9b6`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- cadabra2
- snes9x-gtk

  :white_check_mark: 1 test built:

- nixosTests.gnome

  :white_check_mark: 111 packages built:

- abaddon
- adapta-gtk-theme
- adriconf
- arc-theme
- ardour
- ardour_8
- art
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- breeze-hacked-cursor-theme
- capitaine-cursors
- catppuccin-cursors
- cherrytree
- cinnamon-screensaver
- clevis
- convertx
- cpu-x
- dablin
- dblatexFull
- deadbeefPlugins.lyricbar
- diagrams-as-code
- disorderfs
- dune3d
- eiciel
- fim
- find-billy
- fontforge-gtk
- gigedit
- gimagereader
- gimagereader-qt
- gmetronome
- gnome-system-monitor
- gnote
- gobby
- goocanvasmm2
- gparted
- gparted-full
- gsmartcontrol
- gtkmm3
- gtkmm4
- gtksourceviewmm
- gtksourceviewmm4
- gtkspellmm
- guitarix
- hackneyed
- hikounomizu
- horizon-eda
- hypr
- inkscape
- inkscape-extensions.textext
- inkscape-with-extensions
- iso-flags
- iso-flags-png-320x240
- jstest-gtk
- k40-whisperer
- kakounePlugins.rep
- lifeograph
- litebrowser
- litemdview
- luksmeta
- lyra-cursors
- mate-panel-with-applets
- mate-system-monitor
- mate-utils
- material-cursors
- mysql-workbench
- nemiver
- numix-cursor-theme
- nwg-launchers
- open-vm-tools
- pangomm_1_4
- pangomm_2_48
- paprefs
- pavucontrol
- pdfchain
- pdftowrite
- photoprism
- powermode-indicator
- progress-tracker
- pulseeffects-legacy
- python313Packages.diagrams
- python313Packages.horizon-eda
- python313Packages.osc-diagram
- python314Packages.diagrams
- python314Packages.horizon-eda
- python314Packages.osc-diagram
- rawtherapee
- solvespace
- subtitleeditor
- synfigstudio
- syshud
- sysmenu
- syspower
- tang
- transmission_4-gtk
- trillian-im
- twemoji-color-font-src
- uhhyou-plugins
- usbkvm
- vimix-cursors
- volantes-cursors
- waybar
- wayfire-with-plugins
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- workrave
- wpa_supplicant_gui
- wsysmon

---

cadabra2
<pre>    inlined from &#x27;__visit_invoke&#x27; at /nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/variant:1044:17,
    inlined from &#x27;__do_visit&#x27; at /nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/variant:1893:5,
    inlined from &#x27;__raw_idx_visit&#x27; at /nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/variant:187:44,
    inlined from &#x27;operator=&#x27; at /nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/variant:713:28,
    inlined from &#x27;operator=&#x27; at /nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/variant:774:22,
    inlined from &#x27;operator=&#x27; at /nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/variant:1489:16,
    inlined from &#x27;operator=&#x27; at /build/source/core/Storage.hh:62:8,
    inlined from &#x27;swap&#x27; at /nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/bits/move.h:237:11,
    inlined from &#x27;append_child&#x27; at /build/source/core/tree.hh:1222:11,
    inlined from &#x27;append_child&#x27; at /build/source/core/tree.hh:1302:37,
    inlined from &#x27;tabs_to_tree&#x27; at /build/source/core/algorithms/tab_basics.cc:111:21:
/nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/bits/shared_ptr_base.h:1099:15: warning: &#x27;MEM[(struct __shared_count *)&amp;__tmp + 24B]._M_pi&#x27; may be us]
 1099 |         _M_pi = __tmp;
      |               ^
/nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/bits/move.h: In member function &#x27;tabs_to_tree&#x27;:
/nix/store/4yxdxw3kppr2pbic95p4mri520rkdag2-gcc-15.3.0/include/c++/15.3.0/bits/move.h:235:11: note: &#x27;MEM[(struct __shared_count *)&amp;__tmp + 24B]._M_pi&#x27; was declared here
  235 |       _Tp __tmp = _GLIBCXX_MOVE(__a);
      |           ^
[ 88%] Built target cadabra2
make: *** [Makefile:166: all] Error 2</pre>

snes9x-gtk
<pre>[14/226] Building CXX object CMakeFiles/jma.dir/build/source/jma/jma.cpp.o
[15/226] Building CXX object CMakeFiles/jma.dir/build/source/jma/lzmadec.cpp.o
[16/226] Building CXX object glslang/glslang/CMakeFiles/GenericCodeGen.dir/GenericCodeGen/CodeGen.cpp.o
[17/226] Building CXX object glslang/SPIRV/CMakeFiles/SPIRV.dir/InReadableOrder.cpp.o
[18/226] Building CXX object glslang/glslang/CMakeFiles/GenericCodeGen.dir/GenericCodeGen/Link.cpp.o
[19/226] Building CXX object glslang/glslang/CMakeFiles/glslang-default-resource-limits.dir/ResourceLimits/ResourceLimits.cpp.o
[20/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-core.dir/spirv_cfg.cpp.o
[21/226] Building CXX object glslang/glslang/CMakeFiles/glslang.dir/CInterface/glslang_c_interface.cpp.o
[22/226] Building CXX object glslang/glslang/CMakeFiles/MachineIndependent.dir/cmake_pch.hxx.gch
[23/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-core.dir/spirv_cross_parsed_ir.cpp.o
[24/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-core.dir/spirv_parser.cpp.o
[25/226] Building CXX object glslang/SPIRV/CMakeFiles/SPIRV.dir/SpvBuilder.cpp.o
/build/source/external/glslang/SPIRV/SpvBuilder.cpp: In member function &#x27;spv::Id spv::Builder::makeDebugFunction(spv::Function*, spv::Id, spv::Id)&#x27;:
/build/source/external/glslang/SPIRV/SpvBuilder.cpp:2106:41: warning: unused parameter &#x27;function&#x27; [-Wunused-parameter]
 2106 | Id Builder::makeDebugFunction(Function* function, Id nameId, Id funcTypeId) {
      |                               ~~~~~~~~~~^~~~~~~~
[26/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-core.dir/spirv_cross.cpp.o
[27/226] Building CXX object glslang/SPIRV/CMakeFiles/SPIRV.dir/GlslangToSpv.cpp.o
[28/226] Building CXX object SPIRV-Cross/CMakeFiles/spirv-cross-glsl.dir/spirv_glsl.cpp.o
ninja: build stopped: subcommand failed.</pre>
