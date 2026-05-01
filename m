From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackrf: 2024.02.1 -> 2026.01.3
Date: Fri, 01 May 2026 16:05:06 +0000
Message-ID: <512943.c4360234923@nixpkgs.nixlore.dev>
In-Reply-To: <512943@nixpkgs.nixlore.dev>
References: <512943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512943#issuecomment-4360234923
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512943`
Commit: `e97b3caa6d94b46ede78c8f47a395e7cd31ff3b3`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- qradiolink
- trunk-recorder
- welle-io

  :white_check_mark: 33 packages built:

- abracadabra
- cubicsdr
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- hackrf
- kalibrate-hackrf
- openwebrx
- openwebrx.dist
- pothos
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- rtl_433
- satdump
- sdr-j-fm
- sdrangel
- sdrpp
- sigdigger
- soapyhackrf
- soapysdr-with-plugins
- srsran
- srsran.dev
- suscan
- urh
- urh.dist

---

Error logs: `x86_64-linux`

qradiolink
<pre>      |                ^
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/ccj85ihhvb51dx0ql1kanwd31my50zwr-protobuf-34.1/include -I/nix/store/rscary19rj16kvywqqnkn380dxz2i1wx-abseil-cpp-20260107.1-dev/include -I/nix/store/gvaqvaaifsv0wp6jawzjmwv4kfvb0imb-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/gvaqvaaifsv0wp6jawzjmwv4kfvb0imb-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I. -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o gr_mod_freedv.o src/gr/gr_mod_freedv.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/ccj85ihhvb51dx0ql1kanwd31my50zwr-protobuf-34.1/include -I/nix/store/rscary19rj16kvywqqnkn380dxz2i1wx-abseil-cpp-20260107.1-dev/include -I/nix/store/gvaqvaaifsv0wp6jawzjmwv4kfvb0imb-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/gvaqvaaifsv0wp6jawzjmwv4kfvb0imb-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I. -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o gr_deframer_bb.o src/gr/gr_deframer_bb.cpp
src/radiocontroller.cpp: In member function &#x27;void RadioController::callbackStopReceive()&#x27;:
src/radiocontroller.cpp:1259:14: warning: ignoring return value of &#x27;ssize_t write(int, const void*, size_t)&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
 1259 |         write(fd, &quot;Z&quot;, 1);
      |         ~~~~~^~~~~~~~~~~~
src/radiocontroller.cpp: In member function &#x27;void RadioController::callbackOnReceive()&#x27;:
src/radiocontroller.cpp:1274:14: warning: ignoring return value of &#x27;ssize_t write(int, const void*, size_t)&#x27; declared with attribute &#x27;8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Common-Function-Attributes.html#index-warn_005funused_005fresult-function-attributewarn_unused_result8;;&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
 1274 |         write(fd, &quot;O&quot;, 1);
      |         ~~~~~^~~~~~~~~~~~
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/ccj85ihhvb51dx0ql1kanwd31my50zwr-protobuf-34.1/include -I/nix/store/rscary19rj16kvywqqnkn380dxz2i1wx-abseil-cpp-20260107.1-dev/include -I/nix/store/gvaqvaaifsv0wp6jawzjmwv4kfvb0imb-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/gvaqvaaifsv0wp6jawzjmwv4kfvb0imb-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I. -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o gr_audio_source.o src/gr/gr_audio_source.cpp
g++ -c -pipe -O2 -D_REENTRANT -Wall -Wextra -fPIC -DUSE_QT_AUDIO -DPROTOBUF_USE_DLLS -DNOMINMAX -DQT_NO_DEBUG -DQT_MULTIMEDIAWIDGETS_LIB -DQT_MULTIMEDIA_LIB -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -Isrc/M17 -Isrc/MMDVM -I/nix/store/ccj85ihhvb51dx0ql1kanwd31my50zwr-protobuf-34.1/include -I/nix/store/rscary19rj16kvywqqnkn380dxz2i1wx-abseil-cpp-20260107.1-dev/include -I/nix/store/gvaqvaaifsv0wp6jawzjmwv4kfvb0imb-qtmultimedia-5.15.18-dev/include/QtMultimediaWidgets -I/nix/store/gvaqvaaifsv0wp6jawzjmwv4kfvb0imb-qtmultimedia-5.15.18-dev/include/QtMultimedia -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtWidgets -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtGui -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtNetwork -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/include/QtCore -I. -I/nix/store/crnjlpi5fymlsdiynhi5wdgzc6a9f75a-libglvnd-1.7.0-dev/include -I. -I/nix/store/sg43zvnkh9hfscqvlqir3pcdxl0kd00l-qtbase-5.15.18-dev/mkspecs/linux-g++ -o gr_audio_sink.o src/gr/gr_audio_sink.cpp
Assembler messages:
{standard input}:18390: Warning: end of file not at end of a line; newline inserted
{standard input}:18422: Error: unknown pseudo-op: `.g&#x27;
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make: *** [Makefile:2455: radiocontroller.o] Error 1
make: *** Waiting for unfinished jobs....</pre>

