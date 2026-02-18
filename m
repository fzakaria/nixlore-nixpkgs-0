From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kde-rounded-corners
Date: Wed, 18 Feb 2026 18:43:31 +0000
Message-ID: <491834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491834
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Rounded corners fails to build with plasma 6.6 ( #479797 )

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321932797

### Relevant log output
```console
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j24 SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash
[  0%] Built target kwin_shapecorners_config_autogen_timestamp_deps
[  7%] Built target kwin4_effect_shapecorners_autogen_timestamp_deps
[  7%] Merging shapecorners.glsl: shapecorners.frag and shapecorners_core.frag
[  7%] Generating ts...
[ 11%] Generating mo...
[ 14%] Automatic MOC for target kwin_shapecorners_config
[ 14%] Built target tsfiles-c6c982d6d77100c27994fbb1f90961ea
[ 18%] Automatic MOC for target kwin4_effect_shapecorners
[ 18%] Built target shaders
[ 18%] Built target pofiles-c6c982d6d77100c27994fbb1f90961ea
[ 18%] Built target kwin_shapecorners_config_autogen
[ 25%] Generating ui_KCM.h
[ 25%] Generating kwineffects_interface.cpp, kwineffects_interface.h
[ 29%] Generating Config.h, Config.cpp
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switchedDetected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
 to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 33%] Generating moc_kwineffects_interface.cpp
[ 37%] Building CXX object src/kcm/CMakeFiles/kwin_shapecorners_config.dir/kwin_shapecorners_config_autogen/mocs_compilation.cpp.o
[ 40%] Building CXX object src/kcm/CMakeFiles/kwin_shapecorners_config.dir/Config.cpp.o
[ 51%] Building CXX object src/kcm/CMakeFiles/kwin_shapecorners_config.dir/KCM.cpp.o
[ 51%] Building CXX object src/kcm/CMakeFiles/kwin_shapecorners_config.dir/plugin.cpp.o
[ 51%] Building CXX object src/kcm/CMakeFiles/kwin_shapecorners_config.dir/kwineffects_interface.cpp.o
[ 51%] Built target kwin4_effect_shapecorners_autogen
[ 55%] Generating Config.h, Config.cpp
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 59%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/kwin4_effect_shapecorners_autogen/mocs_compilation.cpp.o
[ 66%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/TileChecker.cpp.o
[ 66%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/Effect.cpp.o
[ 70%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/WindowConfig.cpp.o
[ 74%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/Window.cpp.o
[ 88%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/Shader.cpp.o
[ 88%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/plugin.cpp.o
[ 88%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/WindowManager.cpp.o
[ 88%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/Animation.cpp.o
[ 92%] Building CXX object src/CMakeFiles/kwin4_effect_shapecorners.dir/Config.cpp.o


In file included from /build/source/build/src/kwin4_effect_shapecorners_autogen/EWIEGA46WW/moc_Effect.cpp:9,
                 from /build/source/build/src/kwin4_effect_shapecorners_autogen/mocs_compilation.cpp:2:
/build/source/build/src/kwin4_effect_shapecorners_autogen/EWIEGA46WW/../../../../src/Effect.h:93:14: error: 'void ShapeCorners::Effect::drawWindow(const KWin::RenderTarget&, const KWin::RenderViewport&, KWin::EffectWindow*, int, const QRegion&, KWin::WindowPaintData&)' marked 'override', but does not override
   93 |         void drawWindow(const KWin::RenderTarget &RenderTarget, const KWin::RenderViewport &viewport,
      |              ^~~~~~~~~~
In file included from /build/source/src/plugin.cpp:9:
/build/source/src/Effect.h:93:14: error: 'void ShapeCorners::Effect::drawWindow(const KWin::RenderTarget&, const KWin::RenderViewport&, KWin::EffectWindow*, int, const QRegion&, KWin::WindowPaintData&)' marked 'override', but does not override
   93 |         void drawWindow(const KWin::RenderTarget &RenderTarget, const KWin::RenderViewport &viewport,
      |              ^~~~~~~~~~
In file included from /build/source/src/Effect.cpp:20:
/build/source/src/Effect.h:93:14: error: 'void ShapeCorners::Effect::drawWindow(const KWin::RenderTarget&, const KWin::RenderViewport&, KWin::EffectWindow*, int, const QRegion&, KWin::WindowPaintData&)' marked 'override', but does not override
   93 |         void drawWindow(const KWin::RenderTarget &RenderTarget, const KWin::RenderViewport &viewport,
      |              ^~~~~~~~~~
/build/source/src/Effect.cpp: In member function 'virtual void ShapeCorners::Effect::prePaintWindow(KWin::RenderView*, KWin::EffectWindow*, KWin::WindowPrePaintData&, std::chrono::milliseconds)':
/build/source/src/Effect.cpp:162:27: error: no match for 'operator-=' (operand types are 'KWin::Region' and 'QRegion')
  162 |         data.deviceOpaque -= reg;
      |         ~~~~~~~~~~~~~~~~~~^~~~~~
/build/source/src/Effect.cpp:162:27: note: there are 2 candidates
In file included from /nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/effect/effect.h:12,
                 from /nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/effect/offscreeneffect.h:9,
                 from /build/source/src/Effect.h:26:
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/core/region.h:656:16: note: candidate 1: 'KWin::Region& KWin::Region::operator-=(const KWin::Region&)'
  656 | inline Region &Region::operator-=(const Region &other)
      |                ^~~~~~
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/core/region.h:656:49: note: no known conversion for argument 1 from 'QRegion' to 'const KWin::Region&'
  656 | inline Region &Region::operator-=(const Region &other)
      |                                   ~~~~~~~~~~~~~~^~~~~
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/core/region.h:662:16: note: candidate 2: 'KWin::Region& KWin::Region::operator-=(const KWin::Rect&)'
  662 | inline Region &Region::operator-=(const Rect &other)
      |                ^~~~~~
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/core/region.h:662:47: note: no known conversion for argument 1 from 'QRegion' to 'const KWin::Rect&'
  662 | inline Region &Region::operator-=(const Rect &other)
      |                                   ~~~~~~~~~~~~^~~~~
/build/source/src/Effect.cpp:163:26: error: no match for 'operator+=' (operand types are 'KWin::Region' and 'QRegion')
  163 |         data.devicePaint += reg;
      |         ~~~~~~~~~~~~~~~~~^~~~~~
/build/source/src/Effect.cpp:163:26: note: there are 7 candidates
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/core/region.h:644:16: note: candidate 1: 'KWin::Region& KWin::Region::operator+=(const KWin::Region&)'
  644 | inline Region &Region::operator+=(const Region &other)
      |                ^~~~~~
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/core/region.h:644:49: note: no known conversion for argument 1 from 'QRegion' to 'const KWin::Region&'
  644 | inline Region &Region::operator+=(const Region &other)
      |                                   ~~~~~~~~~~~~~~^~~~~
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/core/region.h:650:16: note: candidate 2: 'KWin::Region& KWin::Region::operator+=(const KWin::Rect&)'
  650 | inline Region &Region::operator+=(const Rect &other)
      |                ^~~~~~
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/core/region.h:650:47: note: no known conversion for argument 1 from 'QRegion' to 'const KWin::Rect&'
  650 | inline Region &Region::operator+=(const Rect &other)
      |                                   ~~~~~~~~~~~~^~~~~
In file included from /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstring.h:1792,
                 from /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qobject.h:11,
                 from /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/QObject:1,
                 from /build/source/src/Effect.h:22:
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstringbuilder.h:448:13: note: candidate 3: 'template<class A, class B> QByteArray& operator+=(QByteArray&, const QStringBuilder<LHS, RHS>&)'
  448 | QByteArray &operator+=(QByteArray &a, const QStringBuilder<A, B> &b)
      |             ^~~~~~~~
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstringbuilder.h:448:13: note: template argument deduction/substitution failed:
/build/source/src/Effect.cpp:163:29: note:   'QRegion' is not derived from 'const QStringBuilder<LHS, RHS>'
  163 |         data.devicePaint += reg;
      |                             ^~~
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstringbuilder.h:455:10: note: candidate 4: 'template<class A, class B> QString& operator+=(QString&, const QStringBuilder<LHS, RHS>&)'
  455 | QString &operator+=(QString &a, const QStringBuilder<A, B> &b)
      |          ^~~~~~~~
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstringbuilder.h:455:10: note: template argument deduction/substitution failed:
/build/source/src/Effect.cpp:163:29: note:   'QRegion' is not derived from 'const QStringBuilder<LHS, RHS>'
  163 |         data.devicePaint += reg;
      |                             ^~~
In file included from /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstring.h:1793:
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstringconverter.h:179:10: note: candidate 5: 'template<class T> QString& operator+=(QString&, const QStringDecoder::EncodedData<T>&)'
  179 | QString &operator+=(QString &a, const QStringDecoder::EncodedData<T> &b)
      |          ^~~~~~~~
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstringconverter.h:179:10: note: template argument deduction/substitution failed:
/build/source/src/Effect.cpp:163:29: note:   'QRegion' is not derived from 'const QStringDecoder::EncodedData<T>'
  163 |         data.devicePaint += reg;
      |                             ^~~
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstringconverter.h:190:13: note: candidate 6: 'template<class T> QByteArray& operator+=(QByteArray&, const QStringEncoder::DecodedData<T>&)'
  190 | QByteArray &operator+=(QByteArray &a, const QStringEncoder::DecodedData<T> &b)
      |             ^~~~~~~~
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qstringconverter.h:190:13: note: template argument deduction/substitution failed:
/build/source/src/Effect.cpp:163:29: note:   'QRegion' is not derived from 'const QStringEncoder::DecodedData<T>'
  163 |         data.devicePaint += reg;
      |                             ^~~
In file included from /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qdebug.h:42,
                 from /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qvariant.h:13,
                 from /nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/QVariant:1,
                 from /nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/effect/globals.h:17,
                 from /nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/effect/effect.h:13:
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qmap.h:1610:19: note: candidate 7: 'template<class Key, class T> QMultiMap<Key, T> operator+=(QMultiMap<Key, T>&, const QMultiMap<Key, T>&)'
 1610 | QMultiMap<Key, T> operator+=(QMultiMap<Key, T> &lhs, const QMultiMap<Key, T> &rhs)
      |                   ^~~~~~~~
/nix/store/kavwy4v9p1jhf952dzipkjj5l1hjx110-qtbase-6.10.1/include/QtCore/qmap.h:1610:19: note: template argument deduction/substitution failed:
/build/source/src/Effect.cpp:163:29: note:   'KWin::Region' is not derived from 'QMultiMap<Key, T>'
  163 |         data.devicePaint += reg;
      |                             ^~~
/build/source/src/Effect.cpp: In member function 'void ShapeCorners::Effect::drawWindow(const KWin::RenderTarget&, const KWin::RenderViewport&, KWin::EffectWindow*, int, const QRegion&, KWin::WindowPaintData&)':
/build/source/src/Effect.cpp:205:76: error: cannot convert 'const QRegion' to 'const KWin::Region&'
  205 |         OffscreenEffect::drawWindow(renderTarget, viewport, kwindow, mask, region, data);
      |                                                                            ^~~~~~
      |                                                                            |
      |                                                                            const QRegion
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/effect/offscreeneffect.h:44:133: note: initializing argument 5 of 'virtual void KWin::OffscreenEffect::drawWindow(const KWin::RenderTarget&, const KWin::RenderViewport&, KWin::EffectWindow*, int, const KWin::Region&, KWin::WindowPaintData&)'
   44 |     void drawWindow(const RenderTarget &renderTarget, const RenderViewport &viewport, EffectWindow *window, int mask, const Region &deviceRegion, WindowPaintData &data) override;
      |                                                                                                                       ~~~~~~~~~~~~~~^~~~~~~~~~~~
/build/source/src/Effect.cpp:231:72: error: cannot convert 'const QRegion' to 'const KWin::Region&'
  231 |     OffscreenEffect::drawWindow(renderTarget, viewport, kwindow, mask, region, data);
      |                                                                        ^~~~~~
      |                                                                        |
      |                                                                        const QRegion
/nix/store/hyrbwm2pk4jqi846nrgikjyi6wnl0ixw-kwin-6.6.0-dev/include/kwin/effect/offscreeneffect.h:44:133: note: initializing argument 5 of 'virtual void KWin::OffscreenEffect::drawWindow(const KWin::RenderTarget&, const KWin::RenderViewport&, KWin::EffectWindow*, int, const KWin::Region&, KWin::WindowPaintData&)'
   44 |     void drawWindow(const RenderTarget &renderTarget, const RenderViewport &viewport, EffectWindow *window, int mask, const Region &deviceRegion, WindowPaintData &data) override;
      |                                                                                                                       ~~~~~~~~~~~~~~^~~~~~~~~~~~
make[2]: *** [src/CMakeFiles/kwin4_effect_shapecorners.dir/build.make:200: src/CMakeFiles/kwin4_effect_shapecorners.dir/plugin.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [src/CMakeFiles/kwin4_effect_shapecorners.dir/build.make:88: src/CMakeFiles/kwin4_effect_shapecorners.dir/kwin4_effect_shapecorners_autogen/mocs_compilation.cpp.o] Error 1
make[2]: *** [src/CMakeFiles/kwin4_effect_shapecorners.dir/build.make:102: src/CMakeFiles/kwin4_effect_shapecorners.dir/Effect.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:325: src/CMakeFiles/kwin4_effect_shapecorners.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 96%] Linking CXX shared module ../../bin/kwin/effects/configs/kwin_shapecorners_config.so
[ 96%] Built target kwin_shapecorners_config
make: *** [Makefile:156: all] Error 2
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`
```
### Notify maintainers

@devusb

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491834
