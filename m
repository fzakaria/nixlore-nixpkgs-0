From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghostty
Date: Mon, 22 Sep 2025 20:39:49 +0000
Message-ID: <445326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445326
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Build the ghostty package
- See failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307644071

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/5pvfykyxqfc17r706ppx6lxdwny1k0k8-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
zig build flags: -Dcpu=baseline -Doptimize=ReleaseFast --color off --system /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0 -Dversion-string=1.2.0 -fsys=glslang --search-prefix /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0
NO_COLOR=1 pkg-config --variable=targets gtk4 
msgfmt -o - /build/source/po/it_IT.UTF-8.po 
msgfmt -o - /build/source/po/es_AR.UTF-8.po 
msgfmt -o - /build/source/po/pt_BR.UTF-8.po 
msgfmt -o - /build/source/po/he_IL.UTF-8.po 
msgfmt -o - /build/source/po/zh_CN.UTF-8.po 
msgfmt -o - /build/source/po/ga_IE.UTF-8.po 
msgfmt -o - /build/source/po/ru_RU.UTF-8.po 
msgfmt -o - /build/source/po/id_ID.UTF-8.po 
msgfmt -o - /build/source/po/bg_BG.UTF-8.po 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -ODebug -Mroot=/nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/wayland-0.4.0-dev-lQa1kjfIAQCmhhQu3xF0KH-94-TzeMXOqfnP0-Dg6Wyy/src/scanner.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name zig-wayland-scanner -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
msgfmt -o - /build/source/po/nl_NL.UTF-8.po 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-lib -cflags -Wno-builtin-macro-redefined -D__DATE__="redacted" -D__TIMESTAMP__="redacted" -D__TIME__="redacted" -fmerge-all-constants -Wall -Wextra -Wconversion -Wsign-conversion -Wvla -Wnon-virtual-dtor -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wfor-loop-analysis -Wgnu-redeclared-enum -Winfinite-recursion -Wself-assign -Wstring-conversion -Wtautological-overlap-compare -Wthread-safety-analysis -Wundefined-func-template -fno-cxx-exceptions -fno-slp-vectorize -fno-vectorize -fmath-errno -fno-exceptions -- /build/source/pkg/highway/bridge.cpp -cflags -Wno-builtin-macro-redefined -D__DATE__="redacted" -D__TIMESTAMP__="redacted" -D__TIME__="redacted" -fmerge-all-constants -Wall -Wextra -Wconversion -Wsign-conversion -Wvla -Wnon-virtual-dtor -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wfor-loop-analysis -Wgnu-redeclared-enum -Winfinite-recursion -Wself-assign -Wstring-conversion -Wtautological-overlap-compare -Wthread-safety-analysis -Wundefined-func-template -fno-cxx-exceptions -fno-slp-vectorize -fno-vectorize -fmath-errno -fno-exceptions -- /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE/hwy/abort.cc /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE/hwy/aligned_allocator.cc /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE/hwy/nanobenchmark.cc /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE/hwy/per_target.cc /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE/hwy/print.cc /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE/hwy/targets.cc /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE/hwy/timer.cc -OReleaseFast -target native-native -mcpu baseline -I /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE -Mroot -lc++ --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name highway -static -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
mkdir -p /build/source/zig-out/share/terminfo 
tail -n +2 
tail -n +2 
msgfmt -o - /build/source/po/uk_UA.UTF-8.po 
tail -n +2 
msgfmt -o - /build/source/po/tr_TR.UTF-8.po 
msgfmt -o - /build/source/po/fr_FR.UTF-8.po 
msgfmt -o - /build/source/po/es_BO.UTF-8.po 
msgfmt -o - /build/source/po/nb_NO.UTF-8.po 
tail -n +2 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -ODebug -Mroot=/nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/zg-0.13.4-AAAAAGiZ7QLz4pvECFa_wG4O4TP4FLABHHbemH2KakWM/codegen/gbp.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name gbp -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
NO_COLOR=1 pkg-config --list-all 
NO_COLOR=1 pkg-config --list-all 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-lib /build/source/pkg/utfcpp/empty.cc -OReleaseFast -target native-native -mcpu baseline -I /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAHffAgDU0YQmynL8K35WzkcnMUmBVQHQ0jlcKpjH -Mroot -lc++ --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name utfcpp -static -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
msgfmt -o - /build/source/po/mk_MK.UTF-8.po 
msgfmt -o - /build/source/po/ja_JP.UTF-8.po 
msgfmt -o - /build/source/po/ca_ES.UTF-8.po 
msgfmt -o - /build/source/po/de_DE.UTF-8.po 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-lib -cflags -DSIMDUTF_IMPLEMENTATION_ICELAKE=0 -- /build/source/pkg/simdutf/vendor/simdutf.cpp -OReleaseFast -target native-native -mcpu baseline -I /build/source/pkg/simdutf/vendor -Mroot -lc++ --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name simdutf -static -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
msgfmt -o - /build/source/po/pl_PL.UTF-8.po 
tic -x -o /build/source/.zig-cache/o/15821a395a251f06c3518f41afe91027/terminfo /build/source/.zig-cache/o/f82fd9b20d9dba08826b6248a7d46343/ghostty.terminfo 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -fno-strip -fno-omit-frame-pointer -funwind-tables --dep ziglyph -Mroot=/build/source/src/unicode/symbols.zig -Mziglyph=/nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/ziglyph-0.11.2-AAAAAHPtHwB4Mbzn1KvOV7Wpjo82NYEc_v0WC8oCLrkf/src/ziglyph.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name symbols-unigen -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
msgfmt -o - /build/source/po/hu_HU.UTF-8.po 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-lib -cflags -DSPIRV_CROSS_C_API_GLSL=1 -DSPIRV_CROSS_C_API_MSL=1 -fno-sanitize=undefined -fno-sanitize-trap=undefined -- /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AANb6pwD7O1WG6L5nvD_rNMvnSc9Cpg1ijSlTYywv/spirv_cross.cpp /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AANb6pwD7O1WG6L5nvD_rNMvnSc9Cpg1ijSlTYywv/spirv_parser.cpp /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AANb6pwD7O1WG6L5nvD_rNMvnSc9Cpg1ijSlTYywv/spirv_cross_parsed_ir.cpp /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AANb6pwD7O1WG6L5nvD_rNMvnSc9Cpg1ijSlTYywv/spirv_cfg.cpp /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AANb6pwD7O1WG6L5nvD_rNMvnSc9Cpg1ijSlTYywv/spirv_cross_c.cpp /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AANb6pwD7O1WG6L5nvD_rNMvnSc9Cpg1ijSlTYywv/spirv_glsl.cpp /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AANb6pwD7O1WG6L5nvD_rNMvnSc9Cpg1ijSlTYywv/spirv_msl.cpp -OReleaseFast -target native-native -mcpu baseline -Mroot -lc++ -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name spirv_cross -static -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -ODebug --dep options -Mroot=/nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/zg-0.13.4-AAAAAGiZ7QLz4pvECFa_wG4O4TP4FLABHHbemH2KakWM/codegen/dwp.zig -Moptions=/build/source/.zig-cache/c/2532ddcadf7c68fc966b54d1dc6cf63d/options.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name dwp -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
msgfmt -o - /build/source/po/ko_KR.UTF-8.po 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -fno-strip -fno-omit-frame-pointer -funwind-tables -Mroot=/build/source/src/build/framegen/main.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name framegen -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -fno-strip -fno-omit-frame-pointer -funwind-tables --dep ziglyph -Mroot=/build/source/src/unicode/props.zig -Mziglyph=/nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/ziglyph-0.11.2-AAAAAHPtHwB4Mbzn1KvOV7Wpjo82NYEc_v0WC8oCLrkf/src/ziglyph.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name props-unigen -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -ODebug -Mroot=/build/source/src/apprt/gtk/build/gresource.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name generate_gresource_xml -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -fno-strip -fno-omit-frame-pointer -funwind-tables --dep build_options -Mroot=/build/source/src/helpgen.zig -Mbuild_options=/build/source/.zig-cache/c/5335936efc836f2e8b50ce2c793562e7/options.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name helpgen -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
cp -R /build/source/.zig-cache/o/15821a395a251f06c3518f41afe91027/terminfo /build/source/zig-out/share 
NO_COLOR=1 pkg-config gtk4 --cflags --libs 
NO_COLOR=1 pkg-config freetype2 --cflags --libs 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-lib -I/nix/store/l0giy21i8c3acqsp2y678h5x4m95v7l0-freetype-2.13.3-dev/include/freetype2 -L/nix/store/95gvjj2dq0fn7x95zppnkpbril4djmnn-freetype-2.13.3/lib -lfreetype -cflags -DCIMGUI_FREETYPE=1 -DIMGUI_USE_WCHAR32=1 -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS=1 -DIMGUI_IMPL_API=extern        "C" -- /build/source/pkg/cimgui/vendor/cimgui.cpp -cflags -DCIMGUI_FREETYPE=1 -DIMGUI_USE_WCHAR32=1 -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS=1 -DIMGUI_IMPL_API=extern        "C" -- /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAH0GaQC8a52s6vfIxg88OZgFgEW6DFxfSK4lX_l3/imgui.cpp -cflags -DCIMGUI_FREETYPE=1 -DIMGUI_USE_WCHAR32=1 -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS=1 -DIMGUI_IMPL_API=extern        "C" -- /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAH0GaQC8a52s6vfIxg88OZgFgEW6DFxfSK4lX_l3/imgui_draw.cpp -cflags -DCIMGUI_FREETYPE=1 -DIMGUI_USE_WCHAR32=1 -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS=1 -DIMGUI_IMPL_API=extern   "C" -- /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAH0GaQC8a52s6vfIxg88OZgFgEW6DFxfSK4lX_l3/imgui_demo.cpp -cflags -DCIMGUI_FREETYPE=1 -DIMGUI_USE_WCHAR32=1 -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS=1 -DIMGUI_IMPL_API=extern   "C" -- /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAH0GaQC8a52s6vfIxg88OZgFgEW6DFxfSK4lX_l3/imgui_widgets.cpp -cflags -DCIMGUI_FREETYPE=1 -DIMGUI_USE_WCHAR32=1 -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS=1 -DIMGUI_IMPL_API=extern        "C" -- /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAH0GaQC8a52s6vfIxg88OZgFgEW6DFxfSK4lX_l3/imgui_tables.cpp -cflags -DCIMGUI_FREETYPE=1 -DIMGUI_USE_WCHAR32=1 -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS=1 -DIMGUI_IMPL_API=extern "C" -- /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAH0GaQC8a52s6vfIxg88OZgFgEW6DFxfSK4lX_l3/misc/freetype/imgui_freetype.cpp -cflags -DCIMGUI_FREETYPE=1 -DIMGUI_USE_WCHAR32=1 -DIMGUI_DISABLE_OBSOLETE_FUNCTIONS=1 -DIMGUI_IMPL_API=extern "C" -- /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAH0GaQC8a52s6vfIxg88OZgFgEW6DFxfSK4lX_l3/backends/imgui_impl_opengl3.cpp -OReleaseFast -target native-native -mcpu baseline -I /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAH0GaQC8a52s6vfIxg88OZgFgEW6DFxfSK4lX_l3 -Mroot -lc++ -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name cimgui -static -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
NO_COLOR=1 pkg-config libadwaita-1 --cflags --libs 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -search_dylibs_first -I/nix/store/qw775vf7aqiyix3hrz7afmlm9g6bdmvf-glib-2.84.4-dev/include -I/nix/store/qw775vf7aqiyix3hrz7afmlm9g6bdmvf-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/glib-2.0/include -I/nix/store/grwmghjhc6cjz6pzds4z7f5yrmxpawri-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/d7i09anhjnmavn42210ai7ash9dyrcqf-cairo-1.18.4-dev/include/cairo -I/nix/store/l0giy21i8c3acqsp2y678h5x4m95v7l0-freetype-2.13.3-dev/include/freetype2 -I/nix/store/l0giy21i8c3acqsp2y678h5x4m95v7l0-freetype-2.13.3-dev/include -I/nix/store/jyg06bmr9j54yv22s69hrl6hp7m4qmfj-gtk4-4.18.6-dev/include/gtk-4.0 -I/nix/store/d26kbwsl7sqxy9mlin98q1yr158n6lc6-graphene-1.10.8-dev/include/graphene-1.0 -I/nix/store/hs8xq620pv7znnrnlszmq7iw6bix6606-graphene-1.10.8/lib/graphene-1.0/include -I/nix/store/c2nmrh02fwlk1hklc36swf5b87ag2573-pango-1.56.3-dev/include/pango-1.0 -I/nix/store/p8nav9w75fvlfy58rd936bvvhgi39n93-harfbuzz-11.2.1-dev/include/harfbuzz -I/nix/store/kqr3scfsa4gcizp8c5852x8dq1b2mbd6-vulkan-headers-1.4.321.0/include -L/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib -L/nix/store/ym535kzfflwz7zhafjs3q9ydrcnng7di-gdk-pixbuf-2.42.12/lib -L/nix/store/qqp9905idvzszhmkgnd468nbx3ydnk5s-cairo-1.18.4/lib -L/nix/store/nf5bjpi1ic5swcgv5rq69rhgfcrqj4f1-gtk4-4.18.6/lib -L/nix/store/hs8xq620pv7znnrnlszmq7iw6bix6606-graphene-1.10.8/lib -L/nix/store/vc37li5p9cmqx5zfhlm6sxmli6qbc346-pango-1.56.3/lib -L/nix/store/j1ymhj0igpi1vyyhh3ylzrggl0pz6qqv-harfbuzz-11.2.1/lib -L/nix/store/wzngf2vhv7bhy3zqmq1716lgr7p1cwiq-vulkan-loader-1.4.321.0/lib -lgtk-4 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -lgdk_pixbuf-2.0 -lcairo-gobject -lcairo -lvulkan -lgraphene-1.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -I/nix/store/qw775vf7aqiyix3hrz7afmlm9g6bdmvf-glib-2.84.4-dev/include -I/nix/store/qw775vf7aqiyix3hrz7afmlm9g6bdmvf-glib-2.84.4-dev/include/glib-2.0 -I/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib/glib-2.0/include -I/nix/store/grwmghjhc6cjz6pzds4z7f5yrmxpawri-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/d7i09anhjnmavn42210ai7ash9dyrcqf-cairo-1.18.4-dev/include/cairo -I/nix/store/l0giy21i8c3acqsp2y678h5x4m95v7l0-freetype-2.13.3-dev/include/freetype2 -I/nix/store/l0giy21i8c3acqsp2y678h5x4m95v7l0-freetype-2.13.3-dev/include -I/nix/store/jyg06bmr9j54yv22s69hrl6hp7m4qmfj-gtk4-4.18.6-dev/include/gtk-4.0 -I/nix/store/d26kbwsl7sqxy9mlin98q1yr158n6lc6-graphene-1.10.8-dev/include/graphene-1.0 -I/nix/store/hs8xq620pv7znnrnlszmq7iw6bix6606-graphene-1.10.8/lib/graphene-1.0/include -I/nix/store/c2nmrh02fwlk1hklc36swf5b87ag2573-pango-1.56.3-dev/include/pango-1.0 -I/nix/store/p8nav9w75fvlfy58rd936bvvhgi39n93-harfbuzz-11.2.1-dev/include/harfbuzz -I/nix/store/kqr3scfsa4gcizp8c5852x8dq1b2mbd6-vulkan-headers-1.4.321.0/include -I/nix/store/djpj50my91grjpcmlqqnzaswja554gs4-libadwaita-1.7.6-dev/include/libadwaita-1 -L/nix/store/qfm3kqdbpd289nnmdhd4dis4svd2nzwv-glib-2.84.4/lib -L/nix/store/ym535kzfflwz7zhafjs3q9ydrcnng7di-gdk-pixbuf-2.42.12/lib -L/nix/store/qqp9905idvzszhmkgnd468nbx3ydnk5s-cairo-1.18.4/lib -L/nix/store/nf5bjpi1ic5swcgv5rq69rhgfcrqj4f1-gtk4-4.18.6/lib -L/nix/store/hs8xq620pv7znnrnlszmq7iw6bix6606-graphene-1.10.8/lib -L/nix/store/vc37li5p9cmqx5zfhlm6sxmli6qbc346-pango-1.56.3/lib -L/nix/store/j1ymhj0igpi1vyyhh3ylzrggl0pz6qqv-harfbuzz-11.2.1/lib -L/nix/store/wzngf2vhv7bhy3zqmq1716lgr7p1cwiq-vulkan-loader-1.4.321.0/lib -L/nix/store/wb7icc6mcfns22r9pk7psmr25s02c0lq-libadwaita-1.7.6/lib -ladwaita-1 -lgtk-4 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -lgdk_pixbuf-2.0 -lcairo-gobject -lcairo -lvulkan -lgraphene-1.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -ODebug -Mroot=/build/source/src/apprt/gtk/build/blueprint.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name gtk_blueprint_compiler -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
/build/source/.zig-cache/o/f14e68a3647d922d0f92b88d3a1da4f7/dwp /build/source/.zig-cache/o/1a450b6b3116c2443eacc8141e8090b3/dwp.bin.z 
/build/source/.zig-cache/o/cfb357d362dfab9046b86fb34131d41d/gbp /build/source/.zig-cache/o/582a81a3fa0f06d90d88112fb3a9bf4a/gbp.bin.z 
/build/source/.zig-cache/o/282a444594cef68e7ee9ecc692fd4e6d/zig-wayland-scanner -o /build/source/.zig-cache/o/7aa0e55798354adffb0214203f27e17e/wayland.zig -i /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAKrHGAAs2shYq8UkE6bGcR1QJtLTyOE_lcosMn6t/protocol/wayland.xml -i /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAKYZBAB-CFHBKs3u4JkeiT4BMvyHu3Y5aaWF3Bbs/src/protocols/blur.xml -i /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAKYZBAB-CFHBKs3u4JkeiT4BMvyHu3Y5aaWF3Bbs/src/protocols/server-decoration.xml -i /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAKYZBAB-CFHBKs3u4JkeiT4BMvyHu3Y5aaWF3Bbs/src/protocols/slide.xml -i /nix/store/p1aazj0q2chgx4rqimyd3213y1ryzzri-ghostty-cache-1.2.0/N-V-__8AAKw-DAAaV8bOAAGqA0-oD7o-HNIlPFYKRXSPT03S/staging/xdg-activation/xdg-activation-v1.xml -g wl_compositor 1 -g org_kde_kwin_blur_manager 1 -g org_kde_kwin_server_decoration_manager 1 -g org_kde_kwin_slide_manager 1 -g xdg_activation_v1 1 
/build/source/.zig-cache/o/be38ad8020918584762db8c4317fcd90/symbols-unigen 
/build/source/.zig-cache/o/57c56903810cf3354789b7f4392b1a20/props-unigen 
/build/source/.zig-cache/o/bd7e85580cffdfa70c4fa0038c9515f1/framegen /build/source/.zig-cache/o/1123eac3fea3f18b4950c53fa195b7f7/framedata.compressed 
/build/source/.zig-cache/o/a0af9c3cffaee1fc1db7379a19ecfbaa/helpgen 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -fno-strip -fno-omit-frame-pointer -funwind-tables --dep help_strings --dep build_options -Mroot=/build/source/src/main.zig -Mhelp_strings=/build/source/.zig-cache/o/652311d2a87005df7cbdc263bda04e67/stdout -Mbuild_options=/build/source/.zig-cache/c/3a2d2906de02eb6aceaa404329f11f3b/options.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name mdgen_ghostty_5 -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe -fno-strip -fno-omit-frame-pointer -funwind-tables --dep help_strings --dep build_options -Mroot=/build/source/src/main.zig -Mhelp_strings=/build/source/.zig-cache/o/652311d2a87005df7cbdc263bda04e67/stdout -Mbuild_options=/build/source/.zig-cache/c/702ba6f10a825269dc870d28d956924d/options.zig --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.PzhFydTZ1s --name mdgen_ghostty_1 -L /nix/store/cyjg0acqk1nr186a5p6sqzfgbsyzp9zg-glslang-15.4.0/lib --zig-lib-dir /nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/lib/zig/ --listen=- 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 5 /build/source/.zig-cache/o/5641279781ebf10983b9a6419080ca4c/1.5/split-tree-split.ui /build/source/src/apprt/gtk/ui/1.5/split-tree-split.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 3 /build/source/.zig-cache/o/c5745458f43f4f1b31d4373243f99489/1.3/debug-warning.ui /build/source/src/apprt/gtk/ui/1.3/debug-warning.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 5 /build/source/.zig-cache/o/6f9a01c643ed933b2c68c921025e7fa8/1.5/inspector-window.ui /build/source/src/apprt/gtk/ui/1.5/inspector-window.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 2 /build/source/.zig-cache/o/d540f4ef0e063d5bd1085ce73ca62ad0/1.2/debug-warning.ui /build/source/src/apprt/gtk/ui/1.2/debug-warning.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 5 /build/source/.zig-cache/o/887bdb3a788a2619ef9865257fd55cae/1.5/tab.ui /build/source/src/apprt/gtk/ui/1.5/tab.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 5 /build/source/.zig-cache/o/36c4de57af9818723687beb86c94cac7/1.5/split-tree.ui /build/source/src/apprt/gtk/ui/1.5/split-tree.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 2 /build/source/.zig-cache/o/7725bc8dbb2421a854f524d5160d3c4c/1.2/config-errors-dialog.ui /build/source/src/apprt/gtk/ui/1.2/config-errors-dialog.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 0 /build/source/.zig-cache/o/375ab968ef4dc4dab0868b013b7c7573/1.0/clipboard-confirmation-dialog.ui /build/source/src/apprt/gtk/ui/1.0/clipboard-confirmation-dialog.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 5 /build/source/.zig-cache/o/1b3fc57a76d6a15abbcec9cc148b68c0/1.5/inspector-widget.ui /build/source/src/apprt/gtk/ui/1.5/inspector-widget.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 4 /build/source/.zig-cache/o/9bc3cf8b4ad50fb24c76788de9f76e3b/1.4/clipboard-confirmation-dialog.ui /build/source/src/apprt/gtk/ui/1.4/clipboard-confirmation-dialog.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 5 /build/source/.zig-cache/o/ce1fb76c7f12149b6fc2290e6d4fe0e4/1.5/surface-title-dialog.ui /build/source/src/apprt/gtk/ui/1.5/surface-title-dialog.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 2 /build/source/.zig-cache/o/3d14d7e37c290ef3ead3eb8e9391ef98/1.2/resize-overlay.ui /build/source/src/apprt/gtk/ui/1.2/resize-overlay.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 5 /build/source/.zig-cache/o/df019c44e55aa65c78b0bc25c6e44715/1.5/command-palette.ui /build/source/src/apprt/gtk/ui/1.5/command-palette.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 5 /build/source/.zig-cache/o/e8e8cb999fecb62e10609954778f3a87/1.5/window.ui /build/source/src/apprt/gtk/ui/1.5/window.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 2 /build/source/.zig-cache/o/f2eeb5969e73bee1caf22e287ec361f0/1.2/surface.ui /build/source/src/apprt/gtk/ui/1.2/surface.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 2 /build/source/.zig-cache/o/70318ff8c2ebfbf699caef2b63adde9a/1.2/close-confirmation-dialog.ui /build/source/src/apprt/gtk/ui/1.2/close-confirmation-dialog.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 3 /build/source/.zig-cache/o/2b940db0af79b373a10e169a530d4e28/1.3/surface-child-exited.ui /build/source/src/apprt/gtk/ui/1.3/surface-child-exited.blp 
/build/source/.zig-cache/o/978660f33712763441903054d090c3e8/gtk_blueprint_compiler 1 5 /build/source/.zig-cache/o/3e91ac9ecac7da02b029b3f0f0ee8817/1.5/imgui-widget.ui /build/source/src/apprt/gtk/ui/1.5/imgui-widget.blp 
/build/source/.zig-cache/o/7e7a644e8cfea7481f2c14e4e52ddd14/generate_gresource_xml /build/source/.zig-cache/o/375ab968ef4dc4dab0868b013b7c7573/1.0/clipboard-confirmation-dialog.ui /build/source/.zig-cache/o/9bc3cf8b4ad50fb24c76788de9f76e3b/1.4/clipboard-confirmation-dialog.ui /build/source/.zig-cache/o/70318ff8c2ebfbf699caef2b63adde9a/1.2/close-confirmation-dialog.ui /build/source/.zig-cache/o/7725bc8dbb2421a854f524d5160d3c4c/1.2/config-errors-dialog.ui /build/source/.zig-cache/o/d540f4ef0e063d5bd1085ce73ca62ad0/1.2/debug-warning.ui /build/source/.zig-cache/o/c5745458f43f4f1b31d4373243f99489/1.3/debug-warning.ui /build/source/.zig-cache/o/3e91ac9ecac7da02b029b3f0f0ee8817/1.5/imgui-widget.ui /build/source/.zig-cache/o/1b3fc57a76d6a15abbcec9cc148b68c0/1.5/inspector-widget.ui /build/source/.zig-cache/o/6f9a01c643ed933b2c68c921025e7fa8/1.5/inspector-window.ui /build/source/.zig-cache/o/3d14d7e37c290ef3ead3eb8e9391ef98/1.2/resize-overlay.ui /build/source/.zig-cache/o/36c4de57af9818723687beb86c94cac7/1.5/split-tree.ui /build/source/.zig-cache/o/5641279781ebf10983b9a6419080ca4c/1.5/split-tree-split.ui /build/source/.zig-cache/o/f2eeb5969e73bee1caf22e287ec361f0/1.2/surface.ui /build/source/.zig-cache/o/ce1fb76c7f12149b6fc2290e6d4fe0e4/1.5/surface-title-dialog.ui /build/source/.zig-cache/o/2b940db0af79b373a10e169a530d4e28/1.3/surface-child-exited.ui /build/source/.zig-cache/o/887bdb3a788a2619ef9865257fd55cae/1.5/tab.ui /build/source/.zig-cache/o/e8e8cb999fecb62e10609954778f3a87/1.5/window.ui /build/source/.zig-cache/o/df019c44e55aa65c78b0bc25c6e44715/1.5/command-palette.ui 
glib-compile-resources --c-name ghostty --generate-header --target /build/source/.zig-cache/o/dd250e646d86fe7aaac3b1ae3d0a44b2/ghostty_resources.h /build/source/.zig-cache/o/95345d1821694571a7579529ea97dc81/stdout 
glib-compile-resources --c-name ghostty --generate-source --target /build/source/.zig-cache/o/afea4f05de201fb6a75ad2ce85cbbd71/ghostty_resources.c /build/source/.zig-cache/o/95345d1821694571a7579529ea97dc81/stdout 
install
+- install ghostty
   +- zig build-exe ghostty ReleaseFast native-native
      +- run glib-compile-resources (ghostty_resources.h) stderr
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
install
+- install ghostty
   +- zig build-exe ghostty ReleaseFast native-native
      +- run glib-compile-resources (ghostty_resources.c) stderr
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
/build/source/.zig-cache/o/cba1ac8a46732bef3565f9eab83b6751/mdgen_ghostty_1 
pandoc --standalone --from markdown --to man /build/source/.zig-cache/o/c1a727cca06d9be605e24f16207cee4b/stdout 
pandoc --standalone --from markdown --to html /build/source/.zig-cache/o/c1a727cca06d9be605e24f16207cee4b/stdout 
/build/source/.zig-cache/o/f13e2251f6a3abd9d258ac2053415f74/mdgen_ghostty_5 
pandoc --standalone --from markdown --to html /build/source/.zig-cache/o/cb35e9050a1496746949e6561e7b6e8a/stdout 
pandoc --standalone --from markdown --to man /build/source/.zig-cache/o/cb35e9050a1496746949e6561e7b6e8a/stdout 
NO_COLOR=1 pkg-config bzip2 --cflags --libs 
NO_COLOR=1 pkg-config freetype2 --cflags --libs 
NO_COLOR=1 pkg-config harfbuzz --cflags --libs 
NO_COLOR=1 pkg-config fontconfig --cflags --libs 
NO_COLOR=1 pkg-config oniguruma --cflags --libs 
NO_COLOR=1 pkg-config gtk4 --cflags --libs 
NO_COLOR=1 pkg-config libadwaita-1 --cflags --libs 
NO_COLOR=1 pkg-config x11 --cflags --libs 
NO_COLOR=1 pkg-config gtk4-layer-shell-0 --cflags --libs 
NO_COLOR=1 pkg-config wayland-client --cflags --libs 
NO_COLOR=1 pkg-config gio-2.0 --cflags --libs 
NO_COLOR=1 pkg-config gio-unix-2.0 --cflags --libs 
NO_COLOR=1 pkg-config glib-2.0 --cflags --libs 
NO_COLOR=1 pkg-config gobject-2.0 --cflags --libs 
NO_COLOR=1 pkg-config gtk4-x11 --cflags --libs 
NO_COLOR=1 pkg-config gtk4-wayland --cflags --libs 
NO_COLOR=1 pkg-config graphene-gobject-1.0 --cflags --libs 
NO_COLOR=1 pkg-config cairo-gobject --cflags --libs 
NO_COLOR=1 pkg-config pangocairo --cflags --libs 
NO_COLOR=1 pkg-config pango --cflags --libs 
NO_COLOR=1 pkg-config harfbuzz-gobject --cflags --libs 
NO_COLOR=1 pkg-config gmodule-2.0 --cflags --libs 
NO_COLOR=1 pkg-config gdk-pixbuf-2.0 --cflags --libs 
/nix/store/7sh77qdzh69644yw7i7s38iihci042q1-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/52a58027bf956c6dd20ff1a2383cdb0834f81dd233fb7c4d8e5b9aa83ca8eb79 
install
+- install ghostty
   +- zig build-exe ghostty ReleaseFast native-native failure
```

### Additional context

I first noticed this failure when trying to build on my machine. I don't think I got precisely the same log output—notably, on my machine the build kept retrying to no avail. However, the output looks very similar and I'm thus led to believe it's the same problem.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250913.c23193b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lvwgkdy9nrki8qcrdsqnpfrk7562m1dc-source`

### Notify maintainers

@jcollie @pluiedev @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445326
