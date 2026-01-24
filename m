From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sat, 24 Jan 2026 19:51:50 +0000
Message-ID: <476455.c3795418624@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-3795418624
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476455`
Commit: `9258bc00b7094607f5d9c392c1ab95dd3924dc69`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- supercell-wx

  :white_check_mark: 3 packages built:

- tracy (tracy_0_13)
- tracy_0_11
- tracy_0_12

---

Error logs: `x86_64-linux`

supercell-wx
<pre> 4845 |       return __format::__do_vformat_to(std::move(__out), __fmt, __args, &__loc);
      |              ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/format:4845:39: note: there is 1 candidate
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/format:4678:5: note: candidate 1: 'template<class _Out, class _CharT, class _Context> _Out std::__format::__do_vformat_to(_Out, std::basic_string_view<_CharT>, const std::basic_format_args<_Context>&, const std::locale*)'
 4678 |     __do_vformat_to(_Out __out, basic_string_view<_CharT> __fmt,
      |     ^~~~~~~~~~~~~~~
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/format:4678:5: note: template argument deduction/substitution failed:
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/format:4845:39: note:   mismatched types 'const std::basic_format_args<_Context>' and 'int'
 4845 |       return __format::__do_vformat_to(std::move(__out), __fmt, __args, &__loc);
      |              ~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[48/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/awips/text_product_file.cpp.o
[49/777] Building CXX object external/CMakeFiles/qt6ct-common.dir/qt6ct/src/qt6ct-common/qt6ct.cpp.o
[50/777] Building CXX object external/CMakeFiles/imgui.dir/imgui-backend-qt/backends/imgui_impl_qt.cpp.o
[51/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/common/color_table.cpp.o
[52/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/common/products.cpp.o
[53/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui_draw.cpp.o
[54/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/awips/significance.cpp.o
[55/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui_demo.cpp.o
[56/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/awips/phenomenon.cpp.o
[57/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/actor/scheduler.cpp.o
[58/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/awips/ugc.cpp.o
[59/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/mbgl-core_autogen/mocs_compilation.cpp.o
[60/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/network/dir_list.cpp.o
[61/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/provider/aws_level2_data_provider.cpp.o
[62/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/provider/aws_nexrad_data_provider.cpp.o
[63/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/awips/text_product_message.cpp.o
[64/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui_widgets.cpp.o
[65/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/annotation/annotation_source.cpp.o
[66/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/provider/aws_level3_data_provider.cpp.o
[67/777] Building CXX object external/CMakeFiles/imgui.dir/imgui/imgui.cpp.o
[68/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/network/ntp_client.cpp.o
[69/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/provider/aws_level2_chunks_data_provider.cpp.o
[70/777] Building CXX object wxdata/CMakeFiles/wxdata.dir/source/scwx/provider/iem_api_provider.cpp.o
[71/777] Building CXX object external/maplibre-native-qt/src/core/MapLibreCore/CMakeFiles/mbgl-core.dir/src/mbgl/annotation/annotation_manager.cpp.o</pre>
