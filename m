From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stb: 0-unstable-2023-01-29 -> 0-unstable-2026-04-15
Date: Sat, 15 Aug 2026 18:39:38 +0000
Message-ID: <546521.c5303676446@nixpkgs.nixlore.dev>
In-Reply-To: <546521@nixpkgs.nixlore.dev>
References: <546521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546521#issuecomment-5303676446
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546521`
Commit: `089b84adf8423471f19a0207c211351ab472cbf8`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- brlcad
- starfox64recomp
- supercell-wx

  :white_check_mark: 25 packages built:

- bottles
- bottles-unwrapped
- eden
- gamescope
- gamescope-wsi
- geogram
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- hyperhdr
- imagelol
- imv
- lms
- nero-umu
- offpunk
- opengamepadui
- qoi
- shadps4
- shadps4-qtlauncher
- sm64tools
- stb
- timg
- xapp-thumbnailers

---

brlcad
<pre>  asked CMake to find a package configuration file provided by &quot;TinyGLTF&quot;,
  but CMake did not find one.

  Could not find a package configuration file provided by &quot;TinyGLTF&quot; with any
  of the following names:

    TinyGLTF.cps
    tinygltf.cps
    TinyGLTFConfig.cmake
    tinygltf-config.cmake

  Add the installation prefix of &quot;TinyGLTF&quot; to CMAKE_PREFIX_PATH or set
  &quot;TinyGLTF_DIR&quot; to a directory containing one of the above files.  If
  &quot;TinyGLTF&quot; provides a separate development package or SDK, be sure it has
  been installed.
Call Stack (most recent call first):
  src/libgcv/plugins/gltf/CMakeLists.txt:1 (BRLCAD_Find_Package)

-- Configuring incomplete, errors occurred!</pre>

supercell-wx
<pre>Skipping duplicate zone: VIZ001 St.Thomas...St. John.. and Adjacent Islands
Skipping duplicate zone: CAZ509 San Francisco Peninsula Coast
Processing states and territories file: /build/source/data/db/s_16ap26.dbf
Processing WFO file: /build/source/data/db/w_16ap26.dbf
[559/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/vector_arrow_data_packet.cpp.o
[560/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/wind_barb_data_packet.cpp.o
[561/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/text_and_special_symbol_packet.cpp.o
[562/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_reader.cpp.o
[563/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o
FAILED: [code=1] wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o
/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/g++ -DFMT_SHARED -DSPDLOG_COMPILED_LIB -DSPDLOG_FMT_EXTERNAL -DSPDLOG_SHARED_LIB -I/build/source/external/hsluv-c/src -I/build/source/wxdata/include -I/build/source/wxdata/source -I/build/source/external/units/include -isystem /nix/store/0h5bizxank017bq7674x0z7qhgs54dzq-libxml2-2.15.3-dev/include/libxml2 -Wno-error=deprecated-declarations -Wno-error=free-nonheap-object -Wno-error=maybe-uninitialized -Wno-error=restrict -Wno-error=stringop-overflow -DQT_NO_USE_NODISCARD_FILE_OPEN -DBOOST_ALL_NO_LIB -O3 -DNDEBUG -std=c++20 -Wall -Wextra -Wpedantic -Werror -Wno-maybe-uninitialized -g -MD -MT wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o -MF wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o.d -o wxdata/CMakeFiles/wxdata.dir/source/scwx/zip/zip_stream_writer.cpp.o -c /build/source/wxdata/source/scwx/zip/zip_stream_writer.cpp
/build/source/wxdata/source/scwx/zip/zip_stream_writer.cpp: In member function &#x27;bool scwx::zip::ZipStreamWriter::Impl::AddFile(const std::string&amp;, const T&amp;, zip_flags_t)&#x27;:
/build/source/wxdata/source/scwx/zip/zip_stream_writer.cpp:370:9: error: &#x27;memcpy&#x27; is not a member of &#x27;std&#x27;; did you mean &#x27;wmemcpy&#x27;? [-Wtemplate-body]
  370 |    std::memcpy(buffer, content.data(), content.size());
      |         ^~~~~~
      |         wmemcpy
[564/823] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/wsr88d/rpg/storm_tracking_information_message.cpp.o
[565/823] Building CXX object external/date/CMakeFiles/date-tz.dir/src/tz.cpp.o
[566/823] Automatic MOC and UIC for target scwx-qt
ninja: build stopped: subcommand failed.</pre>
