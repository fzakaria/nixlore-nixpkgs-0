From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.15.1 -> 1.16.0
Date: Tue, 10 Nov 2026 23:32:39 +0000
Message-ID: <586246.c6782247804@nixpkgs.nixlore.dev>
In-Reply-To: <586246@nixpkgs.nixlore.dev>
References: <586246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586246#issuecomment-6782247804
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586246`
Commit: `7d649494d17ae19932664f220e45cdda752bda72`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- turingdb

  ✅ 22 packages built:

- faiss
- faissWithCuda
- python313Packages.faiss
- python313Packages.faiss-cpu
- python313Packages.autofaiss
- python314Packages.faiss
- python314Packages.faiss-cpu
- colmapWithCuda
- colmap
- python314Packages.autofaiss
- python314Packages.colbert-ai
- python313Packages.colbert-ai
- python314Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-faiss
- python314Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning
- python314Packages.pyannote-audio
- whisper-ctranslate2
- python313Packages.pyannote-audio
- python314Packages.whisperx
- python313Packages.whisperx
- whisperx

---
### `aarch64-linux`

  ✅ 22 packages built:

- faiss
- faissWithCuda
- python313Packages.faiss
- python313Packages.faiss-cpu
- python314Packages.faiss
- python314Packages.faiss-cpu
- python314Packages.autofaiss
- python314Packages.llama-index-vector-stores-faiss
- colmap
- python313Packages.autofaiss
- colmapWithCuda
- python313Packages.llama-index-vector-stores-faiss
- python314Packages.colbert-ai
- python313Packages.colbert-ai
- python314Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning
- python314Packages.pyannote-audio
- whisper-ctranslate2
- python314Packages.whisperx
- whisperx
- python313Packages.pyannote-audio
- python313Packages.whisperx

---
### `aarch64-darwin`

  ✅ 21 packages built:

- python314Packages.faiss
- faiss
- python314Packages.faiss-cpu
- python313Packages.faiss
- python313Packages.faiss-cpu
- colmap
- turingdb
- python314Packages.autofaiss
- python313Packages.autofaiss
- python314Packages.colbert-ai
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.colbert-ai
- python314Packages.llama-index-vector-stores-faiss
- python313Packages.pytorch-metric-learning
- python314Packages.pytorch-metric-learning
- python313Packages.pyannote-audio
- python313Packages.whisperx
- python314Packages.pyannote-audio
- python314Packages.whisperx
- whisperx
- whisper-ctranslate2

---

turingdb
<pre>  148 |     _start = (uint8_t*)ptr;
      |               ^~~~~~~
/build/source/common/BumpPtrAllocator.cpp:148:15: note: &#x27;uint8_t&#x27; is defined in header &#x27;&lt;cstdint&gt;&#x27;; this is probably fixable by adding &#x27;#include &lt;cstdint&gt;&#x27;
/build/source/common/BumpPtrAllocator.cpp:148:23: error: expected primary-expression before &#x27;)&#x27; token
  148 |     _start = (uint8_t*)ptr;
      |                       ^
/build/source/common/BumpPtrAllocator.cpp:149:5: error: &#x27;_data&#x27; was not declared in this scope
  149 |     _data = _start;
      |     ^~~~~
/build/source/common/BumpPtrAllocator.cpp: In member function &#x27;void BumpPtrAllocatorSlab::reset()&#x27;:
/build/source/common/BumpPtrAllocator.cpp:153:5: error: &#x27;_data&#x27; was not declared in this scope
  153 |     _data = _start;
      |     ^~~~~
/build/source/common/BumpPtrAllocator.cpp:153:13: error: &#x27;_start&#x27; was not declared in this scope
  153 |     _data = _start;
      |             ^~~~~~
make[2]: *** [common/CMakeFiles/turing_common_s.dir/build.make:359: common/CMakeFiles/turing_common_s.dir/BumpPtrAllocator.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1469: common/CMakeFiles/turing_common_s.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
