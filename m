From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissfft: 131.1.0 -> 0-unstable-2026-03-07
Date: Tue, 21 Apr 2026 16:10:08 +0000
Message-ID: <511963.c4290060601@nixpkgs.nixlore.dev>
In-Reply-To: <511963@nixpkgs.nixlore.dev>
References: <511963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511963#issuecomment-4290060601
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511963`
Commit: `b22f554f99d2f138a0f9698f120b343ee6766c59`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- musly
- musly.bin
- musly.dev
- musly.doc

  :white_check_mark: 23 packages built:

- ardour
- ardour_8
- frigate
- kissfft
- kissfft.bin
- kissfft.dev
- kissfftFloat
- kissfftFloat.bin
- kissfftFloat.dev
- linux-wallpaperengine
- python313Packages.kaldi-native-fbank
- python313Packages.kaldi-native-fbank.dist
- python313Packages.sherpa-onnx
- python314Packages.kaldi-native-fbank
- python314Packages.kaldi-native-fbank.dist
- python314Packages.sherpa-onnx
- qm-dsp
- sherpa-onnx
- sherpa-onnx.debug
- sherpa-onnx.python
- tauon
- tauon.dist
- zrythm

---

Error logs: `x86_64-linux`

musly
<pre>FAILED: [code=1] libmusly/CMakeFiles/libmusly.dir/discretecosinetransform.cpp.o
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ -DMUSLY_BUILDING_LIBRARY -DMUSLY_VERSION=\&quot;0.2\&quot; -DNDEBUG -I/build/source/include -I/build/source/libmusly -isystem /nix/store/p37sp8dd7cjbxsqvqak25yk8yzqihmdc-eigen-3.4.1/include/eigen3 -isystem /nix/store/yr4rl95rj9ka1c48gv84kyxxw8712jw7-kissfft-double-0-unstable-2026-03-07-dev/include/kissfft -fvisibility=hidden -fvisibility-inlines-hidden -O3 -DNDEBUG -fPIC   -O3 -Dkiss_fft_scalar=double -DKISS_FFT_SHARED -MD -MT libmusly/CMakeFiles/libmusly.dir/discretecosinetransform.cpp.o -MF libmusly/CMakeFiles/libmusly.dir/discretecosinetransform.cpp.o.d -o libmusly/CMakeFiles/libmusly.dir/discretecosinetransform.cpp.o -c /build/source/libmusly/discretecosinetransform.cpp
In file included from /build/source/libmusly/discretecosinetransform.cpp:14:
/build/source/include/minilog.h: In static member function &#x27;static minilog_level Log&lt;T&gt;::from_string(const std::string&amp;)&#x27;:
/build/source/include/minilog.h:201:18: error: &#x27;class Log&lt;T&gt;&#x27; has no member named &#x27;Get&#x27;; did you mean &#x27;get&#x27;? [-Wtemplate-body]
  201 |         Log&lt;T&gt;().Get(logWARNING) &lt;&lt; &quot;Unknown logging level &#x27;&quot; &lt;&lt; level
      |                  ^~~
      |                  get
[20/25] Building CXX object libmusly/CMakeFiles/libmusly.dir/gaussianstatistics.cpp.o
FAILED: [code=1] libmusly/CMakeFiles/libmusly.dir/gaussianstatistics.cpp.o
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/g++ -DMUSLY_BUILDING_LIBRARY -DMUSLY_VERSION=\&quot;0.2\&quot; -DNDEBUG -I/build/source/include -I/build/source/libmusly -isystem /nix/store/p37sp8dd7cjbxsqvqak25yk8yzqihmdc-eigen-3.4.1/include/eigen3 -isystem /nix/store/yr4rl95rj9ka1c48gv84kyxxw8712jw7-kissfft-double-0-unstable-2026-03-07-dev/include/kissfft -fvisibility=hidden -fvisibility-inlines-hidden -O3 -DNDEBUG -fPIC   -O3 -Dkiss_fft_scalar=double -DKISS_FFT_SHARED -MD -MT libmusly/CMakeFiles/libmusly.dir/gaussianstatistics.cpp.o -MF libmusly/CMakeFiles/libmusly.dir/gaussianstatistics.cpp.o.d -o libmusly/CMakeFiles/libmusly.dir/gaussianstatistics.cpp.o -c /build/source/libmusly/gaussianstatistics.cpp
In file included from /build/source/libmusly/gaussianstatistics.cpp:17:
/build/source/include/minilog.h: In static member function &#x27;static minilog_level Log&lt;T&gt;::from_string(const std::string&amp;)&#x27;:
/build/source/include/minilog.h:201:18: error: &#x27;class Log&lt;T&gt;&#x27; has no member named &#x27;Get&#x27;; did you mean &#x27;get&#x27;? [-Wtemplate-body]
  201 |         Log&lt;T&gt;().Get(logWARNING) &lt;&lt; &quot;Unknown logging level &#x27;&quot; &lt;&lt; level
      |                  ^~~
      |                  get
[21/25] Building CXX object musly/CMakeFiles/musly.dir/main.cpp.o
[22/25] Building CXX object test/CMakeFiles/selftest.dir/main.cpp.o
ninja: build stopped: subcommand failed.</pre>
