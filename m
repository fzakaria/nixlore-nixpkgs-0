From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Thu, 04 Dec 2025 22:35:28 +0000
Message-ID: <444337.c3614595518@nixpkgs.nixlore.dev>
In-Reply-To: <444337@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#issuecomment-3614595518
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The links you provided, (https://hydra.nixos.org/build/313318701 and https://hydra.nixos.org/build/313318699) are about the current faust version, 2.79.3, as far as I can tell.

Yes, that is my point: the current version is not broken on Darwin, and this version is.

Here are the results on the [community builders](https://nix-community.org/community-builders/) (so, no GitHub network issues):

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444337`
Commit: `6c7c513e9196e21a77285f10401191135bfe6c4e`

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
### `x86_64-darwin`

  :x: 5 packages failed to build:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

---

Error logs: `x86_64-darwin`

faust
<pre>  143 |     wasm_dsp_factory* fFactory;
      |                       ^
7 warnings generated.
[ 57%] Building CXX object CMakeFiles/faust.dir/nix/var/nix/builds/nix-4057-1035136131/source/compiler/generator/wasm/wasm_errormsg.cpp.o
[ 57%] Building CXX object CMakeFiles/staticlib.dir/nix/var/nix/builds/nix-4057-1035136131/source/compiler/generator/wasm/wast_code_container.cpp.o
[ 57%] Building CXX object CMakeFiles/faust.dir/nix/var/nix/builds/nix-4057-1035136131/source/compiler/generator/wasm/wast_code_container.cpp.o
[ 57%] Linking CXX static library /nix/var/nix/builds/nix-4057-1035136131/source/build/lib/libfaust.a
/nix/store/fvj17s7clsf2n4rhyq0qqcrqhzybdqrz-clang-wrapper-21.1.2/bin/ranlib: file: /nix/var/nix/builds/nix-4057-1035136131/source/build/lib/libfaust.a(clang_code_container.cpp.o) has no symbols
/nix/store/fvj17s7clsf2n4rhyq0qqcrqhzybdqrz-clang-wrapper-21.1.2/bin/ranlib: file: /nix/var/nix/builds/nix-4057-1035136131/source/build/lib/libfaust.a(wasm_errormsg.cpp.o) has no symbols
Embed LLVM static libraries with libfaust
ls: cannot access &#x27;/lib*.a&#x27;: No such file or directory
/nix/store/lbkni2ik42yc5hic017z8r6h5gn1gy04-bash-5.3p3/bin/bash: line 1: libtool: command not found
make[3]: *** [Make.llvm.static:51: lib/libfaustwithllvm.a] Error 127
make[2]: *** [CMakeFiles/staticlib.dir/build.make:3543: /nix/var/nix/builds/nix-4057-1035136131/source/build/lib/libfaust.a] Error 2
make[2]: *** Deleting file &#x27;/nix/var/nix/builds/nix-4057-1035136131/source/build/lib/libfaust.a&#x27;
make[1]: *** [CMakeFiles/Makefile2:248: CMakeFiles/staticlib.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 57%] Linking CXX executable /nix/var/nix/builds/nix-4057-1035136131/source/build/bin/faust
[ 57%] Built target faust
make: *** [Makefile:156: all] Error 2</pre>

---

Error logs: `aarch64-darwin`

faust
<pre>In file included from /nix/var/nix/builds/nix-23145-3949897947/source/compiler/generator/wasm/wasm_dynamic_dsp_aux.hh:29:
/nix/var/nix/builds/nix-23145-3949897947/source/compiler/generator/wasm/wasm_dsp_aux.hh:143:23: warning: private field &#x27;fFactory&#x27; is not used [-Wunused-private-field]
  143 |     wasm_dsp_factory* fFactory;
      |                       ^
7 warnings generated.
[ 57%] Building CXX object CMakeFiles/faust.dir/nix/var/nix/builds/nix-23145-3949897947/source/compiler/generator/wasm/wasm_errormsg.cpp.o
[ 57%] Building CXX object CMakeFiles/staticlib.dir/nix/var/nix/builds/nix-23145-3949897947/source/compiler/generator/wasm/wast_code_container.cpp.o
[ 57%] Building CXX object CMakeFiles/faust.dir/nix/var/nix/builds/nix-23145-3949897947/source/compiler/generator/wasm/wast_code_container.cpp.o
[ 57%] Linking CXX static library /nix/var/nix/builds/nix-23145-3949897947/source/build/lib/libfaust.a
Embed LLVM static libraries with libfaust
ls: cannot access &#x27;/lib*.a&#x27;: No such file or directory
/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash: line 1: libtool: command not found
make[3]: *** [Make.llvm.static:51: lib/libfaustwithllvm.a] Error 127
make[2]: *** [CMakeFiles/staticlib.dir/build.make:3543: /nix/var/nix/builds/nix-23145-3949897947/source/build/lib/libfaust.a] Error 2
make[2]: *** Deleting file &#x27;/nix/var/nix/builds/nix-23145-3949897947/source/build/lib/libfaust.a&#x27;
make[1]: *** [CMakeFiles/Makefile2:248: CMakeFiles/staticlib.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 57%] Linking CXX executable /nix/var/nix/builds/nix-23145-3949897947/source/build/bin/faust
[ 57%] Built target faust
make: *** [Makefile:156: all] Error 2</pre>
