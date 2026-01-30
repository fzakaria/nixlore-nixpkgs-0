From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc303: init at 0.12.3
Date: Fri, 30 Jan 2026 19:45:09 +0000
Message-ID: <461576.c3825427039@nixpkgs.nixlore.dev>
In-Reply-To: <461576@nixpkgs.nixlore.dev>
References: <461576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461576#issuecomment-3825427039
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461576`
Commit: [`4c29e1ad38647db050daabb7f4d38ddc814865e2`](https://github.com/NixOS/nixpkgs/commit/4c29e1ad38647db050daabb7f4d38ddc814865e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c29e1ad38647db050daabb7f4d38ddc814865e2..pull/461576/head))
Merge: [`c28125c3d7d0529af5d4166d526defe6fe2ecbed`](https://github.com/NixOS/nixpkgs/commit/c28125c3d7d0529af5d4166d526defe6fe2ecbed)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21528163918

---
### `x86_64-linux`

  :x: 1 package failed to build:

- jc303

---

Error logs: `x86_64-linux`

jc303
<pre>    inlined from &#x27;__ct_base &#x27; at /build/source/src/JC303.cpp:108:9:
/build/source/src/dsp/open303/rosic_MipMappedWaveTable.cpp:70:23: warning: iteration 2048 invokes undefined behavior [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Waggressive-loop-optimizations-Waggressive-loop-optimizations8;;]
   70 |     prototypeTable[i] = 0.0;
      |                       ^
/build/source/src/dsp/open303/rosic_MipMappedWaveTable.cpp:69:17: note: within this loop
   69 |   for(int i=0; i&lt;(tableLength+4); i++)
      |                 ^
/build/source/src/dsp/open303/rosic_FourierTransformerRadix2.cpp: In member function &#x27;setBlockSize&#x27;:
/build/source/src/dsp/open303/rosic_FourierTransformerRadix2.cpp:60:32: warning: argument 1 value &#x27;18446744073709551615&#x27; exceeds maximum object size 9223372036854775807 [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Walloc-size-larger-than_003d-Walloc-size-larger-than=8;;]
   60 |       tmpBuffer = new Complex[N];
      |                                ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/new:140:26: note: in a call to allocation function &#x27;operator new []&#x27; declared here
  140 | _GLIBCXX_NODISCARD void* operator new[](std::size_t)
      |                          ^
Using RNN model with AVX SIMD instructions!
[ 99%] Built target JC303_LV2
removing moduleinfo.json
creating /build/source/build/JC303_artefacts/Release/VST3/JC303.vst3
[ 99%] Built target JC303_VST3
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- jc303

---

Error logs: `aarch64-linux`

jc303
<pre>    inlined from &#x27;__ct &#x27; at /build/source/src/dsp/open303/rosic_Open303.cpp:7:18,
    inlined from &#x27;__ct_base &#x27; at /build/source/src/JC303.cpp:108:9:
/build/source/src/dsp/open303/rosic_MipMappedWaveTable.cpp:70:23: warning: iteration 2048 invokes undefined behavior [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Waggressive-loop-optimizations-Waggressive-loop-optimizations8;;]
   70 |     prototypeTable[i] = 0.0;
      |                       ^
/build/source/src/dsp/open303/rosic_MipMappedWaveTable.cpp:69:17: note: within this loop
   69 |   for(int i=0; i&lt;(tableLength+4); i++)
      |                 ^
/build/source/src/dsp/open303/rosic_FourierTransformerRadix2.cpp: In member function &#x27;setBlockSize&#x27;:
/build/source/src/dsp/open303/rosic_FourierTransformerRadix2.cpp:60:32: warning: argument 1 value &#x27;18446744073709551615&#x27; exceeds maximum object size 9223372036854775807 [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Walloc-size-larger-than_003d-Walloc-size-larger-than=8;;]
   60 |       tmpBuffer = new Complex[N];
      |                                ^
/nix/store/zhwzwprgz21jky80mzkdinzmqq4mq6k2-gcc-15.2.0/include/c++/15.2.0/new:140:26: note: in a call to allocation function &#x27;operator new []&#x27; declared here
  140 | _GLIBCXX_NODISCARD void* operator new[](std::size_t)
      |                          ^
[ 99%] Built target JC303_LV2
removing moduleinfo.json
creating /build/source/build/JC303_artefacts/Release/VST3/JC303.vst3
[ 99%] Built target JC303_VST3
make: *** [Makefile:136: all] Error 2</pre>
