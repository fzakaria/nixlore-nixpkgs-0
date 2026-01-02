From: "neonvoidx" <neonvoidx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tenacity
Date: Fri, 02 Jan 2026 14:35:57 +0000
Message-ID: <475574.c3705490845@nixpkgs.nixlore.dev>
In-Reply-To: <475574@nixpkgs.nixlore.dev>
References: <475574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475574#issuecomment-3705490845
X-GitHub-Login: neonvoidx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix log /nix/store/vxz24lp0ids4jhbsdm8wm4wsw94y5xns-tenacity-1.3.4.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qglwmfrnmyjw0s11q6h4a9rjc1jal10h-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/5h9k7qb19i88mxbp2rwqxhv6d0baqv7i-te>
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
Hint: The project() command has not yet been called.  It sets up system-specific search paths.
-- Searching for dependencies from system, not using vcpkg.
-- The C compiler identification is GNU 15.2.0
-- The CXX compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find ccache nor sccache, no compiler caching enabled
-- No compiler caching enabled. Install sccache or ccache to enable compiler caching.
-- The ASM_NASM compiler identification is unknown
-- Didn't find assembler
-- Build Info:
--   Host System: Linux-6.18.2-cachyos
--   Host System Name: Linux
--   Host System Processor: x86_64
--   Host System Version: 6.18.2-cachyos
--   Host System Architecture: 64-bit
-- 
--   Compiler: /nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/g++
--   Compiler Version: 15.2.0
--   Compiler Standard: 17
--   Compiler Standard Required: ON
--   Compiler Extensions: 
-- 
--   Current Commit: 1.3.4
-- 
-- Looking for pow in m
-- Looking for pow in m - found
-- Looking for __atomic_fetch_add_4 in atomic
-- Looking for __atomic_fetch_add_4 in atomic - found
-- Performing Test HAVE_MMX
-- Performing Test HAVE_MMX - Success
-- Performing Test HAVE_SSE
-- Performing Test HAVE_SSE - Success
-- Performing Test HAVE_SSE2
-- Performing Test HAVE_SSE2 - Success
-- Looking for pa_jack.h
-- Looking for pa_jack.h - found
-- Looking for lrint
-- Looking for lrint - found
-- Looking for lrintf
-- Looking for lrintf - found
-- Looking for mlock
-- Looking for mlock - found
-- Building shared Tenacity libraries
-- Found Python3: /nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13 (found version "3.13.11") found components: Interpreter
-- Found ZLIB: /nix/store/c2qsgf2832zi4n29gfkqgkjpvmbmxam6-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found EXPAT: /nix/store/sr4cnxyzx24ylxygfk7d81hy4791l8gm-expat-2.7.3/lib/libexpat.so (found version "2.7.3")
-- Found mp3lame: /nix/store/p7jjfns6n7w98a6blc0rar9127wrmhsn-lame-3.100-lib/lib/libmp3lame.so
Package libmpg123 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libmpg123.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libmpg123', required by 'sndfile', not found
Package libmpg123 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libmpg123.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libmpg123', required by 'sndfile', not found
Package libmpg123 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libmpg123.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libmpg123', required by 'sndfile', not found
Package libmpg123 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libmpg123.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libmpg123', required by 'sndfile', not found
-- Found SndFile: /nix/store/q5vrnmj5pfzcxh5mdwav40wwh4i83ymh-libsndfile-1.2.2/lib/libsndfile.so
-- Found Soxr: /nix/store/vq21gjzxvjdjwmb1x9y5shzjh1hp867q-soxr-0.1.3/lib/libsoxr.so
-- Found SQLite3: /nix/store/f6zwd0xdld51287as0sv79kbaf2pcayh-sqlite-3.51.1/lib/libsqlite3.so
-- Checking for module 'portaudio-2.0'
--   Found portaudio-2.0, version 19
-- Found PortAudio: /nix/store/mvkg0s246cpy9w8lpvh698n6ga4kqdxl-portaudio-190700_20210406/lib/libportaudio.so;/nix/store/f0mf3rlv29ql40qx36kqd2jzabd1m0s0-alsa-lib-1.2.14/lib/libasound.so;/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libm.so;/nix>
-- Could NOT find PortMidi (missing: PortMidi_LIBRARY PortMidi_INCLUDE_DIR) 
-- Could NOT find PortTime (missing: PortTime_LIBRARY PortTime_INCLUDE_DIR) 
-- Could NOT find PortSMF (missing: PortSMF_LIBRARY PortSMF_INCLUDE_DIR) 
-- MIDI support disabled. Requires both PortMidi and PortSMF.
-- Checking for module 'id3tag'
--   Found id3tag, version 0.16.3
-- Found id3tag: /nix/store/i1lv045979qjr8rhzrj78xs9r7gvd2nx-libid3tag-0.16.3/lib/libid3tag.so;/nix/store/c2qsgf2832zi4n29gfkqgkjpvmbmxam6-zlib-1.3.1/lib/libz.so
-- ID3 tag support for MP3s enabled.
-- Found MAD: /nix/store/8dpw28ykpqmqaj3xarcq8j2zcdgfh24b-libmad-0.15.1b/lib/libmad.so
-- MP3 decoding support enabled.
-- Found libtwolame: /nix/store/wkl696yx71facs1a4xg1a1d7s7llsk25-twolame-2017-09-27/lib/libtwolame.so
-- MP2 encoding support enabled.
CMake Warning at CMakeLists.txt:543 (find_package):
  By not providing "FindMatroska.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "Matroska",
  but CMake did not find one.

  Could not find a package configuration file provided by "Matroska" with any
  of the following names:

    MatroskaConfig.cmake
    matroska-config.cmake

  Add the installation prefix of "Matroska" to CMAKE_PREFIX_PATH or set
  "Matroska_DIR" to a directory containing one of the above files.  If
  "Matroska" provides a separate development package or SDK, be sure it has
  been installed.


