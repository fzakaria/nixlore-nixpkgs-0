From: "VitorCBSB" <VitorCBSB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: musescore
Date: Tue, 20 Oct 2026 22:33:57 +0000
Message-ID: <576580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576580
X-GitHub-Login: VitorCBSB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixos-unstable#musescore`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350175400

### Relevant log output
```console
FAILED: [code=1] src/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx.o 
/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/g++ -DKORS_LOGGER_QT_SUPPORT -DKORS_PROFILER_ENABLED -DNDEBUG -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGL_LIB -DQT_QMLINTEGRATION_LIB -DQT_QML_LIB -DQT_QUICK_LIB -DQT_WIDGETS_LIB -I/build/source/build/src/framework/extensions/qml/Muse/Extensions -I/build/source/src/framework/extensions/qml/Muse/Extensions -I/build/source/build -I/build/source/src -I/build/source -I/build/source/framework -I/build/source/framework/global -I/build/source/framework/testing/thirdparty/googletest/googletest/include -I/build/source/src/framework -I/build/source/src/framework/global -I/build/source/src/framework/testing/thirdparty/googletest/googletest/include -I/build/source/src/framework/extensions -I/build/source/src/framework/extensions/qml/Muse/Extensions/devtools -isystem /nix/store/qfqa0b1fjxgl641xiwdhrlgbav6zr34a-qtdeclarative-6.12.0/include/QtQml -isystem /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/include/QtCore -isystem /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/mkspecs/linux-g++ -isystem /nix/store/qfqa0b1fjxgl641xiwdhrlgbav6zr34a-qtdeclarative-6.12.0/include/QtQmlIntegration -isystem /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/include/QtNetwork -isystem /build/source/build/src/framework/extensions/qml/Muse/Extensions/muse_extensions_qml_autogen/include -isystem /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/include/QtGui -isystem /nix/store/qfqa0b1fjxgl641xiwdhrlgbav6zr34a-qtdeclarative-6.12.0/include/QtQuick -isystem /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/include/QtOpenGL -isystem /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/include/QtWidgets -O3 -DNDEBUG -std=gnu++17 -Wall -Wextra -fPIC -Winvalid-pch -include /build/source/build/src/framework/pch/CMakeFiles/muse_pch.dir/cmake_pch.hxx -MD -MT src/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx.o -MF src/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx.o.d -o src/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx.o -c /build/source/build/src/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx
In file included from /build/source/build/src/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx:28:
/build/source/build/src/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionErrorMessage_qml.cpp: In function 'QQmlPrivate::AOTLookupValidation::LookupSignatures QmlCacheGeneratedCode::_qt_qml_Muse_Extensions_ExtensionErrorMessage_qml::expectedLookupSignatures()':
/build/source/build/src/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionErrorMessage_qml.cpp:27:19: error: reference to 'Type' is ambiguous
   27 |         { Lookup{ Type{ u"Muse.UiComponents"_s, u"StyledTextLabel"_s, u""_s, IsComposite::Yes, IsIC::No }, u"parent"_s, u""_s }, PropertySignature{ Type{ u""_s, u"QQuickItem"_s, u""_s, IsComposite::No, IsIC::No }, 0 } },
      |                   ^~~~
  • there are 2 candidates
In file included from /build/source/src/framework/extensions/iextensionsprovider.h:30,
                 from /build/source/build/src/framework/extensions/qml/Muse/Extensions/muse_extensions_qml_autogen/MY5INV344T/../../../../../../../../../src/framework/extensions/qml/Muse/Extensions/devtools/devextensionslistmodel.h:29,
                 from /build/source/build/src/framework/extensions/qml/Muse/Extensions/muse_extensions_qml_autogen/MY5INV344T/moc_devextensionslistmodel.cpp:9,
                 from /build/source/build/src/framework/extensions/qml/Muse/Extensions/muse_extensions_qml_autogen/mocs_compilation.cpp:3,
                 from /build/source/build/src/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx:4:
    • candidate 1: 'enum class muse::extensions::Type'
      /build/source/src/framework/extensions/extensionstypes.h:87:12:
         87 | enum class Type {
            |            ^~~~
In file included from /nix/store/qfqa0b1fjxgl641xiwdhrlgbav6zr34a-qtdeclarative-6.12.0/include/QtQml/qqml.h:8,
                 from /nix/store/qfqa0b1fjxgl641xiwdhrlgbav6zr34a-qtdeclarative-6.12.0/include/QtQml/qqmlengine.h:12,
                 from /nix/store/qfqa0b1fjxgl641xiwdhrlgbav6zr34a-qtdeclarative-6.12.0/include/QtQml/QQmlEngine:1,
                 from /build/source/buildscripts/pch/pch.h:122,
                 from /build/source/build/src/framework/pch/CMakeFiles/muse_pch.dir/cmake_pch.hxx:5,
                 from <command-line>:
    • candidate 2: 'struct QQmlPrivate::AOTLookupValidation::Type'
      /nix/store/qfqa0b1fjxgl641xiwdhrlgbav6zr34a-qtdeclarative-6.12.0/include/QtQml/qqmlprivate.h:1317:12:
       1317 |     struct Type
            |            ^~~~
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/jwmz7m1cnrwcg8x6nndy2k3sa63x9sbr-nixpkgs/nixpkgs`

### Notify maintainers

@vandenoever @doronbehar @sarunint

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576580
