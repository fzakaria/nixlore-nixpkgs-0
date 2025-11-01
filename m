From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Sat, 01 Nov 2025 19:12:10 +0000
Message-ID: <444337.c3476687827@nixpkgs.nixlore.dev>
In-Reply-To: <444337@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#issuecomment-3476687827
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444337`
Commit: [`6c7c513e9196e21a77285f10401191135bfe6c4e`](https://github.com/NixOS/nixpkgs/commit/6c7c513e9196e21a77285f10401191135bfe6c4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c7c513e9196e21a77285f10401191135bfe6c4e..pull/444337/head))
Merge: [`cf8745bcb889e2ef6b8a09cf7251a010a1474419`](https://github.com/NixOS/nixpkgs/commit/cf8745bcb889e2ef6b8a09cf7251a010a1474419)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/19000496463

---
### `x86_64-linux`

  :white_check_mark: 27 packages built:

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
- kapitonov-plugins-pack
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
### `aarch64-linux`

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
- kapitonov-plugins-pack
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
<pre>ld: warning: direct access in function &#x27;LocalVariableCounter::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wasm_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;LocalVariableCounter::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wasm_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASInst::getConstantOffset(Address*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wasm_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASMInstVisitor::generateMinMax(std::__1::list&lt;ValueInst*, std::__1::allocator&lt;ValueInst*&gt;&gt; const&amp;, std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; const&amp;)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wasm_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; WASTCodeContainer::generateJSON&lt;float&gt;()&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::basic_string&lt;char, std::__1::char_traits&lt;char&gt;, std::__1::allocator&lt;char&gt;&gt; WASTCodeContainer::generateJSON&lt;double&gt;()&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(DeclareFunInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(TeeVarInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(FunCallInst*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(NamedAddress*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;WASTInstVisitor::visit(IndexedAddress*)&#x27; from file &#x27;CMakeFiles/faust.dir/nix/build/nix-9599-2316733518/source/compiler/generator/wasm/wast_code_container.cpp.o&#x27; to global weak symbol &#x27;std::__1::piecewise_construct&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMInstrumentation.a(MemorySanitizer.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::__function::__func&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;), std::__1::allocator&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&gt;, void (llvm::raw_ostream&amp;)&gt;::target(std::type_info const&amp;) const&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMAnalysis.a(CycleAnalysis.cpp.o)&#x27; to global weak symbol &#x27;typeinfo name for llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMCore.a(CycleInfo.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::__function::__func&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;), std::__1::allocator&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&gt;, void (llvm::raw_ostream&amp;)&gt;::target_type() const&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMAnalysis.a(CycleAnalysis.cpp.o)&#x27; to global weak symbol &#x27;typeinfo for llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::print(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMCore.a(CycleInfo.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::__function::__func&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;), std::__1::allocator&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&gt;, void (llvm::raw_ostream&amp;)&gt;::target(std::type_info const&amp;) const&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMAnalysis.a(CycleAnalysis.cpp.o)&#x27; to global weak symbol &#x27;typeinfo name for llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMCore.a(CycleInfo.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
ld: warning: direct access in function &#x27;std::__1::__function::__func&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;), std::__1::allocator&lt;llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&gt;, void (llvm::raw_ostream&amp;)&gt;::target_type() const&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMAnalysis.a(CycleAnalysis.cpp.o)&#x27; to global weak symbol &#x27;typeinfo for llvm::GenericCycle&lt;llvm::GenericSSAContext&lt;llvm::Function&gt;&gt;::printEntries(llvm::GenericSSAContext&lt;llvm::Function&gt; const&amp;) const::&#x27;lambda&#x27;(llvm::raw_ostream&amp;)&#x27; from file &#x27;/nix/store/ydjaapn4bvwd8jccd6h8iqglmys90zif-llvm-18.1.8-lib/lib/libLLVMCore.a(CycleInfo.cpp.o)&#x27; means the weak symbol cannot be overridden at runtime. This was likely caused by different translation units being compiled with different visibility settings.
[ 85%] Built target faust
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
<pre>[ 89%] Building CXX object osc/CMakeFiles/oscstatic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/oscpack/ip/posix/UdpSocket.cpp.o
[ 89%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/faust/src/nodes/RootNode.cpp.o
[ 89%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/faust/src/osc/OSCAddress.cpp.o
[ 91%] Linking CXX static library /nix/build/nix-31864-3592017281/source/build/lib/libOSCFaust.a
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/faust/src/osc/OSCIO.cpp.o
[ 91%] Built target oscstatic
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/faust/src/osc/OSCListener.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/faust/src/osc/OSCSetup.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/faust/src/osc/OSCStream.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/oscpack/ip/IpEndpointName.cpp.o
[ 91%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/oscpack/osc/OscOutboundPacketStream.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/oscpack/osc/OscPrintReceivedElements.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/oscpack/osc/OscReceivedElements.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/oscpack/osc/OscTypes.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/faust/src/threads/pthreads_impl.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/oscpack/ip/posix/NetworkingUtils.cpp.o
[ 92%] Building CXX object osc/CMakeFiles/oscdynamic.dir/nix/build/nix-31864-3592017281/source/architecture/osclib/oscpack/ip/posix/UdpSocket.cpp.o
[ 92%] Linking CXX shared library /nix/build/nix-31864-3592017281/source/build/lib/libOSCFaust.dylib
[ 92%] Built target oscdynamic
make: *** [Makefile:156: all] Error 2</pre>
