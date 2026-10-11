From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: audacity
Date: Sun, 11 Oct 2026 20:11:59 +0000
Message-ID: <572942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572942
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

NOTE: This is on staging-next

- Try to build the package.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/348653557

### Relevant log output
```console
FAILED: [code=1] muse/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx.o 
/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/g++ -DAU4_APP_TITLE_VERSION="\"Audacity 4.0\"" -DINSTALL_PREFIX=\"/nix/store/kmhvs5yallyx7mp1p040gwqdv3cjcnvc-audacity-4.0.0\" -DKORS_LOGGER_QT_SUPPORT -DNDEBUG -DQT_CONCURRENT_SUPPORTED -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGL_LIB -DQT_QMLINTEGRATION_LIB -DQT_QML_LIB -DQT_QPROCESS_SUPPORTED -DQT_QUICK_LIB -DQT_SUPPORT -I/build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions -I/build/audacity-4.0.0/muse/framework/extensions/qml/Muse/Extensions -I/build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/muse_extensions_qml_autogen/include -I/build/audacity-4.0.0/build -I/build/audacity-4.0.0/src -I/build/audacity-4.0.0/muse -I/build/audacity-4.0.0/muse/framework -I/build/audacity-4.0.0/muse/framework/global -I/googletest/googletest/include -I/build/audacity-4.0.0/muse/src -I/build/audacity-4.0.0/muse/src/framework -I/build/audacity-4.0.0/muse/src/framework/global -I/build/audacity-4.0.0/muse/framework/extensions -I/build/audacity-4.0.0/muse/framework/extensions/qml/Muse/Extensions/devtools -isystem /nix/store/6372bscazsfvri7jhq41gg9ij97sagsh-qtdeclarative-6.12.0/include/QtQml -isystem /nix/store/2q5jfxwrz9mazwyshzipysza66l6l65f-qtbase-6.12.0/include/QtCore -isystem /nix/store/2q5jfxwrz9mazwyshzipysza66l6l65f-qtbase-6.12.0/mkspecs/linux-g++ -isystem /nix/store/6372bscazsfvri7jhq41gg9ij97sagsh-qtdeclarative-6.12.0/include/QtQmlIntegration -isystem /nix/store/2q5jfxwrz9mazwyshzipysza66l6l65f-qtbase-6.12.0/include/QtNetwork -isystem /nix/store/2q5jfxwrz9mazwyshzipysza66l6l65f-qtbase-6.12.0/include/QtGui -isystem /nix/store/6372bscazsfvri7jhq41gg9ij97sagsh-qtdeclarative-6.12.0/include/QtQuick -isystem /nix/store/2q5jfxwrz9mazwyshzipysza66l6l65f-qtbase-6.12.0/include/QtOpenGL -O2 -std=gnu++17 -Wall -Wextra -fPIC -Winvalid-pch -include /build/audacity-4.0.0/build/muse/framework/pch/CMakeFiles/muse_pch.dir/cmake_pch.hxx -MD -MT muse/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx.o -MF muse/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx.o.d -o muse/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx.o -c /build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx
In file included from /build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx:28:
/build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionErrorMessage_qml.cpp: In function 'QQmlPrivate::AOTLookupValidation::LookupSignatures QmlCacheGeneratedCode::_qt_qml_Muse_Extensions_ExtensionErrorMessage_qml::expectedLookupSignatures()':
/build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionErrorMessage_qml.cpp:27:19: error: reference to 'Type' is ambiguous
   27 |         { Lookup{ Type{ u"Muse.UiComponents"_s, u"StyledTextLabel"_s, u""_s, IsComposite::Yes, IsIC::No }, u"parent"_s, u""_s }, PropertySignature{ Type{ u""_s, u"QQuickItem"_s, u""_s, IsComposite::No, IsIC::No }, 0 } },
      |                   ^~~~
  • there are 2 candidates
In file included from /build/audacity-4.0.0/muse/framework/extensions/iextensionsprovider.h:32,
                 from /build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/muse_extensions_qml_autogen/MY5INV344T/../../../../../../../../../muse/framework/extensions/qml/Muse/Extensions/devtools/devextensionslistmodel.h:29,
                 from /build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/muse_extensions_qml_autogen/MY5INV344T/moc_devextensionslistmodel.cpp:9,
                 from /build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/muse_extensions_qml_autogen/mocs_compilation.cpp:3,
                 from /build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/CMakeFiles/muse_extensions_qml.dir/Unity/unity_0_cxx.cxx:4:
    • candidate 1: 'enum class muse::extensions::Type'
      /build/audacity-4.0.0/muse/framework/extensions/extensionstypes.h:88:12:
         88 | enum class Type {
            |            ^~~~
In file included from /nix/store/6372bscazsfvri7jhq41gg9ij97sagsh-qtdeclarative-6.12.0/include/QtQml/qqml.h:8,
                 from /nix/store/6372bscazsfvri7jhq41gg9ij97sagsh-qtdeclarative-6.12.0/include/QtQml/qqmlengine.h:12,
                 from /nix/store/6372bscazsfvri7jhq41gg9ij97sagsh-qtdeclarative-6.12.0/include/QtQml/QQmlEngine:1,
                 from /build/audacity-4.0.0/muse/buildscripts/pch/pch.h:122,
                 from /build/audacity-4.0.0/build/muse/framework/pch/CMakeFiles/muse_pch.dir/cmake_pch.hxx:5,
                 from <command-line>:
    • candidate 2: 'struct QQmlPrivate::AOTLookupValidation::Type'
      /nix/store/6372bscazsfvri7jhq41gg9ij97sagsh-qtdeclarative-6.12.0/include/QtQml/qqmlprivate.h:1317:12:
       1317 |     struct Type
            |            ^~~~
/build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionErrorMessage_qml.cpp:27:23: error: expected '}' before '{' token
   27 |         { Lookup{ Type{ u"Muse.UiComponents"_s, u"StyledTextLabel"_s, u""_s, IsComposite::Yes, IsIC::No }, u"parent"_s, u""_s }, PropertySignature{ Type{ u""_s, u"QQuickItem"_s, u""_s, IsComposite::No, IsIC::No }, 0 } },
      |                 ~     ^
/build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionErrorMessage_qml.cpp:27:23: note: probably missing a comma or an operator before
/build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionErrorMessage_qml.cpp:27:149: error: reference to 'Type' is ambiguous
   27 |         { Lookup{ Type{ u"Muse.UiComponents"_s, u"StyledTextLabel"_s, u""_s, IsComposite::Yes, IsIC::No }, u"parent"_s, u""_s }, PropertySignature{ Type{ u""_s, u"QQuickItem"_s, u""_s, IsComposite::No, IsIC::No }, 0 } },
      |                                                                                                                                                     ^~~~
  • there are 2 candidates
    • candidate 1: 'enum class muse::extensions::Type'
      /build/audacity-4.0.0/muse/framework/extensions/extensionstypes.h:88:12:
         88 | enum class Type {
            |            ^~~~
    • candidate 2: 'struct QQmlPrivate::AOTLookupValidation::Type'
      /nix/store/6372bscazsfvri7jhq41gg9ij97sagsh-qtdeclarative-6.12.0/include/QtQml/qqmlprivate.h:1317:12:
       1317 |     struct Type
            |            ^~~~
/build/audacity-4.0.0/build/muse/framework/extensions/qml/Muse/Extensions/.rcc/qmlcache/muse_extensions_qml_ExtensionErrorMessage_qml.cpp:27:153: error: expected '}' before '{' token
   27 |         { Lookup{ Type{ u"Muse.UiComponents"_s, u"StyledTextLabel"_s, u""_s, IsComposite::Yes, IsIC::No }, u"parent"_s, u""_s }, PropertySignature{ Type{ u""_s, u"QQuickItem"_s, u""_s, IsComposite::No, IsIC::No }, 0 } },
      |                                                                                                                                                   ~     ^
<very long continuation>
```
### Additional context

This is on staging-next

full log from a local build on `x86-64-linux`:

[slsd4c5ija5gjjl92mh8279297wpzfjw-audacity-4.0.0.drv.log](https://github.com/user-attachments/files/33313014/slsd4c5ija5gjjl92mh8279297wpzfjw-audacity-4.0.0.drv.log)

qmlcache files:

[qmlcache.zip](https://github.com/user-attachments/files/33313717/qmlcache.zip)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.05 (Yarara), 26.05.20261010.6fcc160`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/hbd89dn4si5jb3imhymh1bapmf7i5jc4-source`

### Notify maintainers

@johnrichardrinehart @veprbl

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
GitHub: https://github.com/NixOS/nixpkgs/issues/572942
