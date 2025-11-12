From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: 21.2 -> 22.0
Date: Wed, 12 Nov 2025 23:45:21 +0000
Message-ID: <450717.c3524370469@nixpkgs.nixlore.dev>
In-Reply-To: <450717@nixpkgs.nixlore.dev>
References: <450717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450717#issuecomment-3524370469
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450717`
Commit: [`14186c0c7c0501608fcf8895605a29465b0a0fa2`](https://github.com/NixOS/nixpkgs/commit/14186c0c7c0501608fcf8895605a29465b0a0fa2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14186c0c7c0501608fcf8895605a29465b0a0fa2..pull/450717/head))
Merge: [`c544234f848dbc150b6fe3e06ce7cc90add02916`](https://github.com/NixOS/nixpkgs/commit/c544234f848dbc150b6fe3e06ce7cc90add02916)

Logs: https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/19312917870

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi

  :white_check_mark: 28 packages built:

- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.netflix
- kodiPackages.orftvthek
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

---

Error logs: `x86_64-linux`

kodiPackages.inputstream-ffmpegdirect
<pre>In file included from /build/source/src/stream/FFmpegStream.h:14:
/build/source/src/stream/CurlInput.h: At global scope:
/build/source/src/stream/CurlInput.h:23:7: warning: &#x27;ffmpegdirect::CurlInput&#x27; declared with greater visibility than the type of its field &#x27;ffmpegdirect::CurlInput::m_pFile&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   23 | class CurlInput
      |       ^~~~~~~~~
In file included from /build/source/src/stream/TimeshiftBuffer.h:11,
                 from /build/source/src/stream/TimeshiftStream.h:13,
                 from /build/source/src/StreamManager.cpp:11:
/build/source/src/stream/TimeshiftSegment.h:27:7: warning: &#x27;ffmpegdirect::TimeshiftSegment&#x27; declared with greater visibility than the type of its field &#x27;ffmpegdirect::TimeshiftSegment::m_fileHandle&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   27 | class TimeshiftSegment
      |       ^~~~~~~~~~~~~~~~
/build/source/src/stream/TimeshiftBuffer.h:37:7: warning: &#x27;ffmpegdirect::TimeshiftBuffer&#x27; declared with greater visibility than the type of its field &#x27;ffmpegdirect::TimeshiftBuffer::m_segmentIndexFileHandle&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   37 | class TimeshiftBuffer
      |       ^~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:93: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/DemuxStream.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:79: CMakeFiles/inputstream.ffmpegdirect.dir/src/StreamManager.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:107: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/FFmpegCatchupStream.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:120: CMakeFiles/inputstream.ffmpegdirect.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kodiPackages.libretro
<pre>/build/source/src/libretro/LibretroEnvironment.cpp:216:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;bottom_left_origin&#x27;
  216 |         hw_info.bottom_left_origin = typedData-&gt;bottom_left_origin;
      |                 ^~~~~~~~~~~~~~~~~~
/build/source/src/libretro/LibretroEnvironment.cpp:217:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;version_major&#x27;
  217 |         hw_info.version_major      = typedData-&gt;version_major;
      |                 ^~~~~~~~~~~~~
/build/source/src/libretro/LibretroEnvironment.cpp:218:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;version_minor&#x27;
  218 |         hw_info.version_minor      = typedData-&gt;version_minor;
      |                 ^~~~~~~~~~~~~
/build/source/src/libretro/LibretroEnvironment.cpp:219:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;cache_context&#x27;
  219 |         hw_info.cache_context      = typedData-&gt;cache_context;
      |                 ^~~~~~~~~~~~~
/build/source/src/libretro/LibretroEnvironment.cpp:220:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;debug_context&#x27;
  220 |         hw_info.debug_context      = typedData-&gt;debug_context;
      |                 ^~~~~~~~~~~~~
[ 64%] Building CXX object CMakeFiles/game.libretro.dir/src/log/Log.cpp.o
make[2]: *** [CMakeFiles/game.libretro.dir/build.make:303: CMakeFiles/game.libretro.dir/src/libretro/LibretroEnvironment.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:120: CMakeFiles/game.libretro.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kodiPackages.pvr-hdhomerun
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/qsydfxm1vq6q9jac2kq3r8kn0xdmsldf-bash-5.3p3/bin/bash
[ 25%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/Settings.cpp.o
[ 50%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/HDHomeRunTuners.cpp.o
[ 75%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/Utils.cpp.o
In file included from /build/source/src/HDHomeRunTuners.cpp:10:
/build/source/src/HDHomeRunTuners.h:76:13: error: &#x27;PVR_ERROR HDHomeRunTuners::GetChannelStreamProperties(const kodi::addon::PVRChannel&amp;, std::vector&lt;kodi::addon::PVRStreamProperty&gt;&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   76 |   PVR_ERROR GetChannelStreamProperties(const kodi::addon::PVRChannel&amp; channel, std::vector&lt;kodi::addon::PVRStreamProperty&gt;&amp; properties) override;
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.hdhomerun.dir/build.make:79: CMakeFiles/pvr.hdhomerun.dir/src/HDHomeRunTuners.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:120: CMakeFiles/pvr.hdhomerun.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kodiPackages.pvr-hts
<pre>/build/source/src/Tvheadend.h:249:11: error: &#x27;int64_t CTvheadend::LengthRecordedStream()&#x27; marked &#x27;override&#x27;, but does not override
  249 |   int64_t LengthRecordedStream() override;
      |           ^~~~~~~~~~~~~~~~~~~~
[ 44%] Building CXX object CMakeFiles/pvr.hts.dir/src/aac/elements/PCE.cpp.o
In file included from /build/source/src/Tvheadend.cpp:14:
/build/source/src/tvheadend/InstanceSettings.h:19:7: warning: &#x27;tvheadend::InstanceSettings&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::InstanceSettings::m_instance&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   19 | class InstanceSettings
      |       ^~~~~~~~~~~~~~~~
[ 46%] Building CXX object CMakeFiles/pvr.hts.dir/src/aac/elements/SCE.cpp.o
[ 48%] Building CXX object CMakeFiles/pvr.hts.dir/src/aac/huffman/Decoder.cpp.o
[ 51%] Building CXX object CMakeFiles/pvr.hts.dir/src/tvheadend/AddonSettings.cpp.o
make[2]: *** [CMakeFiles/pvr.hts.dir/build.make:79: CMakeFiles/pvr.hts.dir/src/addon.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/pvr.hts.dir/build.make:93: CMakeFiles/pvr.hts.dir/src/Tvheadend.cpp.o] Error 1
In file included from /build/source/src/tvheadend/AddonSettings.cpp:11:
/build/source/src/tvheadend/utilities/SettingsMigration.h:24:7: warning: &#x27;tvheadend::utilities::SettingsMigration&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::utilities::SettingsMigration::m_target&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   24 | class SettingsMigration
      |       ^~~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:142: CMakeFiles/pvr.hts.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kodiPackages.pvr-vdr-vnsi
<pre>/build/source/src/ClientInstance.h:113:7: error: &#x27;int CVNSIClientInstance::ReadRecordedStream(unsigned char*, unsigned int)&#x27; marked &#x27;override&#x27;, but does not override
  113 |   int ReadRecordedStream(unsigned char* buffer, unsigned int size) override;
      |       ^~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.h:114:11: error: &#x27;int64_t CVNSIClientInstance::SeekRecordedStream(int64_t, int)&#x27; marked &#x27;override&#x27;, but does not override
  114 |   int64_t SeekRecordedStream(int64_t position, int whence) override;
      |           ^~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.h:115:11: error: &#x27;int64_t CVNSIClientInstance::LengthRecordedStream()&#x27; marked &#x27;override&#x27;, but does not override
  115 |   int64_t LengthRecordedStream() override;
      |           ^~~~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.cpp: In member function &#x27;virtual PVR_ERROR CVNSIClientInstance::GetRecordingEdl(const kodi::addon::PVRRecording&amp;, std::vector&lt;kodi::addon::PVREDLEntry&gt;&amp;)&#x27;:
/build/source/src/ClientInstance.cpp:930:65: error: &#x27;PVR_ADDON_EDL_LENGTH&#x27; was not declared in this scope
  930 |     while (vresp-&gt;getRemainingLength() &gt;= 2 * 8 + 4 &amp;&amp; size++ &lt; PVR_ADDON_EDL_LENGTH)
      |                                                                 ^~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:93: CMakeFiles/pvr.vdr.vnsi.dir/src/Channels.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:79: CMakeFiles/pvr.vdr.vnsi.dir/src/Addon.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:107: CMakeFiles/pvr.vdr.vnsi.dir/src/ClientInstance.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:121: CMakeFiles/pvr.vdr.vnsi.dir/src/GUIWindowAdmin.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:120: CMakeFiles/pvr.vdr.vnsi.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi

  :white_check_mark: 28 packages built:

- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.netflix
- kodiPackages.orftvthek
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

---

Error logs: `aarch64-linux`

kodiPackages.inputstream-ffmpegdirect
<pre>In file included from /build/source/src/stream/FFmpegStream.h:14:
/build/source/src/stream/CurlInput.h: At global scope:
/build/source/src/stream/CurlInput.h:23:7: warning: &#x27;ffmpegdirect::CurlInput&#x27; declared with greater visibility than the type of its field &#x27;ffmpegdirect::CurlInput::m_pFile&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   23 | class CurlInput
      |       ^~~~~~~~~
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:93: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/DemuxStream.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/src/stream/TimeshiftBuffer.h:11,
                 from /build/source/src/stream/TimeshiftStream.h:13,
                 from /build/source/src/StreamManager.cpp:11:
/build/source/src/stream/TimeshiftSegment.h:27:7: warning: &#x27;ffmpegdirect::TimeshiftSegment&#x27; declared with greater visibility than the type of its field &#x27;ffmpegdirect::TimeshiftSegment::m_fileHandle&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   27 | class TimeshiftSegment
      |       ^~~~~~~~~~~~~~~~
/build/source/src/stream/TimeshiftBuffer.h:37:7: warning: &#x27;ffmpegdirect::TimeshiftBuffer&#x27; declared with greater visibility than the type of its field &#x27;ffmpegdirect::TimeshiftBuffer::m_segmentIndexFileHandle&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   37 | class TimeshiftBuffer
      |       ^~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:107: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/FFmpegCatchupStream.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:79: CMakeFiles/inputstream.ffmpegdirect.dir/src/StreamManager.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:120: CMakeFiles/inputstream.ffmpegdirect.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kodiPackages.libretro
<pre>/build/source/src/libretro/LibretroEnvironment.cpp:216:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;bottom_left_origin&#x27;
  216 |         hw_info.bottom_left_origin = typedData-&gt;bottom_left_origin;
      |                 ^~~~~~~~~~~~~~~~~~
/build/source/src/libretro/LibretroEnvironment.cpp:217:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;version_major&#x27;
  217 |         hw_info.version_major      = typedData-&gt;version_major;
      |                 ^~~~~~~~~~~~~
/build/source/src/libretro/LibretroEnvironment.cpp:218:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;version_minor&#x27;
  218 |         hw_info.version_minor      = typedData-&gt;version_minor;
      |                 ^~~~~~~~~~~~~
/build/source/src/libretro/LibretroEnvironment.cpp:219:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;cache_context&#x27;
  219 |         hw_info.cache_context      = typedData-&gt;cache_context;
      |                 ^~~~~~~~~~~~~
/build/source/src/libretro/LibretroEnvironment.cpp:220:17: error: &#x27;game_stream_hw_framebuffer_properties&#x27; {aka &#x27;struct game_stream_hw_framebuffer_properties&#x27;} has no member named &#x27;debug_context&#x27;
  220 |         hw_info.debug_context      = typedData-&gt;debug_context;
      |                 ^~~~~~~~~~~~~
[ 64%] Building CXX object CMakeFiles/game.libretro.dir/src/log/Log.cpp.o
make[2]: *** [CMakeFiles/game.libretro.dir/build.make:303: CMakeFiles/game.libretro.dir/src/libretro/LibretroEnvironment.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:120: CMakeFiles/game.libretro.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kodiPackages.pvr-hdhomerun
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4 SHELL=/nix/store/c10ivkl87b58ffx1lr74m2avkphgmn8f-bash-5.3p3/bin/bash
[ 25%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/HDHomeRunTuners.cpp.o
[ 50%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/Utils.cpp.o
[ 75%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/Settings.cpp.o
In file included from /build/source/src/HDHomeRunTuners.cpp:10:
/build/source/src/HDHomeRunTuners.h:76:13: error: &#x27;PVR_ERROR HDHomeRunTuners::GetChannelStreamProperties(const kodi::addon::PVRChannel&amp;, std::vector&lt;kodi::addon::PVRStreamProperty&gt;&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   76 |   PVR_ERROR GetChannelStreamProperties(const kodi::addon::PVRChannel&amp; channel, std::vector&lt;kodi::addon::PVRStreamProperty&gt;&amp; properties) override;
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.hdhomerun.dir/build.make:79: CMakeFiles/pvr.hdhomerun.dir/src/HDHomeRunTuners.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:120: CMakeFiles/pvr.hdhomerun.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kodiPackages.pvr-hts
<pre>[ 48%] Building CXX object CMakeFiles/pvr.hts.dir/src/aac/huffman/Decoder.cpp.o
In file included from /build/source/src/addon.cpp:13:
/build/source/src/tvheadend/utilities/SettingsMigration.h:24:7: warning: &#x27;tvheadend::utilities::SettingsMigration&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::utilities::SettingsMigration::m_target&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   24 | class SettingsMigration
      |       ^~~~~~~~~~~~~~~~~
[ 51%] Building CXX object CMakeFiles/pvr.hts.dir/src/tvheadend/AddonSettings.cpp.o
[ 53%] Building CXX object CMakeFiles/pvr.hts.dir/src/tvheadend/AutoRecordings.cpp.o
make[2]: *** [CMakeFiles/pvr.hts.dir/build.make:79: CMakeFiles/pvr.hts.dir/src/addon.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/src/tvheadend/AddonSettings.cpp:11:
/build/source/src/tvheadend/utilities/SettingsMigration.h:24:7: warning: &#x27;tvheadend::utilities::SettingsMigration&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::utilities::SettingsMigration::m_target&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   24 | class SettingsMigration
      |       ^~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.hts.dir/build.make:93: CMakeFiles/pvr.hts.dir/src/Tvheadend.cpp.o] Error 1
In file included from /build/source/src/tvheadend/AutoRecordings.cpp:11:
/build/source/src/tvheadend/InstanceSettings.h:19:7: warning: &#x27;tvheadend::InstanceSettings&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::InstanceSettings::m_instance&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   19 | class InstanceSettings
      |       ^~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:142: CMakeFiles/pvr.hts.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

kodiPackages.pvr-vdr-vnsi
<pre>/build/source/src/ClientInstance.h:113:7: error: &#x27;int CVNSIClientInstance::ReadRecordedStream(unsigned char*, unsigned int)&#x27; marked &#x27;override&#x27;, but does not override
  113 |   int ReadRecordedStream(unsigned char* buffer, unsigned int size) override;
      |       ^~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.h:114:11: error: &#x27;int64_t CVNSIClientInstance::SeekRecordedStream(int64_t, int)&#x27; marked &#x27;override&#x27;, but does not override
  114 |   int64_t SeekRecordedStream(int64_t position, int whence) override;
      |           ^~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.h:115:11: error: &#x27;int64_t CVNSIClientInstance::LengthRecordedStream()&#x27; marked &#x27;override&#x27;, but does not override
  115 |   int64_t LengthRecordedStream() override;
      |           ^~~~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.cpp: In member function &#x27;virtual PVR_ERROR CVNSIClientInstance::GetRecordingEdl(const kodi::addon::PVRRecording&amp;, std::vector&lt;kodi::addon::PVREDLEntry&gt;&amp;)&#x27;:
/build/source/src/ClientInstance.cpp:930:65: error: &#x27;PVR_ADDON_EDL_LENGTH&#x27; was not declared in this scope
  930 |     while (vresp-&gt;getRemainingLength() &gt;= 2 * 8 + 4 &amp;&amp; size++ &lt; PVR_ADDON_EDL_LENGTH)
      |                                                                 ^~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:93: CMakeFiles/pvr.vdr.vnsi.dir/src/Channels.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:79: CMakeFiles/pvr.vdr.vnsi.dir/src/Addon.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:107: CMakeFiles/pvr.vdr.vnsi.dir/src/ClientInstance.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:121: CMakeFiles/pvr.vdr.vnsi.dir/src/GUIWindowAdmin.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:120: CMakeFiles/pvr.vdr.vnsi.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
