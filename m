From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frei0r & gavl: gate gavl to linux & add the cmake flag to disable
Date: Wed, 05 Aug 2026 07:47:09 +0000
Message-ID: <549406.c5189057171@nixpkgs.nixlore.dev>
In-Reply-To: <549406@nixpkgs.nixlore.dev>
References: <549406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549406#issuecomment-5189057171
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549406`
Commit: `bb5552f6f4627efcd97e127411f14b658e42c29f`

---
### `aarch64-darwin`

  :x: 22 packages failed to build:

- ffmpeg_4-full
- ffmpeg_6-full
- ffmpeg_7-full
- git-sim
- hikounomizu
- jellyfin
- jellyfin-ffmpeg
- kdePackages.mlt (qt6Packages.mlt)
- manim
- manim-slides
- python313Packages.gdsfactory
- python313Packages.manim
- python313Packages.manimgl
- python314Packages.manim
- python314Packages.manimgl
- stremio-service
- synfigstudio
- szurubooru.server
- tdarr
- tdarr-node
- tdarr-server
- tone

  :white_check_mark: 16 packages built:

- auto-editor
- ffmpeg-full (ffmpeg_8-full)
- frei0r
- mlt
- ocamlPackages.frei0r
- ocamlPackages_latest.frei0r
- printrun
- python313Packages.mlt
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pytmx
- python314Packages.mlt
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pytmx
- restream

---

Error logs: `aarch64-darwin`

ffmpeg_4-full
<pre>CC	libavcodec/g722enc.o
CC	libavcodec/g723_1.o
CC	libavcodec/g723_1_parser.o
CC	libavcodec/g723_1dec.o
CC	libavcodec/g723_1enc.o
CC	libavcodec/g726.o
CC	libavcodec/g729_parser.o
CC	libavcodec/g729dec.o
CC	libavcodec/g729postfilter.o
CC	libavcodec/gdv.o
CC	libavcodec/gif.o
CC	libavcodec/gif_parser.o
CC	libavcodec/gifdec.o
CC	libavcodec/golomb.o
CC	libavcodec/gsm_parser.o
CC	libavcodec/gsmdec.o
CC	libavcodec/gsmdec_data.o
CC	libavcodec/h261.o
CC	libavcodec/h261_parser.o
CC	libavcodec/h261data.o</pre>

ffmpeg_6-full
<pre>AS	libavcodec/aarch64/hpeldsp_neon.o
CC	libavcodec/aarch64/idctdsp_init_aarch64.o
AS	libavcodec/aarch64/idctdsp_neon.o
CC	libavcodec/aarch64/me_cmp_init_aarch64.o
AS	libavcodec/aarch64/me_cmp_neon.o
CC	libavcodec/aarch64/mpegaudiodsp_init.o
AS	libavcodec/aarch64/mpegaudiodsp_neon.o
CC	libavcodec/aarch64/opusdsp_init.o
AS	libavcodec/aarch64/opusdsp_neon.o
CC	libavcodec/aarch64/pixblockdsp_init_aarch64.o
AS	libavcodec/aarch64/pixblockdsp_neon.o
CC	libavcodec/aarch64/rv40dsp_init_aarch64.o
CC	libavcodec/aarch64/sbrdsp_init_aarch64.o
AS	libavcodec/aarch64/sbrdsp_neon.o
AS	libavcodec/aarch64/simple_idct_neon.o
CC	libavcodec/aarch64/synth_filter_init.o
AS	libavcodec/aarch64/synth_filter_neon.o
CC	libavcodec/aarch64/vc1dsp_init_aarch64.o
AS	libavcodec/aarch64/vc1dsp_neon.o
AS	libavcodec/aarch64/videodsp.o</pre>

ffmpeg_7-full
<pre>CC	libavformat/m4vdec.o
1 warning generated.
CC	libavformat/matroska.o
CC	libavformat/matroskadec.o
CC	libavformat/matroskaenc.o
CC	libavformat/mca.o
CC	libavformat/mccdec.o
CC	libavformat/md5proto.o
CC	libavformat/metadata.o
CC	libavformat/mgsts.o
CC	libavformat/microdvddec.o
CC	libavformat/microdvdenc.o
CC	libavformat/mj2kdec.o
libavformat/matroskadec.c:3175:40: warning: implicit conversion from &#x27;unsigned long long&#x27; to &#x27;double&#x27; changes value from 18446744073709551615 to 18446744073709551616 [-Wimplicit-const-int-float-conversion]
 3175 |                 if (default_duration &gt; UINT64_MAX || default_duration &lt; 0) {
      |                                      ~ ^~~~~~~~~~
/nix/store/p9aimg95gwb8gi47nm1pd4khj9v8qii3-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdint.h:110:27: note: expanded from macro &#x27;UINT64_MAX&#x27;
  110 | #define UINT64_MAX        18446744073709551615ULL
      |                           ^~~~~~~~~~~~~~~~~~~~~~~
</pre>

jellyfin-ffmpeg
<pre>/nix/store/p9aimg95gwb8gi47nm1pd4khj9v8qii3-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdint.h:94:26: note: expanded from macro &#x27;INT64_MAX&#x27;
   94 | #define INT64_MAX        9223372036854775807LL
      |                          ^~~~~~~~~~~~~~~~~~~~~
libavformat/fifo.c:695:82: CC	libavformat/fitsenc.o
warning: CC	libavformat/flac_picture.o
implicit conversion from &#x27;long long&#x27; to &#x27;double&#x27; changes value from 9223372036854775807 to 9223372036854775808 [-Wimplicit-const-int-float-conversion]
  694 |         {&quot;recovery_wait_time&quot;, &quot;Waiting time between recovery attempts&quot;, OFFSET(recovery_wait_time),
      |         ~
  695 |          AV_OPT_TYPE_DURATION, {.i64 = FIFO_DEFAULT_RECOVERY_WAIT_TIME_USEC}, 0, INT64_MAX, AV_OPT_FCC	libavformat/flacdec.o
LAG_ENCOCC	libavformat/flacenc.o
DING_PARAM},
      |                                                                                  ^~~~~~~~~
/nix/store/p9aimg95gwb8gi47nm1pd4khj9v8qii3-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdint.h:94:26: note: expanded from macro &#x27;INT64_MAX&#x27;
   94 | #define INT64_MAX        9223372036854775807LL
      |                          ^~~~~~~~~~~~~~~~~~~~~
CC	libavformat/flacenc_header.o
2 warnings generated.
CC	libavformat/flic.o
CC	libavformat/flvdec.o
CC	libavformat/flvenc.o</pre>

kdePackages.mlt
<pre>[ 94%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/thorvg/CMakeFiles/GlaxnimateThorVG.dir/thorvg_module.cpp.o
[ 94%] Built target GlaxnimateGzip_autogen
[ 94%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/gzip/CMakeFiles/GlaxnimateGzip.dir/GlaxnimateGzip_autogen/mocs_compilation.cpp.o
[ 94%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/gzip/CMakeFiles/GlaxnimateGzip.dir/svgz_format.cpp.o
[ 94%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/gzip/CMakeFiles/GlaxnimateGzip.dir/gzip_module.cpp.o
[ 94%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/gzip/CMakeFiles/GlaxnimateGzip.dir/tgs_format.cpp.o
[ 95%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/gzip/CMakeFiles/GlaxnimateGzip.dir/gzip.cpp.o
[ 95%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/gzip/CMakeFiles/GlaxnimateGzip.dir/gzip-zlib.cpp.o
[ 95%] Built target GlaxnimateExtraFormats_autogen
[ 95%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/extraformats/CMakeFiles/GlaxnimateExtraFormats.dir/GlaxnimateExtraFormats_autogen/mocs_compilation.cpp.o
[ 95%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/extraformats/CMakeFiles/GlaxnimateExtraFormats.dir/extraformats_module.cpp.o
[ 95%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/extraformats/CMakeFiles/GlaxnimateExtraFormats.dir/avd/avd_parser.cpp.o
[ 95%] Built target GlaxnimateThorVG
[ 95%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/extraformats/CMakeFiles/GlaxnimateExtraFormats.dir/avd/avd_format.cpp.o
[ 96%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/extraformats/CMakeFiles/GlaxnimateExtraFormats.dir/avd/avd_renderer.cpp.o
[ 96%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/extraformats/CMakeFiles/GlaxnimateExtraFormats.dir/aep/aep_format.cpp.o
[ 96%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/extraformats/CMakeFiles/GlaxnimateExtraFormats.dir/aep/aep_loader.cpp.o
[ 96%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/extraformats/CMakeFiles/GlaxnimateExtraFormats.dir/aep/string_decoder.cpp.o
[ 96%] Built target GlaxnimateGzip
[ 96%] Building CXX object src/modules/glaxnimate/glaxnimate/src/core/glaxnimate/module/extraformats/CMakeFiles/GlaxnimateExtraFormats.dir/aep/gradient_xml.cpp.o</pre>
