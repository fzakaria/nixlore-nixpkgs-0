From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Tue, 21 Oct 2025 15:59:40 +0000
Message-ID: <444337.c3427409276@nixpkgs.nixlore.dev>
In-Reply-To: <444337@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#issuecomment-3427409276
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444337`
Commit: [`6c7c513e9196e21a77285f10401191135bfe6c4e`](https://github.com/NixOS/nixpkgs/commit/6c7c513e9196e21a77285f10401191135bfe6c4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c7c513e9196e21a77285f10401191135bfe6c4e..pull/444337/head))
Merge: [`7ebe9dd1a2ad3c78d75b6ce7a54e9fe550f9372a`](https://github.com/NixOS/nixpkgs/commit/7ebe9dd1a2ad3c78d75b6ce7a54e9fe550f9372a)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/18687861456

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kapitonov-plugins-pack

  :white_check_mark: 26 packages built:

- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- guitarix
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura

---

Error logs: `x86_64-linux`

kapitonov-plugins-pack
<pre> 2757 | struct FAUST_API UI;
      |                  ^~
LADSPA/kpp_fuzz.so.p/kpp_fuzz_dsp.cpp:2758:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2758 | struct FAUST_API Meta;
      |                  ^~~~
[31/53] Compiling C++ object LADSPA/kpp_octaver.so.p/meson-generated_kpp_octaver_dsp.cpp.o
LADSPA/kpp_octaver.so.p/kpp_octaver_dsp.cpp:2757:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2757 | struct FAUST_API UI;
      |                  ^~
LADSPA/kpp_octaver.so.p/kpp_octaver_dsp.cpp:2758:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2758 | struct FAUST_API Meta;
      |                  ^~~~
[32/53] Compiling C++ object LADSPA/kpp_single2humbucker.so.p/meson-generated_kpp_single2humbucker_dsp.cpp.o
LADSPA/kpp_single2humbucker.so.p/kpp_single2humbucker_dsp.cpp:2757:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2757 | struct FAUST_API UI;
      |                  ^~
LADSPA/kpp_single2humbucker.so.p/kpp_single2humbucker_dsp.cpp:2758:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2758 | struct FAUST_API Meta;
      |                  ^~~~
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- kapitonov-plugins-pack

  :white_check_mark: 25 packages built:

- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- guitarix
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura

---

Error logs: `aarch64-linux`

kapitonov-plugins-pack
<pre> 2757 | struct FAUST_API UI;
      |                  ^~
LADSPA/kpp_fuzz.so.p/kpp_fuzz_dsp.cpp:2758:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2758 | struct FAUST_API Meta;
      |                  ^~~~
[31/53] Compiling C++ object LADSPA/kpp_octaver.so.p/meson-generated_kpp_octaver_dsp.cpp.o
LADSPA/kpp_octaver.so.p/kpp_octaver_dsp.cpp:2757:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2757 | struct FAUST_API UI;
      |                  ^~
LADSPA/kpp_octaver.so.p/kpp_octaver_dsp.cpp:2758:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2758 | struct FAUST_API Meta;
      |                  ^~~~
[32/53] Compiling C++ object LADSPA/kpp_single2humbucker.so.p/meson-generated_kpp_single2humbucker_dsp.cpp.o
LADSPA/kpp_single2humbucker.so.p/kpp_single2humbucker_dsp.cpp:2757:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2757 | struct FAUST_API UI;
      |                  ^~
LADSPA/kpp_single2humbucker.so.p/kpp_single2humbucker_dsp.cpp:2758:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2758 | struct FAUST_API Meta;
      |                  ^~~~
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

---

Error logs: `x86_64-darwin`

faust
<pre>ld: warning: direct access in function &#x27;std::__1::__function::__func&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;), std::__1::allocator&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&gt;, void (llvm::raw_ostream&amp;)&gt;::target_type() const&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMAnalysis.a(CycleAnalysis.cpp.o)&#x27; to global weak symbol &#x27;typeinfo for llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMCore.a(CycleInfo.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
[ 87%] Built target dynamiclib
[ 87%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/faust/src/nodes/MessageDriven.cpp.o
[ 87%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/faust/src/nodes/RootNode.cpp.o
[ 87%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/faust/src/osc/OSCAddress.cpp.o
[ 87%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/faust/src/osc/OSCIO.cpp.o
[ 87%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/faust/src/osc/OSCListener.cpp.o
[ 87%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/faust/src/osc/OSCSetup.cpp.o
[ 88%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/faust/src/osc/OSCStream.cpp.o
[ 88%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/oscpack/ip/IpEndpointName.cpp.o
[ 88%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/oscpack/osc/OscOutboundPacketStream.cpp.o
[ 88%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/oscpack/osc/OscPrintReceivedElements.cpp.o
[ 88%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/oscpack/osc/OscReceivedElements.cpp.o
[ 88%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/oscpack/osc/OscTypes.cpp.o
[ 88%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/faust/src/threads/pthreads_impl.cpp.o
[ 88%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/oscpack/ip/posix/NetworkingUtils.cpp.o
[ 88%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-7746-1343962058/source/architecture/osclib/oscpack/ip/posix/UdpSocket.cpp.o
[ 89%] Linking CXX static library /nix/build/nix-7746-1343962058/source/build/lib/libOSCFaust.a
[ 89%] Built target oscstatic
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

---

Error logs: `aarch64-darwin`

faust
<pre>[ 89%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/oscpack/ip/posix/UdpSocket.cpp.o
[ 89%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/faust/src/nodes/RootNode.cpp.o
[ 89%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/faust/src/osc/OSCAddress.cpp.o
[ 89%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/faust/src/osc/OSCIO.cpp.o
[ 91%] Linking CXX static library /nix/build/nix-6570-994488376/source/build/lib/libOSCFaust.a
[ 91%] Built target oscstatic
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/faust/src/osc/OSCListener.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/faust/src/osc/OSCSetup.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/faust/src/osc/OSCStream.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/oscpack/ip/IpEndpointName.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/oscpack/osc/OscOutboundPacketStream.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/oscpack/osc/OscPrintReceivedElements.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/oscpack/osc/OscReceivedElements.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/oscpack/osc/OscTypes.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/faust/src/threads/pthreads_impl.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/oscpack/ip/posix/NetworkingUtils.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-6570-994488376/source/architecture/osclib/oscpack/ip/posix/UdpSocket.cpp.o
[ 92%] Linking CXX shared library /nix/build/nix-6570-994488376/source/build/lib/libOSCFaust.dylib
[ 92%] Built target oscdynamic
make: *** [Makefile:156: all] Error 2</pre>
