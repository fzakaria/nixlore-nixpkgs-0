From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi: 21.2 -> 22.0
Date: Wed, 25 Nov 2026 09:28:43 +0000
Message-ID: <592915.c7158385476@nixpkgs.nixlore.dev>
In-Reply-To: <592915@nixpkgs.nixlore.dev>
References: <592915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592915#issuecomment-7158385476
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592915`
Commit: `b8f5f3df3e58d431b9f9006ca5d1cc6c2eeb8992`

---
### `x86_64-linux`

  ❌ 28 packages failed to build:

- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-adaptive
- kodiPackages.iagl
- kodiPackages.invidious
- kodiPackages.libretro
- kodiPackages.libretro-mgba
- kodiPackages.libretro-gw
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.libretro-genplus
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.libretro-nestopia
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-pictureit
- kodiPackages.libretro-2048
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-matrix
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- kodiPackages.libretro-fuse
- kodiPackages.pvr-hts
- kodiPackages.visualization-spectrum
- kodiPackages.libretro-snes9x
- kodiPackages.visualization-projectm

  ✅ 13 packages built:

- kodi (kodiPackages.kodi)
- kodiPackages.a4ksubtitles
- kodiPackages.inputstream-rtmp
- kodi-wayland
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.archive_tool
- kodi-gbm
- kodiPackages.screensaver-asteroids
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.steam-controller

---

Error logs: `x86_64-linux`

kodiPackages.inputstream-ffmpegdirect
<pre> 2274 |   if (av_stream_get_side_data(pStream, AV_PKT_DATA_DOVI_CONF, nullptr)) // DoVi
      |       ^~~~~~~~~~~~~~~~~~~~~~~
      |       av_frame_get_side_data
/build/source/src/stream/FFmpegStream.cpp: In member function &#x27;virtual std::string ffmpegdirect::FFmpegStream::GetStreamCodecName(int)&#x27;:
/build/source/src/stream/FFmpegStream.cpp:2320:30: error: &#x27;FF_PROFILE_DTS_HD_MA&#x27; was not declared in this scope; did you mean &#x27;AV_PROFILE_DTS_HD_MA&#x27;?
 2320 |       if (stream-&gt;profile == FF_PROFILE_DTS_HD_MA)
      |                              ^~~~~~~~~~~~~~~~~~~~
      |                              AV_PROFILE_DTS_HD_MA
/build/source/src/stream/FFmpegStream.cpp:2322:35: error: &#x27;FF_PROFILE_DTS_HD_HRA&#x27; was not declared in this scope; did you mean &#x27;AV_PROFILE_DTS_HD_HRA&#x27;?
 2322 |       else if (stream-&gt;profile == FF_PROFILE_DTS_HD_HRA)
      |                                   ^~~~~~~~~~~~~~~~~~~~~
      |                                   AV_PROFILE_DTS_HD_HRA
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:96: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/DemuxStream.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:82: CMakeFiles/inputstream.ffmpegdirect.dir/src/StreamManager.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:110: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/FFmpegCatchupStream.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:138: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/FFmpegStream.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:208: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/TimeshiftStream.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/inputstream.ffmpegdirect.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.inputstream-adaptive
<pre>      |                                                                       ^~~~~~~~~~~~~~~~~
/build/source/src/common/CommonSegAttribs.h:31:71:   required from here
/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/optional:910:2:   required by the constraints of &#x27;template&lt;class _Tp&gt; template&lt;class _Up&gt;  requires !(is_same_v&lt;std::optional&lt;_Tp&gt;, typename std::remove_cvref&lt;_It2&gt;::type&gt;) &amp;&amp; !(is_same_v&lt;std::in_place_t, typename std::remove_cvref&lt;_It2&gt;::type&gt;) &amp;&amp; (is_constructible_v&lt;_Tp, _Up&gt;) &amp;&amp; (__not_constructing_bool_from_optional&lt;_Up, typename std::remove_cv&lt; &lt;template-parameter-1-1&gt; &gt;::type&gt;) constexpr std::optional&lt;_Tp&gt;::optional(_Up&amp;&amp;)&#x27;
  910 |         optional(_Up&amp;&amp; __t)
      |         ^~~~~~~~
/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/optional:907:14: error: satisfaction of atomic constraint &#x27;is_constructible_v&lt;_Tp, _Up&gt; [with _Tp = PLAYLIST::CSegmentTemplate; _Up = const PLAYLIST::CSegmentTemplate&amp;]&#x27; depends on itself
  907 |           &amp;&amp; is_constructible_v&lt;_Tp, _Up&gt;
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:432: CMakeFiles/inputstream.adaptive.dir/src/common/ChooserAskQuality.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:334: CMakeFiles/inputstream.adaptive.dir/src/common/AdaptationSet.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:460: CMakeFiles/inputstream.adaptive.dir/src/common/ChooserFixedRes.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:390: CMakeFiles/inputstream.adaptive.dir/src/common/AdaptiveTreeFactory.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:376: CMakeFiles/inputstream.adaptive.dir/src/common/AdaptiveTree.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:474: CMakeFiles/inputstream.adaptive.dir/src/common/ChooserManualOSD.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:446: CMakeFiles/inputstream.adaptive.dir/src/common/ChooserDefault.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:404: CMakeFiles/inputstream.adaptive.dir/src/common/AdaptiveUtils.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:418: CMakeFiles/inputstream.adaptive.dir/src/common/Chooser.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:362: CMakeFiles/inputstream.adaptive.dir/src/common/AdaptiveStream.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:450: CMakeFiles/inputstream.adaptive.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.libretro
<pre>  220 |         hw_info.debug_context      = typedData-&gt;debug_context;
      |                 ^~~~~~~~~~~~~
[ 83%] Building CXX object CMakeFiles/game.libretro.dir/src/settings/Settings.cpp.o
[ 87%] Building CXX object CMakeFiles/game.libretro.dir/src/settings/SettingsGenerator.cpp.o
[ 90%] Building CXX object CMakeFiles/game.libretro.dir/src/utils/Timer.cpp.o
[ 93%] Building CXX object CMakeFiles/game.libretro.dir/src/video/VideoGeometry.cpp.o
[ 96%] Building CXX object CMakeFiles/game.libretro.dir/src/video/VideoStream.cpp.o
make[2]: *** [CMakeFiles/game.libretro.dir/build.make:306: CMakeFiles/game.libretro.dir/src/libretro/LibretroEnvironment.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/src/video/VideoStream.cpp: In member function &#x27;bool LIBRETRO::CVideoStream::GetSwFramebuffer(unsigned int, unsigned int, GAME_PIXEL_FORMAT, game_stream_sw_framebuffer_buffer&amp;)&#x27;:
/build/source/src/video/VideoStream.cpp:100:31: error: &#x27;game_stream_sw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_video_properties&#x27;} has no member named &#x27;aspect_ratio&#x27;
  100 |     properties.sw_framebuffer.aspect_ratio = m_geometry-&gt;AspectRatio();
      |                               ^~~~~~~~~~~~
/build/source/src/video/VideoStream.cpp: In member function &#x27;void LIBRETRO::CVideoStream::AddFrame(const uint8_t*, unsigned int, unsigned int, unsigned int, GAME_PIXEL_FORMAT, GAME_VIDEO_ROTATION)&#x27;:
/build/source/src/video/VideoStream.cpp:147:22: error: &#x27;game_stream_video_properties&#x27; {aka &#x27;struct game_stream_video_properties&#x27;} has no member named &#x27;aspect_ratio&#x27;
  147 |     properties.video.aspect_ratio = m_geometry-&gt;AspectRatio();
      |                      ^~~~~~~~~~~~
make[2]: *** [CMakeFiles/game.libretro.dir/build.make:488: CMakeFiles/game.libretro.dir/src/video/VideoStream.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/game.libretro.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.pvr-hdhomerun
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 25%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/HDHomeRunTuners.cpp.o
[ 50%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/Settings.cpp.o
[ 75%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/Utils.cpp.o
In file included from /build/source/src/HDHomeRunTuners.cpp:10:
/build/source/src/HDHomeRunTuners.h:76:13: error: &#x27;PVR_ERROR HDHomeRunTuners::GetChannelStreamProperties(const kodi::addon::PVRChannel&amp;, std::vector&lt;kodi::addon::PVRStreamProperty&gt;&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   76 |   PVR_ERROR GetChannelStreamProperties(const kodi::addon::PVRChannel&amp; channel, std::vector&lt;kodi::addon::PVRStreamProperty&gt;&amp; properties) override;
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.hdhomerun.dir/build.make:82: CMakeFiles/pvr.hdhomerun.dir/src/HDHomeRunTuners.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/pvr.hdhomerun.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.pvr-vdr-vnsi
<pre>      |       ^~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.h:114:11: error: &#x27;int64_t CVNSIClientInstance::SeekRecordedStream(int64_t, int)&#x27; marked &#x27;override&#x27;, but does not override
  114 |   int64_t SeekRecordedStream(int64_t position, int whence) override;
      |           ^~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.h:115:11: error: &#x27;int64_t CVNSIClientInstance::LengthRecordedStream()&#x27; marked &#x27;override&#x27;, but does not override
  115 |   int64_t LengthRecordedStream() override;
      |           ^~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:138: CMakeFiles/pvr.vdr.vnsi.dir/src/GUIWindowChannelScan.cpp.o] Error 1
/build/source/src/ClientInstance.cpp: In member function &#x27;virtual PVR_ERROR CVNSIClientInstance::GetRecordingEdl(const kodi::addon::PVRRecording&amp;, std::vector&lt;kodi::addon::PVREDLEntry&gt;&amp;)&#x27;:
/build/source/src/ClientInstance.cpp:930:65: error: &#x27;PVR_ADDON_EDL_LENGTH&#x27; was not declared in this scope
  930 |     while (vresp-&gt;getRemainingLength() &gt;= 2 * 8 + 4 &amp;&amp; size++ &lt; PVR_ADDON_EDL_LENGTH)
      |                                                                 ^~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:194: CMakeFiles/pvr.vdr.vnsi.dir/src/ResponsePacket.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:82: CMakeFiles/pvr.vdr.vnsi.dir/src/Addon.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:208: CMakeFiles/pvr.vdr.vnsi.dir/src/Session.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:96: CMakeFiles/pvr.vdr.vnsi.dir/src/Channels.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:124: CMakeFiles/pvr.vdr.vnsi.dir/src/GUIWindowAdmin.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:110: CMakeFiles/pvr.vdr.vnsi.dir/src/ClientInstance.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/pvr.vdr.vnsi.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-fishbmc
<pre>[  9%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/analyst.cpp.o
[ 18%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/vectorfield.cpp.o
[ 27%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/audiobuffer.cpp.o
[ 36%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/blurengine.cpp.o
[ 45%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/vector.cpp.o
[ 54%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/fishbmc_addon.cpp.o
[ 63%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/cpudetect.cpp.o
[ 72%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/fische.cpp.o
[ 81%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/screenbuffer.cpp.o
[ 90%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/wavepainter.cpp.o
In file included from /build/source/src/fishbmc_addon.cpp:9:
/build/source/src/fishbmc_addon.h:42:8: error: &#x27;bool CVisualizationFishBMC::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   42 |   bool Start(int channels,
      |        ^~~~~
/build/source/src/fishbmc_addon.h:46:8: error: &#x27;void CVisualizationFishBMC::Stop()&#x27; marked &#x27;override&#x27;, but does not override
   46 |   void Stop() override;
      |        ^~~~
make[2]: *** [CMakeFiles/visualization.fishbmc.dir/build.make:152: CMakeFiles/visualization.fishbmc.dir/src/fishbmc_addon.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/visualization.fishbmc.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-goom
<pre>/nix/store/7669nqi1z4wx0srfysq2zfwbk99rz7m4-glibc-2.44-57-dev/include/bits/stdio2.h:30:10: note: &#x27;__builtin___sprintf_chk&#x27; output between 11 and 2058 bytes into a destination of size 256
   30 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   31 |                                   __glibc_objsize (__s), __fmt,
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   32 |                                   __va_arg_pack ());
      |                                   ~~~~~~~~~~~~~~~~~
[ 93%] Linking C static library libgoom.a
[ 93%] Built target goom
[ 96%] Building CXX object CMakeFiles/visualization.goom.dir/src/Main.cpp.o
In file included from /build/source/src/Main.cpp:9:
/build/source/src/Main.h:43:8: error: &#x27;bool CVisualizationGoom::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   43 |   bool Start(int channels,
      |        ^~~~~
/build/source/src/Main.h:47:8: error: &#x27;void CVisualizationGoom::Stop()&#x27; marked &#x27;override&#x27;, but does not override
   47 |   void Stop() override;
      |        ^~~~
make[2]: *** [CMakeFiles/visualization.goom.dir/build.make:82: CMakeFiles/visualization.goom.dir/src/Main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:145: CMakeFiles/visualization.goom.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-pictureit
<pre>configurePhase completed in 1 minutes 1 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 33%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fftr.c.o
[ 33%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fft.c.o
[ 50%] Linking C static library libkissfft.a
[ 50%] Built target kissfft
[ 83%] Building CXX object CMakeFiles/visualization.pictureit.dir/src/pictureit.cpp.o
[ 83%] Building CXX object CMakeFiles/visualization.pictureit.dir/src/mrfft.cpp.o
In file included from /build/source/src/pictureit.cpp:9:
/build/source/src/pictureit.h:68:8: error: &#x27;bool CVisPictureIt::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   68 |   bool Start(int channels, int samplesPerSec, int bitsPerSample,
      |        ^~~~~
/build/source/src/pictureit.h:70:8: error: &#x27;void CVisPictureIt::Stop()&#x27; marked &#x27;override&#x27;, but does not override
   70 |   void Stop() override;
      |        ^~~~
make[2]: *** [CMakeFiles/visualization.pictureit.dir/build.make:82: CMakeFiles/visualization.pictureit.dir/src/pictureit.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:145: CMakeFiles/visualization.pictureit.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-shadertoy
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 16%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fft.c.o
[ 33%] Linking C static library libkissfft.a
[ 33%] Built target kissfft
[ 50%] Building CXX object CMakeFiles/visualization.shadertoy.dir/src/PresetsLoader.cpp.o
[ 66%] Building CXX object CMakeFiles/visualization.shadertoy.dir/src/main.cpp.o
[ 83%] Building CXX object CMakeFiles/visualization.shadertoy.dir/src/lodepng.cpp.o
In file included from /build/source/src/main.cpp:8:
/build/source/src/main.h:28:8: error: &#x27;bool CVisualizationShadertoy::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   28 |   bool Start(int channels, int samplesPerSec, int bitsPerSample, const std::string&amp; songName) override;
      |        ^~~~~
/build/source/src/main.h:29:8: error: &#x27;void CVisualizationShadertoy::Stop()&#x27; marked &#x27;override&#x27;, but does not override
   29 |   void Stop() override;
      |        ^~~~
make[2]: *** [CMakeFiles/visualization.shadertoy.dir/build.make:110: CMakeFiles/visualization.shadertoy.dir/src/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:145: CMakeFiles/visualization.shadertoy.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-matrix
<pre>-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 25%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fft.c.o
[ 50%] Linking C static library libkissfft.a
[ 50%] Built target kissfft
[ 75%] Building CXX object CMakeFiles/visualization.matrix.dir/src/main.cpp.o
In file included from /build/source/src/main.cpp:8:
/build/source/src/main.h:26:8: error: &#x27;bool CVisualizationMatrix::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   26 |   bool Start(int channels, int samplesPerSec, int bitsPerSample, const std::string&amp; songName) override;
      |        ^~~~~
/build/source/src/main.h:27:8: error: &#x27;void CVisualizationMatrix::Stop()&#x27; marked &#x27;override&#x27;, but does not override
   27 |   void Stop() override;
      |        ^~~~
make[2]: *** [CMakeFiles/visualization.matrix.dir/build.make:82: CMakeFiles/visualization.matrix.dir/src/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:145: CMakeFiles/visualization.matrix.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-starburst
<pre>build flags: -j16 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 16%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fftr.c.o
[ 33%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fft.c.o
[ 50%] Linking C static library libkissfft.a
[ 50%] Built target kissfft
[ 66%] Building CXX object CMakeFiles/visualization.starburst.dir/src/mrfft.cpp.o
[ 83%] Building CXX object CMakeFiles/visualization.starburst.dir/src/StarBurst.cpp.o
In file included from /build/source/src/StarBurst.cpp:9:
/build/source/src/StarBurst.h:61:8: error: &#x27;bool CVisualizationStarBurst::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   61 |   bool Start(int channels, int samplesPerSec, int bitsPerSample, const std::string&amp; songName) override;
      |        ^~~~~
/build/source/src/StarBurst.h:62:8: error: &#x27;void CVisualizationStarBurst::Stop()&#x27; marked &#x27;override&#x27;, but does not override
   62 |   void Stop() override;
      |        ^~~~
/build/source/src/StarBurst.h:65:7: error: &#x27;int CVisualizationStarBurst::GetSyncDelay()&#x27; marked &#x27;override&#x27;, but does not override
   65 |   int GetSyncDelay() override { return 16; }
      |       ^~~~~~~~~~~~
make[2]: *** [CMakeFiles/visualization.starburst.dir/build.make:82: CMakeFiles/visualization.starburst.dir/src/StarBurst.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:145: CMakeFiles/visualization.starburst.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-waveform
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 50%] Building CXX object CMakeFiles/visualization.waveform.dir/src/Main_gl.cpp.o
/build/source/src/Main_gl.cpp:44:8: error: &#x27;bool CVisualizationWaveForm::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   44 |   bool Start(int channels, int samplesPerSec, int bitsPerSample, const std::string&amp; songName) override;
      |        ^~~~~
/build/source/src/Main_gl.cpp:45:8: error: &#x27;void CVisualizationWaveForm::Stop()&#x27; marked &#x27;override&#x27;, but does not override
   45 |   void Stop() override;
      |        ^~~~
make[2]: *** [CMakeFiles/visualization.waveform.dir/build.make:82: CMakeFiles/visualization.waveform.dir/src/Main_gl.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/visualization.waveform.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.pvr-hts
<pre>/build/source/src/tvheadend/InstanceSettings.h:19:7: warning: &#x27;tvheadend::InstanceSettings&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::InstanceSettings::m_instance&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   19 | class InstanceSettings
      |       ^~~~~~~~~~~~~~~~
In file included from /build/source/src/addon.cpp:13:
/build/source/src/tvheadend/utilities/SettingsMigration.h:24:7: warning: &#x27;tvheadend::utilities::SettingsMigration&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::utilities::SettingsMigration::m_target&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   24 | class SettingsMigration
      |       ^~~~~~~~~~~~~~~~~
[ 90%] Building CXX object CMakeFiles/pvr.hts.dir/src/tvheadend/utilities/AsyncState.cpp.o
[ 93%] Building CXX object CMakeFiles/pvr.hts.dir/src/tvheadend/utilities/RDSExtractor.cpp.o
[ 95%] Building CXX object CMakeFiles/pvr.hts.dir/src/tvheadend/utilities/TCPSocket.cpp.o
[ 97%] Building CXX object CMakeFiles/pvr.hts.dir/src/tvheadend/utilities/SettingsMigration.cpp.o
In file included from /build/source/src/tvheadend/HTSPVFS.cpp:16:
/build/source/src/tvheadend/InstanceSettings.h:19:7: warning: &#x27;tvheadend::InstanceSettings&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::InstanceSettings::m_instance&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   19 | class InstanceSettings
      |       ^~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.hts.dir/build.make:96: CMakeFiles/pvr.hts.dir/src/Tvheadend.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/pvr.hts.dir/build.make:82: CMakeFiles/pvr.hts.dir/src/addon.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:145: CMakeFiles/pvr.hts.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-spectrum
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 50%] Building CXX object CMakeFiles/visualization.spectrum.dir/src/opengl_spectrum.cpp.o
/build/source/src/opengl_spectrum.cpp:51:8: error: &#x27;bool CVisualizationSpectrum::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   51 |   bool Start(int channels, int samplesPerSec, int bitsPerSample, const std::string&amp; songName) override;
      |        ^~~~~
/build/source/src/opengl_spectrum.cpp:52:8: error: &#x27;void CVisualizationSpectrum::Stop()&#x27; marked &#x27;override&#x27;, but does not override
   52 |   void Stop() override;
      |        ^~~~
make[2]: *** [CMakeFiles/visualization.spectrum.dir/build.make:82: CMakeFiles/visualization.spectrum.dir/src/opengl_spectrum.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/visualization.spectrum.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-projectm
<pre>    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j16 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 50%] Building CXX object CMakeFiles/visualization.projectm.dir/src/Main.cpp.o
In file included from /build/source/src/Main.cpp:43:
/build/source/src/Main.h:58:8: error: &#x27;bool CVisualizationProjectM::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   58 |   bool Start(int channels, int samplesPerSec, int bitsPerSample, const std::string&amp; songName) override;
      |        ^~~~~
make[2]: *** [CMakeFiles/visualization.projectm.dir/build.make:82: CMakeFiles/visualization.projectm.dir/src/Main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/visualization.projectm.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>
