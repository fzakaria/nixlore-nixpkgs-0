From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Tue, 21 Oct 2025 12:53:14 +0000
Message-ID: <444337.c3426470332@nixpkgs.nixlore.dev>
In-Reply-To: <444337@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#issuecomment-3426470332
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444337`
Commit: [`6c7c513e9196e21a77285f10401191135bfe6c4e`](https://github.com/NixOS/nixpkgs/commit/6c7c513e9196e21a77285f10401191135bfe6c4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c7c513e9196e21a77285f10401191135bfe6c4e..pull/444337/head))
Merge: [`44780789745831a106814a4c67add08833e61290`](https://github.com/NixOS/nixpkgs/commit/44780789745831a106814a4c67add08833e61290)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/18682510046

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
LADSPA/kpp_deadgate.so.p/kpp_deadgate_dsp.cpp:2758:18: warning: type attributes ignored after type is already defined [-Wattributes]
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
### `x86_64-darwin` (sandbox = false)

  :x: 5 packages failed to build:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

---

Error logs: `x86_64-darwin`

faust
<pre>[ 89%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/oscpack/ip/posix/NetworkingUtils.cpp.o
[ 89%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/oscpack/ip/posix/UdpSocket.cpp.o
[ 89%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/faust/src/osc/OSCAddress.cpp.o
[ 89%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/faust/src/osc/OSCIO.cpp.o
[ 89%] Linking CXX shared library /nix/build/nix-43938-1137270890/source/build/lib/libOSCFaust.dylib
[ 89%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/faust/src/osc/OSCListener.cpp.o
[ 89%] Built target oscdynamic
[ 89%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/faust/src/osc/OSCSetup.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/faust/src/osc/OSCStream.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/oscpack/ip/IpEndpointName.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/oscpack/osc/OscOutboundPacketStream.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/oscpack/osc/OscPrintReceivedElements.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/oscpack/osc/OscReceivedElements.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/oscpack/osc/OscTypes.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/faust/src/threads/pthreads_impl.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/oscpack/ip/posix/NetworkingUtils.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-43938-1137270890/source/architecture/osclib/oscpack/ip/posix/UdpSocket.cpp.o
[ 92%] Linking CXX static library /nix/build/nix-43938-1137270890/source/build/lib/libOSCFaust.a
[ 92%] Built target oscstatic
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 5 packages failed to build:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

---

Error logs: `aarch64-darwin`

faust
<pre>ld: warning: direct access in function &#x27;std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; WASTCodeContainer::generateJSON&lt;double&gt;()&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(TeeVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(TeeVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(FunCallInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(FunCallInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(NamedAddress*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(NamedAddress*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(IndexedAddress*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(IndexedAddress*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-11836-1784897117/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/rhbrmc6293r87b29dkzf2jn7cndb24is-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
[ 85%] Built target faust
[ 85%] Built target dynamiclib
make: *** [Makefile:156: all] Error 2</pre>
