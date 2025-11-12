From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan3: 3.9.0 -> 3.10.0
Date: Wed, 12 Nov 2025 10:19:59 +0000
Message-ID: <460649.c3521172844@nixpkgs.nixlore.dev>
In-Reply-To: <460649@nixpkgs.nixlore.dev>
References: <460649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460649#issuecomment-3521172844
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460649`
Commit: `618646b9b53fec08a7a0d2f170c5a0e116397dc7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rehex

  :white_check_mark: 27 packages built:

- biboumi
- botan3
- botan3.bin
- botan3.dev
- botan3.doc
- botan3.man
- botanEsdm
- botanEsdm.bin
- botanEsdm.dev
- botanEsdm.doc
- botanEsdm.man
- corectrl
- emiluaPlugins.botan
- esdm
- haskellPackages.botan-bindings
- haskellPackages.botan-bindings.doc
- haskellPackages.botan-low
- haskellPackages.botan-low.doc
- keepassxc
- python312Packages.botan3
- python312Packages.botan3.dist
- python313Packages.botan3
- python313Packages.botan3.dist
- qownnotes
- rnp
- rnp.dev
- rnp.lib

---

Error logs: `x86_64-linux`

rehex
<pre>      |                                 ^~~~~~~~
src/DocumentCtrl.cpp: In member function &#x27;virtual void REHex::DocumentCtrl::DataRegion::draw(REHex::DocumentCtrl&amp;, wxDC&amp;, int, int64_t)&#x27;:
src/DocumentCtrl.cpp:3489:32: warning: comparison of integer expressions of different signedness: &#x27;std::vector&lt;unsigned char&gt;::size_type&#x27; {aka &#x27;long unsigned int&#x27;} and &#x27;off_t&#x27; {aka &#x27;long int&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
 3489 |                 if(data.size() &lt; hsm_pre)
      |                    ~~~~~~~~~~~~^~~~~~~~~
make: *** [Makefile:731: src/StringPanel.release.o] Error 1
make: *** [Makefile:731: src/DocumentCtrl.release.o] Error 1
src/HierarchicalByteAccumulator.cpp: In member function &#x27;bool REHex::HierarchicalByteAccumulator::task_func()&#x27;:
src/HierarchicalByteAccumulator.cpp:378:36: warning: &#x27;chunk_offset&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  378 |                 working.clear_range(chunk_offset, chunk_length);
      |                 ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/HierarchicalByteAccumulator.cpp:305:15: note: &#x27;chunk_offset&#x27; was declared here
  305 |         off_t chunk_offset, chunk_length;
      |               ^~~~~~~~~~~~
src/HierarchicalByteAccumulator.cpp:378:36: warning: &#x27;chunk_length&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  378 |                 working.clear_range(chunk_offset, chunk_length);
      |                 ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/HierarchicalByteAccumulator.cpp:305:29: note: &#x27;chunk_length&#x27; was declared here
  305 |         off_t chunk_offset, chunk_length;
      |                             ^~~~~~~~~~~~</pre>