trunk-recorder
<pre>[ 63%] Building CXX object CMakeFiles/trunk_recorder_library.dir/trunk-recorder/recorders/p25_recorder_decode.cc.o
[ 63%] Building CXX object CMakeFiles/trunk_recorder_library.dir/trunk-recorder/sources/iq_file_source.cc.o
[ 64%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/sa_decode.cc.o
[ 65%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/sa_encode.cc.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [CMakeFiles/trunk_recorder_library.dir/build.make:191: CMakeFiles/trunk_recorder_library.dir/trunk-recorder/systems/p25_parser.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 65%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/sa_enh.cc.o
[ 66%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/tbls.cc.o
[ 67%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/uv_synt.cc.o
[ 69%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/v_uv_det.cc.o
[ 69%] Building CXX object lib/op25_repeater/lib/CMakeFiles/gnuradio-op25_repeater.dir/imbe_vocoder/v_synt.cc.o
[ 69%] Linking CXX shared library ../../../libgnuradio-op25_repeater.so
[ 69%] Built target gnuradio-op25_repeater
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [CMakeFiles/trunk_recorder_library.dir/build.make:247: CMakeFiles/trunk_recorder_library.dir/trunk-recorder/recorders/sigmf_recorder_impl.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:316: CMakeFiles/trunk_recorder_library.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

welle-io
<pre>    4 | #pragma message &quot;Git hash is not defined! Set it to \&quot;unknown\&quot;&quot;
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/welle-gui/debug_output.cpp: In static member function &#x27;static void CDebugOutput::handleMessage(QString)&#x27;:
/build/source/src/welle-gui/debug_output.cpp:79:21: warning: ignoring return value of &#x27;virtual bool QFile::open(QIODeviceBase::OpenMode)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   79 |         outFile.open(QIODevice::WriteOnly | QIODevice::Append);
      |         ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qdir.h:11,
                 from /nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/QtCore:92,
                 from /nix/store/gin053hi1w026jbrvkmga2v54nnqvkra-qtcharts-6.11.0/include/QtCharts/QtChartsDepends:3,
                 from /nix/store/gin053hi1w026jbrvkmga2v54nnqvkra-qtcharts-6.11.0/include/QtCharts/QtCharts:3,
                 from /build/source/src/welle-gui/gui_helper.h:38,
                 from /build/source/src/welle-gui/debug_output.h:30,
                 from /build/source/src/welle-gui/debug_output.cpp:26:
/nix/store/1q8sx67miwfn3ws5k7mkmkcjbym4akkp-qtbase-6.11.0/include/QtCore/qfile.h:264:32: note: declared here
  264 |     QFILE_MAYBE_NODISCARD bool open(OpenMode flags) override;
      |                                ^~~~
[ 66%] Linking CXX executable welle-cli
[ 67%] Built target welle-cli
make[1]: *** [CMakeFiles/Makefile2:98: CMakeFiles/welle-io.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
