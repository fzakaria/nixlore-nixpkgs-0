From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] espeak-ng: 1.51.1 -> 1.52.0; piper-tts: 2023.11.14-2 -> 1.3.0; piper-train: drop
Date: Wed, 03 Sep 2025 15:03:07 +0000
Message-ID: <439761.c3249635316@nixpkgs.nixlore.dev>
In-Reply-To: <439761@nixpkgs.nixlore.dev>
References: <439761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439761#issuecomment-3249635316
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439761`
Commit: `36ed6c3c876cb7fdd38837c0a7ef1091ea1d510c`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 28 packages failed to build:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- calibre
- cat9-wrapped
- durden-wrapped
- ekho
- espeakup
- jogger
- local-ai
- piper-phonemize
- pipeworld-wrapped
- prio-wrapped
- python312Packages.espeak-phonemizer
- python312Packages.espeak-phonemizer.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- python313Packages.espeak-phonemizer
- python313Packages.espeak-phonemizer.dist
- python313Packages.piper-phonemize
- python313Packages.piper-phonemize.dist
- speechd
- unbook
- wordbook
- xarcan

  :white_check_mark: 27 packages built:

- chickenPackages_5.chickenEggs.espeak
- emacspeak
- espeak (espeak-ng)
- gruut (python313Packages.gruut)
- gruut-ipa (python313Packages.gruut-ipa)
- gruut-ipa.dist (python313Packages.gruut-ipa.dist)
- gruut.dist (python313Packages.gruut.dist)
- klavaro
- mob
- phonemizer (python313Packages.phonemizer)
- phonemizer.dist (python313Packages.phonemizer.dist)
- piper-tts
- piper-tts.dist
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.misaki
- python312Packages.misaki.dist
- python312Packages.phonemizer
- python312Packages.phonemizer.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.misaki
- python313Packages.misaki.dist

---

Error logs: `x86_64-linux`

arcan
<pre>/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0xd07): undefined reference to `ucd_isspace'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(translateword.c.o): in function `TranslateWord3':
(.text+0x13e0): undefined reference to `ucd_isalpha'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x1912): undefined reference to `ucd_isdigit'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x2515): undefined reference to `ucd_isalpha'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x2770): undefined reference to `ucd_isalpha'
collect2: error: ld returned 1 exit status
make[2]: *** [frameserver/decode/CMakeFiles/afsrv_decode.dir/build.make:306: afsrv_decode] Error 1
make[1]: *** [CMakeFiles/Makefile2:1387: frameserver/decode/CMakeFiles/afsrv_decode.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 46%] Linking C shared library libarcan_a12.so
[ 46%] Built target arcan_a12
-- openal_lwa build command succeeded.  See also /build/source/build/openal_lwa-prefix/src/openal_lwa-stamp/openal_lwa-build-*.log
[ 46%] Performing install step for 'openal_lwa'
-- openal_lwa install command succeeded.  See also /build/source/build/openal_lwa-prefix/src/openal_lwa-stamp/openal_lwa-install-*.log
[ 47%] Completed 'openal_lwa'
[ 47%] Built target openal_lwa
[ 47%] Linking C static library libsqlite3.a
[ 47%] Built target sqlite3
make: *** [Makefile:136: all] Error 2</pre>

calibre
<pre>Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/mh2rq1j81h9brj0f04f0blngds0sn4bg-calibre-8.7.0.tar.xz
source root is calibre-8.7.0
setting SOURCE_DATE_EPOCH to timestamp 1752810077 of file "calibre-8.7.0/update-on-ox"
Running phase: patchPhase
applying patch /nix/store/f8s3hfx2g9vp1b00gvix1ra4wxsldr98-0001-only-plugin-update.patch
patching file src/calibre/gui2/update.py
applying patch /nix/store/pw6ahmbigy2n0p0y0a7faswy2bv9g20y-0007-Hardening-Qt-code.patch
patching file setup/build.py
Hunk #2 succeeded at 735 (offset 1 line).
applying patch /nix/store/myrf47p5l5hmwphi1x61g3555bj8806v-dont_build_unrar_plugin.patch
patching file src/calibre/ebooks/metadata/archive.py
Hunk #1 succeeded at 100 (offset 1 line).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j10
ninja: error: loading 'build.ninja': No such file or directory</pre>

ekho
<pre>/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(voices.c.o): in function `espeak_ng_SetVoiceByFile':
(.text+0x2779): undefined reference to `ucd_tolower'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(voices.c.o): in function `espeak_ng_SetVoiceByName':
(.text+0x3399): undefined reference to `ucd_tolower'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(sPlayer.c.o): in function `KlattInitSP':
(.text+0x2ea): undefined reference to `speechPlayer_initialize'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(sPlayer.c.o): in function `KlattFiniSP':
(.text+0x311): undefined reference to `speechPlayer_terminate'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(sPlayer.c.o): in function `KlattResetSP':
(.text+0x351): undefined reference to `speechPlayer_terminate'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x366): undefined reference to `speechPlayer_initialize'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(sPlayer.c.o): in function `Wavegen_KlattSP':
(.text+0x3db): undefined reference to `speechPlayer_synthesize'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x6e8): undefined reference to `speechPlayer_queueFrame'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x7b5): undefined reference to `speechPlayer_queueFrame'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x7df): undefined reference to `speechPlayer_queueFrame'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x842): undefined reference to `speechPlayer_queueFrame'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x865): undefined reference to `speechPlayer_queueFrame'
collect2: error: ld returned 1 exit status
make: *** [Makefile:590: test_ekho] Error 1</pre>

