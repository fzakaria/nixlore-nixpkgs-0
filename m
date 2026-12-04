From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi: 21.2 -> 22.0
Date: Fri, 04 Dec 2026 00:29:19 +0000
Message-ID: <592915.c7396836142@nixpkgs.nixlore.dev>
In-Reply-To: <592915@nixpkgs.nixlore.dev>
References: <592915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592915#issuecomment-7396836142
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592915`
Commit: `e31f679441b7dd8a38880a501acc953f788a1b70`

---
### `x86_64-linux`

  ❌ 28 packages failed to build:

- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.pvr-iptvsimple
- kodiPackages.visualization-goom
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-matrix
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- kodiPackages.visualization-projectm
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.netflix
- kodiPackages.invidious
- kodiPackages.libretro
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-2048
- kodiPackages.libretro-snes9x
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-mgba
- kodiPackages.libretro-fuse

  ✅ 13 packages built:

- kodiPackages.joystick
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.vfs-libarchive
- kodi (kodiPackages.kodi)
- kodiPackages.a4ksubtitles
- kodi-gbm
- kodi-wayland
- kodiPackages.inputstream-rtmp
- kodiPackages.archive_tool
- kodiPackages.kodi-platform

---

Error logs: `x86_64-linux`

kodiPackages.pvr-hdhomerun
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 25%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/HDHomeRunTuners.cpp.o
[ 50%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/Utils.cpp.o
[ 75%] Building CXX object CMakeFiles/pvr.hdhomerun.dir/src/Settings.cpp.o
In file included from /build/source/src/HDHomeRunTuners.cpp:10:
/build/source/src/HDHomeRunTuners.h:76:13: error: &#x27;PVR_ERROR HDHomeRunTuners::GetChannelStreamProperties(const kodi::addon::PVRChannel&amp;, std::vector&lt;kodi::addon::PVRStreamProperty&gt;&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   76 |   PVR_ERROR GetChannelStreamProperties(const kodi::addon::PVRChannel&amp; channel, std::vector&lt;kodi::addon::PVRStreamProperty&gt;&amp; properties) override;
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.hdhomerun.dir/build.make:82: CMakeFiles/pvr.hdhomerun.dir/src/HDHomeRunTuners.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/pvr.hdhomerun.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.pvr-hts
<pre>   24 | class SettingsMigration
      |       ^~~~~~~~~~~~~~~~~
[ 58%] Building CXX object CMakeFiles/pvr.hts.dir/src/tvheadend/HTSPConnection.cpp.o
In file included from /build/source/src/tvheadend/AddonSettings.cpp:11:
/build/source/src/tvheadend/utilities/SettingsMigration.h:24:7: warning: &#x27;tvheadend::utilities::SettingsMigration&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::utilities::SettingsMigration::m_target&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   24 | class SettingsMigration
      |       ^~~~~~~~~~~~~~~~~
In file included from /build/source/src/tvheadend/AutoRecordings.cpp:11:
/build/source/src/tvheadend/InstanceSettings.h:19:7: warning: &#x27;tvheadend::InstanceSettings&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::InstanceSettings::m_instance&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   19 | class InstanceSettings
      |       ^~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.hts.dir/build.make:82: CMakeFiles/pvr.hts.dir/src/addon.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/pvr.hts.dir/build.make:96: CMakeFiles/pvr.hts.dir/src/Tvheadend.cpp.o] Error 1
In file included from /build/source/src/tvheadend/HTSPConnection.cpp:17:
/build/source/src/tvheadend/InstanceSettings.h:19:7: warning: &#x27;tvheadend::InstanceSettings&#x27; declared with greater visibility than the type of its field &#x27;tvheadend::InstanceSettings::m_instance&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   19 | class InstanceSettings
      |       ^~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:145: CMakeFiles/pvr.hts.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.pvr-vdr-vnsi
<pre>  112 |   void CloseRecordedStream() override;
      |        ^~~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.h:113:7: error: &#x27;int CVNSIClientInstance::ReadRecordedStream(unsigned char*, unsigned int)&#x27; marked &#x27;override&#x27;, but does not override
  113 |   int ReadRecordedStream(unsigned char* buffer, unsigned int size) override;
      |       ^~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.h:114:11: error: &#x27;int64_t CVNSIClientInstance::SeekRecordedStream(int64_t, int)&#x27; marked &#x27;override&#x27;, but does not override
  114 |   int64_t SeekRecordedStream(int64_t position, int whence) override;
      |           ^~~~~~~~~~~~~~~~~~
/build/source/src/ClientInstance.h:115:11: error: &#x27;int64_t CVNSIClientInstance::LengthRecordedStream()&#x27; marked &#x27;override&#x27;, but does not override
  115 |   int64_t LengthRecordedStream() override;
      |           ^~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:96: CMakeFiles/pvr.vdr.vnsi.dir/src/Channels.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:82: CMakeFiles/pvr.vdr.vnsi.dir/src/Addon.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:152: CMakeFiles/pvr.vdr.vnsi.dir/src/InputstreamDemux.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:110: CMakeFiles/pvr.vdr.vnsi.dir/src/ClientInstance.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:138: CMakeFiles/pvr.vdr.vnsi.dir/src/GUIWindowChannelScan.cpp.o] Error 1
make[2]: *** [CMakeFiles/pvr.vdr.vnsi.dir/build.make:124: CMakeFiles/pvr.vdr.vnsi.dir/src/GUIWindowAdmin.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/pvr.vdr.vnsi.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.visualization-goom
<pre>[ 68%] Building C object lib/goom/CMakeFiles/goom.dir/src/surf3d.c.o
[ 72%] Building C object lib/goom/CMakeFiles/goom.dir/src/tentacle3d.c.o
[ 75%] Building C object lib/goom/CMakeFiles/goom.dir/src/v3d.c.o
[ 79%] Building C object lib/goom/CMakeFiles/goom.dir/src/plugin_info.c.o
[ 82%] Building C object lib/goom/CMakeFiles/goom.dir/src/drawmethods.c.o
[ 86%] Building C object lib/goom/CMakeFiles/goom.dir/src/cpu_info.c.o
[ 89%] Building C object lib/goom/CMakeFiles/goom.dir/src/xmmx.c.o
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

kodiPackages.visualization-fishbmc
<pre>[  9%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/blurengine.cpp.o
[ 18%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/audiobuffer.cpp.o
[ 27%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/fische.cpp.o
[ 36%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/analyst.cpp.o
[ 45%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/cpudetect.cpp.o
[ 54%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/fishbmc_addon.cpp.o
[ 63%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/screenbuffer.cpp.o
[ 72%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/vector.cpp.o
[ 81%] Building CXX object CMakeFiles/visualization.fishbmc.dir/src/vectorfield.cpp.o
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

kodiPackages.visualization-pictureit
<pre>cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 16%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fft.c.o
[ 33%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fftr.c.o
[ 50%] Linking C static library libkissfft.a
[ 50%] Built target kissfft
[ 66%] Building CXX object CMakeFiles/visualization.pictureit.dir/src/pictureit.cpp.o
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

kodiPackages.visualization-matrix
<pre>-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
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

kodiPackages.visualization-shadertoy
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 16%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fft.c.o
[ 33%] Linking C static library libkissfft.a
[ 33%] Built target kissfft
[ 66%] Building CXX object CMakeFiles/visualization.shadertoy.dir/src/PresetsLoader.cpp.o
[ 66%] Building CXX object CMakeFiles/visualization.shadertoy.dir/src/lodepng.cpp.o
[ 83%] Building CXX object CMakeFiles/visualization.shadertoy.dir/src/main.cpp.o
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

kodiPackages.visualization-spectrum
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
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

kodiPackages.visualization-starburst
<pre>build flags: -j6 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 16%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fft.c.o
[ 33%] Building C object lib/kissfft/CMakeFiles/kissfft.dir/kiss_fftr.c.o
[ 50%] Linking C static library libkissfft.a
[ 50%] Built target kissfft
[ 66%] Building CXX object CMakeFiles/visualization.starburst.dir/src/StarBurst.cpp.o
[ 83%] Building CXX object CMakeFiles/visualization.starburst.dir/src/mrfft.cpp.o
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
build flags: -j6 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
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
build flags: -j6 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[ 50%] Building CXX object CMakeFiles/visualization.projectm.dir/src/Main.cpp.o
In file included from /build/source/src/Main.cpp:43:
/build/source/src/Main.h:58:8: error: &#x27;bool CVisualizationProjectM::Start(int, int, int, const std::string&amp;)&#x27; marked &#x27;override&#x27;, but does not override
   58 |   bool Start(int channels, int samplesPerSec, int bitsPerSample, const std::string&amp; songName) override;
      |        ^~~~~
make[2]: *** [CMakeFiles/visualization.projectm.dir/build.make:82: CMakeFiles/visualization.projectm.dir/src/Main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/visualization.projectm.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.inputstream-ffmpegdirect
<pre>/build/source/src/stream/FFmpegStream.cpp:2320:30: error: &#x27;FF_PROFILE_DTS_HD_MA&#x27; was not declared in this scope; did you mean &#x27;AV_PROFILE_DTS_HD_MA&#x27;?
 2320 |       if (stream-&gt;profile == FF_PROFILE_DTS_HD_MA)
      |                              ^~~~~~~~~~~~~~~~~~~~
      |                              AV_PROFILE_DTS_HD_MA
/build/source/src/stream/FFmpegStream.cpp:2322:35: error: &#x27;FF_PROFILE_DTS_HD_HRA&#x27; was not declared in this scope; did you mean &#x27;AV_PROFILE_DTS_HD_HRA&#x27;?
 2322 |       else if (stream-&gt;profile == FF_PROFILE_DTS_HD_HRA)
      |                                   ^~~~~~~~~~~~~~~~~~~~~
      |                                   AV_PROFILE_DTS_HD_HRA
[ 43%] Building CXX object CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/CurlInput.cpp.o
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:96: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/DemuxStream.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:110: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/FFmpegCatchupStream.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:82: CMakeFiles/inputstream.ffmpegdirect.dir/src/StreamManager.cpp.o] Error 1
make[2]: *** [CMakeFiles/inputstream.ffmpegdirect.dir/build.make:138: CMakeFiles/inputstream.ffmpegdirect.dir/src/stream/FFmpegStream.cpp.o] Error 1
In file included from /build/source/src/stream/CurlInput.cpp:8:
/build/source/src/stream/CurlInput.h:23:7: warning: &#x27;ffmpegdirect::CurlInput&#x27; declared with greater visibility than the type of its field &#x27;ffmpegdirect::CurlInput::m_pFile&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   23 | class CurlInput
      |       ^~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/inputstream.ffmpegdirect.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.libretro
<pre>      |                 ^~~~~~~~~~~~~~~~~~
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
[ 74%] Building CXX object CMakeFiles/game.libretro.dir/src/settings/LanguageGenerator.cpp.o
[ 77%] Building CXX object CMakeFiles/game.libretro.dir/src/settings/LibretroSetting.cpp.o
make[2]: *** [CMakeFiles/game.libretro.dir/build.make:306: CMakeFiles/game.libretro.dir/src/libretro/LibretroEnvironment.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 80%] Building CXX object CMakeFiles/game.libretro.dir/src/settings/LibretroSettings.cpp.o
make[1]: *** [CMakeFiles/Makefile2:123: CMakeFiles/game.libretro.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>

kodiPackages.inputstream-adaptive
<pre> 3772 |     = __is_nothrow_constructible(_Tp, __add_lval_ref_t&lt;const _Tp&gt;);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/common/CommonSegAttribs.h:31:71:   recursively required from &#x27;constexpr std::optional&lt;PLAYLIST::CSegmentTemplate&gt;::optional(const std::optional&lt;PLAYLIST::CSegmentTemplate&gt;&amp;)&#x27;
   31 |   std::optional&lt;CSegmentTemplate&gt; GetSegmentTemplate() const { return m_segmentTemplate; }
      |                                                                       ^~~~~~~~~~~~~~~~~
/build/source/src/common/CommonSegAttribs.h:31:71:   required from here
/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/optional:910:2:   required by the constraints of &#x27;template&lt;class _Tp&gt; template&lt;class _Up&gt;  requires !(is_same_v&lt;std::optional&lt;_Tp&gt;, typename std::remove_cvref&lt;_It2&gt;::type&gt;) &amp;&amp; !(is_same_v&lt;std::in_place_t, typename std::remove_cvref&lt;_It2&gt;::type&gt;) &amp;&amp; (is_constructible_v&lt;_Tp, _Up&gt;) &amp;&amp; (__not_constructing_bool_from_optional&lt;_Up, typename std::remove_cv&lt; &lt;template-parameter-1-1&gt; &gt;::type&gt;) constexpr std::optional&lt;_Tp&gt;::optional(_Up&amp;&amp;)&#x27;
  910 |         optional(_Up&amp;&amp; __t)
      |         ^~~~~~~~
/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/optional:907:14: error: satisfaction of atomic constraint &#x27;is_constructible_v&lt;_Tp, _Up&gt; [with _Tp = PLAYLIST::CSegmentTemplate; _Up = const PLAYLIST::CSegmentTemplate&amp;]&#x27; depends on itself
  907 |           &amp;&amp; is_constructible_v&lt;_Tp, _Up&gt;
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 47%] Building CXX object CMakeFiles/inputstream.adaptive.dir/src/Stream.cpp.o
[ 48%] Building CXX object CMakeFiles/inputstream.adaptive.dir/src/aes_decrypter.cpp.o
[ 48%] Building CXX object CMakeFiles/inputstream.adaptive.dir/src/codechandler/CodecHandler.cpp.o
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:96: CMakeFiles/inputstream.adaptive.dir/src/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/inputstream.adaptive.dir/build.make:124: CMakeFiles/inputstream.adaptive.dir/src/Session.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:450: CMakeFiles/inputstream.adaptive.dir/all] Error 2
make: *** [Makefile:159: all] Error 2</pre>
