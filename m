From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Tue, 30 Sep 2025 22:06:51 +0000
Message-ID: <444337.c3353946514@nixpkgs.nixlore.dev>
In-Reply-To: <444337@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#issuecomment-3353946514
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444337`
Commit: [`29ab59bbc4fbeb3e48edf841b0aea718b0731957`](https://github.com/NixOS/nixpkgs/commit/29ab59bbc4fbeb3e48edf841b0aea718b0731957) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29ab59bbc4fbeb3e48edf841b0aea718b0731957..pull/444337/head))
Merge: [`5f7c5496887c3e504b89c2c5b2fcc022f9fe3e1f`](https://github.com/NixOS/nixpkgs/commit/5f7c5496887c3e504b89c2c5b2fcc022f9fe3e1f)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/18143089485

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
<pre>ld: warning: direct access in function &#x27;LocalVariableCounter::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wasm_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;LocalVariableCounter::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wasm_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASInst::getConstantOffset(Address*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wasm_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASMInstVisitor::generateMinMax(std::__1::list&lt;ValueInst*, std::__1::allocator&lt;ValueInst*&gt;&gt; const&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wasm_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; WASTCodeContainer::generateJSON&lt;float&gt;()&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; WASTCodeContainer::generateJSON&lt;double&gt;()&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(TeeVarInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(FunCallInst*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(NamedAddress*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(IndexedAddress*)&#x27; from file &#x27;CMakeFiles/dynamiclib.dir/nix/build/nix-7942-1206495024/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::__function::__func&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;), std::__1::allocator&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&gt;, void (llvm::raw_ostream&amp;)&gt;::target(std::type_info const&amp;) const&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMAnalysis.a(CycleAnalysis.cpp.o)&#x27; to global weak symbol &#x27;typeinfo name for llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMCore.a(CycleInfo.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::__function::__func&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;), std::__1::allocator&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&gt;, void (llvm::raw_ostream&amp;)&gt;::target_type() const&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMAnalysis.a(CycleAnalysis.cpp.o)&#x27; to global weak symbol &#x27;typeinfo for llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMCore.a(CycleInfo.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::__function::__func&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;), std::__1::allocator&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&gt;, void (llvm::raw_ostream&amp;)&gt;::target(std::type_info const&amp;) const&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMAnalysis.a(CycleAnalysis.cpp.o)&#x27; to global weak symbol &#x27;typeinfo name for llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMCore.a(CycleInfo.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::__function::__func&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;), std::__1::allocator&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&gt;, void (llvm::raw_ostream&amp;)&gt;::target_type() const&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMAnalysis.a(CycleAnalysis.cpp.o)&#x27; to global weak symbol &#x27;typeinfo for llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&#x27; from file &#x27;/nix/store/48cphs3i5317ry5k7grkzk69lqz949q7-llvm-18.1.8-lib/lib/libLLVMCore.a(CycleInfo.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
[ 85%] Built target dynamiclib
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
<pre>ld: warning: direct access in function &#x27;std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; WASTCodeContainer::generateJSON&lt;double&gt;()&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(TeeVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(TeeVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(FunCallInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(FunCallInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(NamedAddress*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(NamedAddress*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(IndexedAddress*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(IndexedAddress*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-5143-3358927670/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/9zwzkskyyhxk6dvzrfiwn20ranfvr63p-llvm-18.1.8-lib/lib/libLLVMBitReader.a(BitcodeReader.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
[ 85%] Built target faust
[ 85%] Built target dynamiclib
make: *** [Makefile:156: all] Error 2</pre>