-- MKA/MKV container format support disabled. Requires libmatroska.
-- Found Ogg: /nix/store/hkrm1cx3g2d8dvwypshq9bwgg9x28x3p-libogg-1.3.6-dev/include
-- OGG container format support enabled.
-- Found Vorbis: /nix/store/75il2lwfvjfl3j1rkrpdj9prv2ky4cnx-libvorbis-1.3.7-dev/include  found components: vorbis vorbisenc vorbisfile
-- Vorbis codec support enabled.
-- Found FLAC: /nix/store/in6ipf4g9lvd517c11ymh3dndfzc4nsq-flac-1.5.0/lib/libFLAC.so
-- Found FLAC++: /nix/store/in6ipf4g9lvd517c11ymh3dndfzc4nsq-flac-1.5.0/lib/libFLAC++.so
CMake Warning (dev) at /nix/store/wmb16s8hw1vd25vvidwnncpzq126lcz3-cmake-4.1.2/share/cmake-4.1/Modules/CMakeDependentOption.cmake:247 (message):
  Policy CMP0127 is not set: cmake_dependent_option() supports full Condition
  Syntax.  Run "cmake --help-policy CMP0127" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.
Call Stack (most recent call first):
  CMakeLists.txt:571 (cmake_dependent_option)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- FLAC codec support enabled.