espeakup
<pre>(.text+0x2ea): undefined reference to `speechPlayer_initialize'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(sPlayer.c.o): in function `KlattFiniSP':
(.text+0x311): undefined reference to `speechPlayer_terminate'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(sPlayer.c.o): in function `KlattResetSP':
(.text+0x351): undefined reference to `speechPlayer_terminate'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x366): undefined reference to `speechPlayer_initialize'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(sPlayer.c.o): in function `Wavegen_KlattSP':
(.text+0x3db): undefined reference to `speechPlayer_synthesize'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x6e8): undefined reference to `speechPlayer_queueFrame'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x7b5): undefined reference to `speechPlayer_queueFrame'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x7df): undefined reference to `speechPlayer_queueFrame'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x842): undefined reference to `speechPlayer_queueFrame'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x865): undefined reference to `speechPlayer_queueFrame'
collect2: error: ld returned 1 exit status
[10/10] Generating doc/man with a custom command
Source locally installed gems is ignoring #<Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=racc version=1.7.3 platform=ruby> because it is missing extensions
Source locally installed gems is ignoring #<Bundler::StubSpecification name=debug version=1.9.2 platform=ruby> because it is missing extensions
     roff: doc/espeakup.8
ninja: build stopped: subcommand failed.</pre>

jogger
<pre>     |  ^^^^^^^^
hint: Use [class@AlertDialog].

