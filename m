From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openorienteering-mapper:_0.9.5_=E2=86=92_0.9.6?=
Date: Sat, 20 Dec 2025 22:41:23 +0000
Message-ID: <461708.c3678177351@nixpkgs.nixlore.dev>
In-Reply-To: <461708@nixpkgs.nixlore.dev>
References: <461708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461708#issuecomment-3678177351
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461708`
Commit: [`cec754020a025208d1928a71ee75ca450a7f1ebe`](https://github.com/NixOS/nixpkgs/commit/cec754020a025208d1928a71ee75ca450a7f1ebe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cec754020a025208d1928a71ee75ca450a7f1ebe..pull/461708/head))
Merge: [`4bc05ea50521f1264831ed344f2c10eb95f36cd8`](https://github.com/NixOS/nixpkgs/commit/4bc05ea50521f1264831ed344f2c10eb95f36cd8)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/20400893129

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openorienteering-mapper

---

Error logs: `x86_64-darwin`

openorienteering-mapper
<pre>[438/483] Building CXX object test/CMakeFiles/style_t.dir/style_t.cpp.o
[439/483] Building CXX object test/CMakeFiles/template_t.dir/template_t_autogen/mocs_compilation.cpp.o
[440/483] Building CXX object test/CMakeFiles/symbol_set_t.dir/symbol_set_t.cpp.o
[441/483] Building CXX object test/CMakeFiles/symbol_t.dir/symbol_t.cpp.o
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
FAILED: [code=1] src/Mapper.app/Contents/MacOS/Mapper
: &amp;&amp; /nix/store/fvj17s7clsf2n4rhyq0qqcrqhzybdqrz-clang-wrapper-21.1.2/bin/clang++ -O3 -DNDEBUG -arch x86_64 -isysroot /nix/store/wc7bjj6jfrjyaka0nv06w2sy3m5156ws-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -Wl,-search_paths_first -Wl,-headerpad_max_install_names src/CMakeFiles/Mapper.dir/Mapper_autogen/mocs_compilation.cpp.o src/CMakeFiles/Mapper.dir/main.cpp.o -o src/Mapper.app/Contents/MacOS/Mapper  3rd-party/qtsingleapplication/libQtSingleApplication.a  src/libMapper_Common.a  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Network.5.15.18.dylib  src/gdal/mapper-gdal.a  src/libMapper_Common.a  src/gdal/mapper-gdal.a  /nix/store/mllsmpa6yp5b27yj4jhv27pdrrrxwxb6-Clipper-6.4.2/lib/libpolyclipping.dylib  /nix/store/z767x9grdsyxpkrayj871cpjfp6vxzky-proj-9.7.1/lib/libproj.25.9.7.1.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  3rd-party/cove/libcove.a  3rd-party/cove/libcove-vectorizer.a  3rd-party/cove/libcove-potrace.a  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Concurrent.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  src/sensors/libmapper-sensors.a  src/sensors/libnmea_position_source.a  src/sensors/libpowershell_position_source.a  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/cx4hwm4rl8nl4fcnxr1gjlzx37fzvgpr-qtlocation-5.15.18/lib/libQt5Positioning.5.15.18.dylib  /nix/store/nqr41rlr8qh9fkrrsh3rmprcvy6y9x57-qtsensors-5.15.18/lib/libQt5Sensors.5.15.18.dylib  src/printsupport/libprintsupport.a  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5PrintSupport.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/25f0inan8kkj3j4zd6l14298lyp8cvjy-zlib-1.3.1/lib/libz.dylib  src/libscaling-icon-engine.a  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Network.5.15.18.dylib  /nix/store/7jrms0y9k9z06g8clmmsc842cpdnd086-gdal-3.12.0/lib/libgdal.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/09d32q8kyy2fjzxp97bicbhdbh44l38x-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib &amp;&amp; cd /nix/build/nix-14330-3215162966/source/build/src &amp;&amp; plutil -replace NSHighResolutionCapable -bool true Mapper.app/Contents/Info.plist
error: unable to write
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
<pre>[440/483] Building CXX object test/CMakeFiles/symbol_t.dir/symbol_t.cpp.o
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
[451/483] Building CXX object test/CMakeFiles/undo_manager_t.dir/undo_manager_t.cpp.o
[452/483] Linking CXX executable test/tst_qglobal
[453/483] Linking CXX executable src/Mapper.app/Contents/MacOS/Mapper
FAILED: [code=1] src/Mapper.app/Contents/MacOS/Mapper
: &amp;&amp; /nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/bin/clang++ -O3 -DNDEBUG -arch arm64 -isysroot /nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -Wl,-search_paths_first -Wl,-headerpad_max_install_names src/CMakeFiles/Mapper.dir/Mapper_autogen/mocs_compilation.cpp.o src/CMakeFiles/Mapper.dir/main.cpp.o -o src/Mapper.app/Contents/MacOS/Mapper  3rd-party/qtsingleapplication/libQtSingleApplication.a  src/libMapper_Common.a  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Network.5.15.18.dylib  src/gdal/mapper-gdal.a  src/libMapper_Common.a  src/gdal/mapper-gdal.a  /nix/store/5cxnz0ix2nks7k637xmw8mbakjrarnqn-Clipper-6.4.2/lib/libpolyclipping.dylib  /nix/store/2dffnk1ir776pvicc2vk54vgq7lpaca2-proj-9.7.1/lib/libproj.25.9.7.1.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  3rd-party/cove/libcove.a  3rd-party/cove/libcove-vectorizer.a  3rd-party/cove/libcove-potrace.a  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Concurrent.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  src/sensors/libmapper-sensors.a  src/sensors/libnmea_position_source.a  src/sensors/libpowershell_position_source.a  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/703jmcn0axl8lw5wab1ymyni9kgzx3p6-qtlocation-5.15.18/lib/libQt5Positioning.5.15.18.dylib  /nix/store/h06sp286blm72igba3c852lf8891xjrb-qtsensors-5.15.18/lib/libQt5Sensors.5.15.18.dylib  src/printsupport/libprintsupport.a  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5PrintSupport.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/2cmpxhlznqq6hw33lk47d2hv45hr2af7-zlib-1.3.1/lib/libz.dylib  src/libscaling-icon-engine.a  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Network.5.15.18.dylib  /nix/store/8ds1amz0qjkqz6ydapsp4q2xiai4pni8-gdal-3.12.0/lib/libgdal.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Widgets.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Gui.5.15.18.dylib  /nix/store/g57shrx8jga8jp4z34sk0i1jd9pvv46w-qtbase-5.15.18/lib/libQt5Core.5.15.18.dylib &amp;&amp; cd /nix/build/nix-72402-3697518498/source/build/src &amp;&amp; plutil -replace NSHighResolutionCapable -bool true Mapper.app/Contents/Info.plist
error: unable to write
[454/483] Linking CXX executable test/autosave_t
[455/483] Building CXX object test/CMakeFiles/sensors_t.dir/sensors_t.cpp.o
ninja: build stopped: subcommand failed.</pre>