-- Could NOT find sbsms (missing: sbsms_LIBRARY sbsms_INCLUDE_DIR) 
-- SBSMS timestretching support disabled. Requires libsbsms.
-- Found SoundTouch: /nix/store/kadczmqsv9phlgslq9c3i6lfx6qb5j03-soundtouch-2.4.0/lib/libSoundTouch.so
-- SoundTouch timestretching support enabled.
-- FFMPEG codecs support enabled.
-- Could NOT find VampHostSDK (missing: VampHostSDK_LIBRARY VampHostSDK_INCLUDE_DIR) 
-- VAMP plugin hosting disabled. Requires VAMP host SDK.
-- Found LV2: /nix/store/vyyi4lri7klp9d59w5wibzwywf42cfl5-lv2-1.18.10-dev/include
-- Found lilv: /nix/store/8v8s4j7zybx0pmxqiz8yxf27wvj9y5yz-lilv-0.24.26/lib/liblilv-0.so
-- Found suil: /nix/store/5k2hyilnsqkss5rcafq7w4zcivz1zfwq-suil-0.10.20/lib/libsuil-0.so
-- LV2 plugin hosting enabled.
-- LADSPA plugin hosting enabled.
-- VST2 plugin host support enabled.
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Found GLIB: /nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0;/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include (found version "2.86.3")
-- Checking for module 'gtk+-3.0'
--   Found gtk+-3.0, version 3.24.51
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Found GTK: 3.24.51 (Required is at least version "3.0")
-- Found wxWidgets: -L/nix/store/n0dplq2i6l8mvignksvahzzzz83mk78y-wxwidgets-3.2.8.1/lib;-pthread;;;-lwx_baseu-3.2;-lwx_gtk3u_core-3.2;-lwx_gtk3u_html-3.2;-lwx_baseu_net-3.2 (found suitable version "3.2.8.1", minimum required is "3.1")
-- Looking for 4 include files float.h, ..., stdlib.h
-- Looking for 4 include files float.h, ..., stdlib.h - found
-- Looking for string.h
-- Looking for string.h - found
-- Looking for strchr
-- Looking for strchr - found
-- Looking for memmove
-- Looking for memmove - found
-- Looking for malloc
-- Looking for malloc - found
-- Looking for size_t
-- Looking for size_t - not found
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of size_t
-- Check size of size_t - done
-- ========== Configuring manual ==========
-- ========== Configuring images ==========
-- ========== Configuring lib-basic-ui ==========
-- ========== Configuring lib-components ==========
-- ========== Configuring lib-exceptions ==========
-- ========== Configuring lib-ffmpeg-support ==========
-- ========== Configuring lib-files ==========
-- ========== Configuring lib-math ==========
-- ========== Configuring lib-preferences ==========
-- ========== Configuring lib-string-utils ==========
-- ========== Configuring lib-registries ==========
-- ========== Configuring lib-strings ==========
-- ========== Configuring lib-track ==========
-- ========== Configuring lib-utility ==========
-- ========== Configuring lib-xml ==========
-- ========== Configuring lib-audio-devices ==========
-- ========== Configuring lib-project ==========
-- ========== Configuring lib-screen-geometry ==========
-- ========== Configuring lib-project-rate ==========
-- ========== Configuring locale ==========
-- ========== Configuring Tenacity ==========
-- Looking for clock_gettime
-- Looking for clock_gettime - found
-- Using precompiled headers
-- ========== Configuring mod-script-pipe ==========
-- ========== Configuring mod-null ==========
-- ========== Configuring nyquist-support ==========
-- ========== Configuring plug-ins ==========
-- ========== Configuring minsrc ==========
-- Configuring done (4.5s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32
[1/847] Building CXX object libraries/lib-basic-ui/CMakeFiles/lib-basic-ui.dir/GenericUIAssert.cpp.o
[2/847] Building CXX object libraries/lib-utility/CMakeFiles/lib-utility.dir/ModuleConstants.cpp.o
[3/847] Building CXX object libraries/lib-utility/CMakeFiles/lib-utility.dir/BufferedStreamReader.cpp.o
[4/847] Building CXX object libraries/lib-utility/CMakeFiles/lib-utility.dir/MemoryX.cpp.o
FAILED: [code=1] libraries/lib-utility/CMakeFiles/lib-utility.dir/MemoryX.cpp.o 
/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/g++ -DEXPERIMENTAL_ -DEXPERIMENTAL_DRAGGABLE_PLAY_HEAD -DEXPERIMENTAL_EASY_CHANGE_KEY_BINDINGS -DEXPERIMENTAL_EFFECT_MANAGEMENT -DEXPERIMENTAL_FULL_WASAPI -DEXPERIMENTAL_HALF_WAVE -DEXPERIMENTAL>
/build/source/libraries/lib-utility/MemoryX.cpp: In static member function 'static void* NonInterferingBase::operator new(std::size_t, std::align_val_t)':
/build/source/libraries/lib-utility/MemoryX.cpp:34:36: error: 'uintptr_t' does not name a type
   34 |    auto integer = reinterpret_cast<uintptr_t>(ptr);
      |                                    ^~~~~~~~~
/build/source/libraries/lib-utility/MemoryX.cpp:12:1: note: 'uintptr_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   11 | #include "MemoryX.h"
  +++ |+#include <cstdint>
   12 | 
[5/847] Building CXX object libraries/lib-utility/CMakeFiles/lib-utility.dir/Observer.cpp.o
[6/847] Building CXX object libraries/lib-components/CMakeFiles/lib-components.dir/ComponentInterface.cpp.o
[7/847] Building CXX object libraries/lib-components/CMakeFiles/lib-components.dir/ConfigInterface.cpp.o
[8/847] Building CXX object libraries/lib-strings/CMakeFiles/lib-strings.dir/wxArrayStringEx.cpp.o
[9/847] Building CXX object libraries/lib-utility/CMakeFiles/lib-utility.dir/MemoryStream.cpp.o
[10/847] Building CXX object libraries/lib-exceptions/CMakeFiles/lib-exceptions.dir/UserException.cpp.o
[11/847] Building CXX object libraries/lib-strings/CMakeFiles/lib-strings.dir/Identifier.cpp.o
[12/847] Building CXX object libraries/lib-string-utils/CMakeFiles/lib-string-utils.dir/ToChars.cpp.o
[13/847] Building CXX object libraries/lib-basic-ui/CMakeFiles/lib-basic-ui.dir/BasicUI.cpp.o
[14/847] Building CXX object libraries/lib-components/CMakeFiles/lib-components.dir/EffectInterface.cpp.o
[15/847] Building CXX object libraries/lib-components/CMakeFiles/lib-components.dir/PluginInterface.cpp.o
[16/847] Building CXX object libraries/lib-string-utils/CMakeFiles/lib-string-utils.dir/CodeConversions.cpp.o
/build/source/libraries/lib-string-utils/CodeConversions.cpp: In function 'std::string Tenacity::ToUTF8(const std::wstring&)':
/build/source/libraries/lib-string-utils/CodeConversions.cpp:21:17: warning: 'template<class _Codecvt, class _Elem, class _Wide_alloc, class _Byte_alloc> class std::__cxx11::wstring_convert' is deprecated [-Wdeprecated-declarations]
   21 |     return std::wstring_convert<std::codecvt_utf8<wchar_t>> ().to_bytes (wstr);
      |                 ^~~~~~~~~~~~~~~
In file included from /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/locale:47,
                 from /build/source/libraries/lib-string-utils/CodeConversions.cpp:13:
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/locale_conv.h:262:33: note: declared here
  262 |     class _GLIBCXX17_DEPRECATED wstring_convert
      |                                 ^~~~~~~~~~~~~~~
/build/source/libraries/lib-string-utils/CodeConversions.cpp: In function 'std::string Tenacity::ToUTF8(const wchar_t*)':
/build/source/libraries/lib-string-utils/CodeConversions.cpp:26:17: warning: 'template<class _Codecvt, class _Elem, class _Wide_alloc, class _Byte_alloc> class std::__cxx11::wstring_convert' is deprecated [-Wdeprecated-declarations]
   26 |     return std::wstring_convert<std::codecvt_utf8<wchar_t>> ().to_bytes (wstr);
      |                 ^~~~~~~~~~~~~~~
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/locale_conv.h:262:33: note: declared here
  262 |     class _GLIBCXX17_DEPRECATED wstring_convert
      |                                 ^~~~~~~~~~~~~~~
/build/source/libraries/lib-string-utils/CodeConversions.cpp: In function 'std::wstring Tenacity::ToWString(const std::string&)':
/build/source/libraries/lib-string-utils/CodeConversions.cpp:36:17: warning: 'template<class _Codecvt, class _Elem, class _Wide_alloc, class _Byte_alloc> class std::__cxx11::wstring_convert' is deprecated [-Wdeprecated-declarations]
   36 |     return std::wstring_convert<std::codecvt_utf8<wchar_t>> ().from_bytes (str);
      |                 ^~~~~~~~~~~~~~~
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/locale_conv.h:262:33: note: declared here
  262 |     class _GLIBCXX17_DEPRECATED wstring_convert
      |                                 ^~~~~~~~~~~~~~~
/build/source/libraries/lib-string-utils/CodeConversions.cpp: In function 'std::wstring Tenacity::ToWString(const char*)':
/build/source/libraries/lib-string-utils/CodeConversions.cpp:41:17: warning: 'template<class _Codecvt, class _Elem, class _Wide_alloc, class _Byte_alloc> class std::__cxx11::wstring_convert' is deprecated [-Wdeprecated-declarations]
   41 |     return std::wstring_convert<std::codecvt_utf8<wchar_t>> ().from_bytes (str);
      |                 ^~~~~~~~~~~~~~~
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/locale_conv.h:262:33: note: declared here
  262 |     class _GLIBCXX17_DEPRECATED wstring_convert
      |                                 ^~~~~~~~~~~~~~~
[17/847] Building CXX object libraries/lib-components/CMakeFiles/lib-components.dir/ModuleInterface.cpp.o
[18/847] Building CXX object libraries/lib-registries/CMakeFiles/lib-registries.dir/ClientData.cpp.o
[19/847] Building CXX object libraries/lib-strings/CMakeFiles/lib-strings.dir/TranslatableString.cpp.o
[20/847] Building CXX object libraries/lib-exceptions/CMakeFiles/lib-exceptions.dir/TenacityException.cpp.o
[21/847] Building CXX object libraries/lib-exceptions/CMakeFiles/lib-exceptions.dir/InconsistencyException.cpp.o
[22/847] Building CXX object libraries/lib-components/CMakeFiles/lib-components.dir/EffectAutomationParameters.cpp.o
[23/847] Building CXX object libraries/lib-preferences/CMakeFiles/lib-preferences.dir/FileConfig.cpp.o
[24/847] Building CXX object libraries/lib-files/CMakeFiles/lib-files.dir/FileIO.cpp.o
[25/847] Building CXX object libraries/lib-xml/CMakeFiles/lib-xml.dir/XMLAttributeValueView.cpp.o
[26/847] Building CXX object libraries/lib-files/CMakeFiles/lib-files.dir/FileException.cpp.o
[27/847] Building CXX object libraries/lib-files/CMakeFiles/lib-files.dir/PlatformCompatibility.cpp.o
[28/847] Building CXX object libraries/lib-files/CMakeFiles/lib-files.dir/TempDirectory.cpp.o
[29/847] Building CXX object libraries/lib-strings/CMakeFiles/lib-strings.dir/Internat.cpp.o
[30/847] Building CXX object libraries/lib-files/CMakeFiles/lib-files.dir/TenacityLogger.cpp.o
[31/847] Building CXX object libraries/lib-string-utils/CMakeFiles/lib-string-utils.dir/FromChars.cpp.o
[32/847] Building CXX object libraries/lib-strings/CMakeFiles/lib-strings.dir/Languages.cpp.o
[33/847] Building CXX object libraries/lib-preferences/CMakeFiles/lib-preferences.dir/Prefs.cpp.o
[34/847] Building CXX object libraries/lib-files/CMakeFiles/lib-files.dir/FileNames.cpp.o
[35/847] Building CXX object libraries/lib-registries/CMakeFiles/lib-registries.dir/Registry.cpp.o
ninja: build stopped: subcommand failed.
```
still seeing issues? @ethancedwards8
