From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openorienteering-mapper:_0.9.5_=E2=86=92_0.9.6?=
Date: Fri, 14 Nov 2025 22:24:48 +0000
Message-ID: <461708.c3534898941@nixpkgs.nixlore.dev>
In-Reply-To: <461708@nixpkgs.nixlore.dev>
References: <461708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461708#issuecomment-3534898941
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461708`
Commit: [`d9d29a59d9c255e44f82c4de3f378a84d1a921f6`](https://github.com/NixOS/nixpkgs/commit/d9d29a59d9c255e44f82c4de3f378a84d1a921f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9d29a59d9c255e44f82c4de3f378a84d1a921f6..pull/461708/head))
Merge: [`9d6ddcf3c30126117730ca6a298962f160e2c129`](https://github.com/NixOS/nixpkgs/commit/9d6ddcf3c30126117730ca6a298962f160e2c129)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/19378847991

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openorienteering-mapper

---

Error logs: `x86_64-darwin`

openorienteering-mapper
<pre>[438/483] Building CXX object test/CMakeFiles/style_t.dir/style_t.cpp.o
[439/483] Building CXX object test/CMakeFiles/template_t.dir/template_t_autogen/mocs_compilation.cpp.o
[440/483] Building CXX object test/CMakeFiles/symbol_t.dir/symbol_t.cpp.o
[441/483] Building CXX object test/CMakeFiles/symbol_set_t.dir/symbol_set_t.cpp.o
[442/483] Building CXX object test/CMakeFiles/template_t.dir/template_t.cpp.o
[443/483] Building CXX object test/CMakeFiles/tools_t.dir/tools_t_autogen/mocs_compilation.cpp.o
[444/483] Building CXX object test/CMakeFiles/track_t.dir/track_t_autogen/mocs_compilation.cpp.o
[445/483] Building CXX object test/CMakeFiles/tools_t.dir/tools_t.cpp.o
[446/483] Building CXX object test/CMakeFiles/transform_t.dir/transform_t_autogen/mocs_compilation.cpp.o
[447/483] Building CXX object test/CMakeFiles/track_t.dir/track_t.cpp.o
[448/483] Building CXX object test/CMakeFiles/undo_manager_t.dir/undo_manager_t_autogen/mocs_compilation.cpp.o
[449/483] Building CXX object test/CMakeFiles/sensors_t.dir/sensors_t_autogen/mocs_compilation.cpp.o
[450/483] Building CXX object test/CMakeFiles/transform_t.dir/transform_t.cpp.o
[451/483] Linking CXX executable src/Mapper.app/Contents/MacOS/Mapper
FAILED: [code=127] src/Mapper.app/Contents/MacOS/Mapper
: &amp;&amp; /nix/store/byd2xnp55dlbhq1n4kkzhb4amplns3ic-clang-wrapper-21.1.2/bin/clang++ -O3 -DNDEBUG -arch x86_64 -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -Wl,-search_paths_first -Wl,-headerpad_max_install_names src/CMakeFiles/Mapper.dir/Mapper_autogen/mocs_compilation.cpp.o src/CMakeFiles/Mapper.dir/main.cpp.o -o src/Mapper.app/Contents/MacOS/Mapper  3rd-party/qtsingleapplication/libQtSingleApplication.a  src/libMapper_Common.a  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Network.5.15.18.dylib  src/gdal/mapper-gdal.a  src/libMapper_Common.a  src/gdal/mapper-gdal.a  /nix/store/ybwmkf48gzm698bl9n4k4x4i1i75izlp-Clipper-6.4.2/lib/libpolyclipping.dylib  /nix/store/v7xycyd4ql8hwjrcaj34ngs4rkd7zg3z-proj-9.7.0/lib/libproj.25.9.7.0.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  3rd-party/cove/libcove.a  3rd-party/cove/libcove-vectorizer.a  3rd-party/cove/libcove-potrace.a  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Concurrent.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  src/sensors/libmapper-sensors.a  src/sensors/libnmea_position_source.a  src/sensors/libpowershell_position_source.a  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/7vgsq2q59x0sqhzpamfgmdd5s4shnd5p-qtlocation-5.15.18/lib/libQt5Positioning.5.15.18.dylib  /nix/store/f4lczd1f6mmgcq4x62xl85976zzl1kxs-qtsensors-5.15.18/lib/libQt5Sensors.5.15.18.dylib  src/printsupport/libprintsupport.a  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5PrintSupport.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/khnkmgsw9vngi0s2rlar9i99lgp2i1im-zlib-1.3.1/lib/libz.dylib  src/libscaling-icon-engine.a  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Network.5.15.18.dylib  /nix/store/3fw8fsf6y2vzy2w9nlm007p7y3bc82x1-gdal-3.11.4/lib/libgdal.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/9lnc69p2brjgsw9vxwqcym5lb09dgqib-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib &amp;&amp; cd /nix/build/nix-7224-3059039337/source/build/src &amp;&amp; plutil -replace NSHighResolutionCapable -bool true /nix/build/nix-7224-3059039337/source/build/src/Mapper.app/Contents/Info.plist
sh: line 1: plutil: command not found
[452/483] Building CXX object test/CMakeFiles/undo_manager_t.dir/undo_manager_t.cpp.o
[453/483] Building CXX object test/CMakeFiles/sensors_t.dir/sensors_t.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openorienteering-mapper

---

Error logs: `aarch64-darwin`

openorienteering-mapper
<pre>[438/483] Building CXX object test/CMakeFiles/symbol_t.dir/symbol_t_autogen/mocs_compilation.cpp.o
[439/483] Building CXX object test/CMakeFiles/template_t.dir/template_t_autogen/mocs_compilation.cpp.o
[440/483] Building CXX object test/CMakeFiles/symbol_t.dir/symbol_t.cpp.o
[441/483] Building CXX object test/CMakeFiles/symbol_set_t.dir/symbol_set_t.cpp.o
[442/483] Building CXX object test/CMakeFiles/template_t.dir/template_t.cpp.o
[443/483] Building CXX object test/CMakeFiles/track_t.dir/track_t_autogen/mocs_compilation.cpp.o
[444/483] Building CXX object test/CMakeFiles/tools_t.dir/tools_t_autogen/mocs_compilation.cpp.o
[445/483] Building CXX object test/CMakeFiles/transform_t.dir/transform_t_autogen/mocs_compilation.cpp.o
[446/483] Building CXX object test/CMakeFiles/tools_t.dir/tools_t.cpp.o
[447/483] Building CXX object test/CMakeFiles/track_t.dir/track_t.cpp.o
[448/483] Building CXX object test/CMakeFiles/undo_manager_t.dir/undo_manager_t_autogen/mocs_compilation.cpp.o
[449/483] Building CXX object test/CMakeFiles/sensors_t.dir/sensors_t_autogen/mocs_compilation.cpp.o
[450/483] Building CXX object test/CMakeFiles/transform_t.dir/transform_t.cpp.o
[451/483] Linking CXX executable src/Mapper.app/Contents/MacOS/Mapper
FAILED: [code=127] src/Mapper.app/Contents/MacOS/Mapper
: &amp;&amp; /nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/clang++ -O3 -DNDEBUG -arch arm64 -isysroot /nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -Wl,-search_paths_first -Wl,-headerpad_max_install_names src/CMakeFiles/Mapper.dir/Mapper_autogen/mocs_compilation.cpp.o src/CMakeFiles/Mapper.dir/main.cpp.o -o src/Mapper.app/Contents/MacOS/Mapper  3rd-party/qtsingleapplication/libQtSingleApplication.a  src/libMapper_Common.a  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Network.5.15.18.dylib  src/gdal/mapper-gdal.a  src/libMapper_Common.a  src/gdal/mapper-gdal.a  /nix/store/60w18lr68513c0famq66a77ch4k0indw-Clipper-6.4.2/lib/libpolyclipping.dylib  /nix/store/n9rvbnp8ks911yslh7plmqgb2ar5ngih-proj-9.7.0/lib/libproj.25.9.7.0.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  3rd-party/cove/libcove.a  3rd-party/cove/libcove-vectorizer.a  3rd-party/cove/libcove-potrace.a  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Concurrent.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  src/sensors/libmapper-sensors.a  src/sensors/libnmea_position_source.a  src/sensors/libpowershell_position_source.a  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/ripj5d8pgcvqwsvcwrdm89fh888vb48j-qtlocation-5.15.18/lib/libQt5Positioning.5.15.18.dylib  /nix/store/rh8yy0kr76s9vp70vvzns24rzfajc0fs-qtsensors-5.15.18/lib/libQt5Sensors.5.15.18.dylib  src/printsupport/libprintsupport.a  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5PrintSupport.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/dfhfvi0kbz1arhr19zmjyzh4c3aih2fn-zlib-1.3.1/lib/libz.dylib  src/libscaling-icon-engine.a  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Network.5.15.18.dylib  /nix/store/m5mjz55lgi8hmw0yynvja65p5ddj50wc-gdal-3.11.4/lib/libgdal.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/l7iqln1d6gd2dk9p68wr459h6cqn6zq7-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib &amp;&amp; cd /nix/build/nix-17256-1459049783/source/build/src &amp;&amp; plutil -replace NSHighResolutionCapable -bool true /nix/build/nix-17256-1459049783/source/build/src/Mapper.app/Contents/Info.plist
sh: line 1: plutil: command not found
[452/483] Building CXX object test/CMakeFiles/undo_manager_t.dir/undo_manager_t.cpp.o
[453/483] Building CXX object test/CMakeFiles/sensors_t.dir/sensors_t.cpp.o
ninja: build stopped: subcommand failed.</pre>
