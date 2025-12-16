From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audibleplanets: init at 1.2.3a
Date: Tue, 16 Dec 2025 10:32:02 +0000
Message-ID: <471030.c3659852645@nixpkgs.nixlore.dev>
In-Reply-To: <471030@nixpkgs.nixlore.dev>
References: <471030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471030#issuecomment-3659852645
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471030`
Commit: `5eed680a28df096ead4a878c2068550c1da88888`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- audibleplanets

---
### `aarch64-linux`

  :x: 1 package failed to build:

- audibleplanets

---

Error logs: `aarch64-linux`

audibleplanets
<pre>In file included from /build/source/Source/DSP/FXProcessors.h:44,
                 from /build/source/Source/DSP/PluginProcessor.h:26,
                 from /build/source/Source/DSP/AuxSynth.cpp:2:
/build/source/Source/third_party/hiir/Upsampler2xSse.h:36:10: fatal error: xmmintrin.h: No such file or directory
   36 | #include &lt;xmmintrin.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/AudiblePlanets.dir/build.make:79: CMakeFiles/AudiblePlanets.dir/Source/DSP/AuxSynth.cpp.o] Error 1
In file included from /build/source/modules/Gin/modules/gin/gin.h:97,
                 from /build/source/modules/Gin/modules/gin_dsp/gin_dsp.h:63,
                 from /build/source/Source/DSP/Oscillator.h:2,
                 from /build/source/Source/DSP/Oscillator.cpp:1:
/build/source/modules/Gin/modules/gin/geometry/gin_catenary.h: In member function &#x27;std::pair&lt;float, float&gt; gin::Catenary::getVertex() const&#x27;:
/build/source/modules/Gin/modules/gin/geometry/gin_catenary.h:106:5: note: parameter passing for argument of type &#x27;std::pair&lt;float, float&gt;&#x27; when C++17 is enabled changed to match C++14 8;;https://gcc.gnu.org/gcc-10/changes.html#empty_basein GCC 10.18;;
  106 |     {
      |     ^
[ 49%] Linking CXX executable juce_vst3_helper
[ 49%] Built target juce_vst3_helper
make[1]: *** [CMakeFiles/Makefile2:189: CMakeFiles/AudiblePlanets.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
