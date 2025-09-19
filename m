From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.79.3 -> 2.81.10
Date: Fri, 19 Sep 2025 14:27:28 +0000
Message-ID: <444337.c3312424272@nixpkgs.nixlore.dev>
In-Reply-To: <444337@nixpkgs.nixlore.dev>
References: <444337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444337#issuecomment-3312424272
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444337`
Commit: `d24f4f2076a3fd68b36b6439d4ed68673e5c690b`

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
<pre>/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_distruction_dsp.a.p/meson-generated_kpp_distruction_dsp.cpp.o:(.data.rel.ro._ZTIN5boost9exceptionE[_ZTIN5boost9exceptionE]+0x0): undefined reference to `vtable for __cxxabiv1::__class_type_info&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_distruction_dsp.a.p/meson-generated_kpp_distruction_dsp.cpp.o:(.data.rel.ro._ZTIN5boost16exception_detail10clone_baseE[_ZTIN5boost16exception_detail10clone_baseE]+0x0): undefined reference to `vtable for __cxxabiv1::__class_type_info&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_distruction_dsp.a.p/meson-generated_kpp_distruction_dsp.cpp.o:(.data.rel.ro._ZTIN5boost10wrapexceptISt12length_errorEE[_ZTIN5boost10wrapexceptISt12length_errorEE]+0x0): undefined reference to `vtable for __cxxabiv1::__vmi_class_type_info&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_distruction_dsp.a.p/meson-generated_kpp_distruction_dsp.cpp.o:(.data.rel.ro._ZTIN5boost10wrapexceptISt12length_errorEE[_ZTIN5boost10wrapexceptISt12length_errorEE]+0x28): undefined reference to `typeinfo for std::length_error&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_distruction_dsp.a.p/meson-generated_kpp_distruction_dsp.cpp.o:(.data.rel.ro._ZTVN5boost10wrapexceptISt12length_errorEE[_ZTVN5boost10wrapexceptISt12length_errorEE]+0x50): undefined reference to `std::logic_error::what() const&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_distruction_dsp.a.p/meson-generated_kpp_distruction_dsp.cpp.o:(.data.rel.local.DW.ref.__gxx_personality_v0[DW.ref.__gxx_personality_v0]+0x0): undefined reference to `__gxx_personality_v0&#x27;
collect2: error: ld returned 1 exit status
[37/53] Compiling C++ object LADSPA/kpp_deadgate.so.p/meson-generated_kpp_deadgate_dsp.cpp.o
LADSPA/kpp_deadgate.so.p/kpp_deadgate_dsp.cpp:2757:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2757 | struct FAUST_API UI;
      |                  ^~
LADSPA/kpp_deadgate.so.p/kpp_deadgate_dsp.cpp:2758:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2758 | struct FAUST_API Meta;
      |                  ^~~~
[38/53] Compiling C++ object LV2/libkpp_bluedream_dsp.a.p/meson-generated_kpp_bluedream_dsp.cpp.o
[39/53] Compiling C++ object LV2/libkpp_deadgate_dsp.a.p/meson-generated_kpp_deadgate_dsp.cpp.o
[40/53] Compiling C++ object LV2/libkpp_octaver_dsp.a.p/meson-generated_kpp_octaver_dsp.cpp.o
[41/53] Compiling C++ object LV2/libkpp_fuzz_dsp.a.p/meson-generated_kpp_fuzz_dsp.cpp.o
[42/53] Compiling C++ object LV2/libkpp_single2humbucker_dsp.a.p/meson-generated_kpp_single2humbucker_dsp.cpp.o
ninja: build stopped: subcommand failed.</pre>