warning: Adw.PreferencesWindow is deprecated
at ../data/ui/voice_announcements.blp line 4 column 32:
   4 |template $VoiceAnnouncements : Adw.PreferencesWindow {
     |                               ^^^^^^^^^^^^^^^^^^^^^
hint: Use [class@PreferencesDialog].

warning: Adw.PreferencesWindow is deprecated
at ../data/ui/voice_announcement_triggers.blp line 16 column 39:
  16 |template $VoiceAnnouncementTriggers : Adw.PreferencesWindow {
     |                                      ^^^^^^^^^^^^^^^^^^^^^
hint: Use [class@PreferencesDialog].

[17/18] Generating data/jogger_gresource with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
FAILED: [code=101] src/jogger
/nix/store/xbp2j3z0lhizr5vvzff4dgdcxgs8i2w7-coreutils-9.7/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/nhzjlz4533ancqnkb8jcn6abl1q9n7s4-cargo-1.89.0/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/jogger src/jogger
ninja: build stopped: subcommand failed.</pre>

piper-phonemize
<pre>/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `ucd_isalpha'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `sonicSetSpeed'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `ucd_toupper'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `sonicCreateStream'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `speechPlayer_terminate'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `speechPlayer_initialize'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `sonicDestroyStream'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `speechPlayer_synthesize'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `sonicWriteShortToStream'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `sonicFlushStream'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `ucd_isalnum'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `audio_object_flush'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `ucd_lookup_category'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `audio_object_drain'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `ucd_tolower'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: libpiper_phonemize.so.1.2.0: undefined reference to `ucd_islower'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/piper_phonemize_exe.dir/build.make:118: piper_phonemize] Error 1
make[1]: *** [CMakeFiles/Makefile2:125: CMakeFiles/piper_phonemize_exe.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

python312Packages.espeak-phonemizer
<pre>        class _FuncPtr(_CFuncPtr):
            _flags_ = flags
            _restype_ = self._func_restype_
        self._FuncPtr = _FuncPtr

        if handle is None:
>           self._handle = _dlopen(self._name, mode)
                           ^^^^^^^^^^^^^^^^^^^^^^^^^
E           OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.so: cannot open shared object file: No such file or directory

/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/ctypes/__init__.py:379: OSError
=========================== short test summary info ============================
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_en - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_keep_clause_breakers - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_keep_language_flags - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_no_stress - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_phoneme_separator - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_ssml - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_word_phoneme_separators - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
============================== 7 failed in 0.31s ===============================</pre>

python313Packages.espeak-phonemizer
<pre>        class _FuncPtr(_CFuncPtr):
            _flags_ = flags
            _restype_ = self._func_restype_
        self._FuncPtr = _FuncPtr

        if handle is None:
>           self._handle = _dlopen(self._name, mode)
                           ^^^^^^^^^^^^^^^^^^^^^^^^^
E           OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.so: cannot open shared object file: No such file or directory

/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/ctypes/__init__.py:390: OSError
=========================== short test summary info ============================
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_en - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_keep_clause_breakers - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_keep_language_flags - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_no_stress - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_phoneme_separator - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_ssml - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
FAILED tests/test_phonemizer.py::PhonemizerTestCase::test_word_phoneme_separators - OSError: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/l...
============================== 7 failed in 0.15s ===============================</pre>

speechd
<pre>/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x4dd0): undefined reference to `ucd_isupper'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x4de3): undefined reference to `ucd_islower'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x4f39): undefined reference to `ucd_toupper'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(translateword.c.o): in function `TranslateLetter':
(.text+0x5a9): undefined reference to `ucd_isupper'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x7e0): undefined reference to `ucd_isalpha'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0xd07): undefined reference to `ucd_isspace'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: /nix/store/0pxnqvscfk25ami1ydc5vr2lykq50d5i-espeak-ng-1.52.0/lib/libespeak-ng.a(translateword.c.o): in function `TranslateWord3':
(.text+0x13e0): undefined reference to `ucd_isalpha'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x1912): undefined reference to `ucd_isdigit'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x2515): undefined reference to `ucd_isalpha'
/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: (.text+0x2770): undefined reference to `ucd_isalpha'
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:1136: sd_skeleton0_espeak-ng-async-server] Error 1
make[3]: Leaving directory '/build/speech-dispatcher-0.12.1/src/modules'
make[2]: *** [Makefile:468: all-recursive] Error 1
make[2]: Leaving directory '/build/speech-dispatcher-0.12.1/src'
make[1]: *** [Makefile:636: all-recursive] Error 1
make[1]: Leaving directory '/build/speech-dispatcher-0.12.1'
make: *** [Makefile:499: all] Error 2</pre>
