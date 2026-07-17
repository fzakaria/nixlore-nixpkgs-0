From: "GnomedDev" <GnomedDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sfml
Date: Fri, 17 Jul 2026 07:35:27 +0000
Message-ID: <542841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542841
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Be on a aarch64-darwin device.
2. `nix build nixpkgs#sfml`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/338065905

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dziihyyris6x8ppmk6ri8pj8rnkd9hg7-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/share/doc/SFML -DCMAKE_INSTALL_INFODIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2/lib -DCMAKE_STRIP=/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/2ijv8f3p1jsd45b0p1v8ksfwm88zgq3n-sfml-3.0.2 -DBUILD_SHARED_LIBS:BOOL=TRUE -DSFML_INSTALL_PKGCONFIG_FILES:BOOL=TRUE -DSFML_MISC_INSTALL_PREFIX:STRING=share/SFML -DSFML_BUILD_FRAMEWORKS:BOOL=FALSE -DSFML_USE_SYSTEM_DEPS:BOOL=TRUE
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- The OBJC compiler identification is Clang 21.1.8
-- The OBJCXX compiler identification is Clang 21.1.8
-- Detecting OBJC compiler ABI info
-- Detecting OBJC compiler ABI info - done
-- Check for working OBJC compiler: /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting OBJCXX compiler ABI info
-- Detecting OBJCXX compiler ABI info - done
-- Check for working OBJCXX compiler: /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Found OpenGL: /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/OpenGL.framework  found components: OpenGL
-- Found Freetype: /nix/store/5bp7b8582rcglkn08zbkxq2dqzgc1905-freetype-2.14.3/lib/libfreetype.dylib
-- Found Vorbis: /nix/store/ckd8v9p4rhhalaiivnsrnmjmalrl1am7-libogg-1.3.6-dev/include
-- Found FLAC: /nix/store/wd4r7kimcw2p4rd27msqmwyplyk932hr-flac-1.5.0/lib/libFLAC.dylib
-- Configuring done (2.5s)
-- Generating done (0.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    SFML_MISC_INSTALL_PREFIX

[0m
-- Build files have been written to: /nix/var/nix/builds/nix-30988-1071263716/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j10 SHELL=/nix/store/5vmd3cqj6skjajg0yj9jl8dsddwp0700-bash-5.3p9/bin/bash
[  1%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/Err.cpp.o[0m
[  2%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/Clock.cpp.o[0m
[  3%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/FileInputStream.cpp.o[0m
[  4%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/Sleep.cpp.o[0m
[  5%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/MemoryInputStream.cpp.o[0m
[  7%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/Vector2.cpp.o[0m
[  7%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/Utils.cpp.o[0m
[  8%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/String.cpp.o[0m
[  8%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/Vector3.cpp.o[0m
[  9%] [32mBuilding CXX object src/SFML/System/CMakeFiles/sfml-system.dir/Unix/SleepImpl.cpp.o[0m
[ 10%] [1m[32mLinking CXX shared library ../../../lib/libsfml-system.dylib[0m
[ 10%] Built target sfml-system
[ 10%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/AudioResource.cpp.o[0m
[ 11%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/AudioDevice.cpp.o[0m
[ 11%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/Http.cpp.o[0m
[ 12%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/IpAddress.cpp.o[0m
[ 13%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/Miniaudio.cpp.o[0m
[ 13%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Cursor.cpp.o[0m
[ 14%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/Ftp.cpp.o[0m
[ 15%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Clipboard.cpp.o[0m
[ 16%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Context.cpp.o[0m
[ 17%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/Listener.cpp.o[0m
[ 18%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/GlContext.cpp.o[0m
[ 19%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/GlResource.cpp.o[0m
[ 20%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/MiniaudioUtils.cpp.o[0m
[ 21%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Joystick.cpp.o[0m
[ 22%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/JoystickManager.cpp.o[0m
[ 23%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/Packet.cpp.o[0m
[ 24%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Keyboard.cpp.o[0m
[ 25%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/Music.cpp.o[0m
[ 26%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/Socket.cpp.o[0m
[ 27%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/SocketSelector.cpp.o[0m
[ 28%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Mouse.cpp.o[0m
[ 29%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Touch.cpp.o[0m
[ 30%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/PlaybackDevice.cpp.o[0m
[ 30%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Sensor.cpp.o[0m
[ 31%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/SensorManager.cpp.o[0m
[ 32%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/VideoMode.cpp.o[0m
[ 33%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Vulkan.cpp.o[0m
[ 34%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/TcpListener.cpp.o[0m
[ 35%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/TcpSocket.cpp.o[0m
[ 36%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/UdpSocket.cpp.o[0m
[ 36%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/Sound.cpp.o[0m
[ 37%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/Window.cpp.o[0m
[ 38%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/WindowBase.cpp.o[0m
[ 39%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundBuffer.cpp.o[0m
[ 40%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/WindowImpl.cpp.o[0m
[ 41%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/cg_sf_conversion.mm.o[0m
[ 41%] [32mBuilding CXX object src/SFML/Network/CMakeFiles/sfml-network.dir/Unix/SocketImpl.cpp.o[0m
[ 42%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundBufferRecorder.cpp.o[0m
[ 43%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/InputSoundFile.cpp.o[0m
[ 43%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/CursorImpl.mm.o[0m
[ 44%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/OutputSoundFile.cpp.o[0m
[ 45%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/ClipboardImpl.mm.o[0m
[ 46%] [1m[32mLinking CXX shared library ../../../lib/libsfml-network.dylib[0m
[ 47%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundRecorder.cpp.o[0m
[ 47%] Built target sfml-network
[ 48%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/InputImpl.mm.o[0m
[ 49%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/HIDInputManager.mm.o[0m
[ 50%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundSource.cpp.o[0m
[ 51%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/HIDJoystickManager.cpp.o[0m
[ 52%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundStream.cpp.o[0m
[ 52%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundFileFactory.cpp.o[0m
[ 53%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/JoystickImpl.cpp.o[0m
[ 54%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundFileReaderFlac.cpp.o[0m
[ 55%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/NSImage+raw.mm.o[0m
[ 56%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundFileReaderMp3.cpp.o[0m
[ 57%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundFileReaderOgg.cpp.o[0m
[ 57%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SensorImpl.cpp.o[0m
[ 58%] [32mBuilding OBJC object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFApplication.m.o[0m
[ 59%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundFileReaderWav.cpp.o[0m
[ 60%] [32mBuilding OBJC object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFApplicationDelegate.m.o[0m
[ 61%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFContext.mm.o[0m
[ 62%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundFileWriterFlac.cpp.o[0m
[ 63%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundFileWriterOgg.cpp.o[0m
[ 64%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFKeyboardModifiersHelper.mm.o[0m
[ 65%] [32mBuilding CXX object src/SFML/Audio/CMakeFiles/sfml-audio.dir/SoundFileWriterWav.cpp.o[0m
[ 66%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFOpenGLView.mm.o[0m
[ 67%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFOpenGLView+keyboard.mm.o[0m
[ 68%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFOpenGLView+mouse.mm.o[0m
[ 68%] [32mBuilding OBJC object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFSilentResponder.m.o[0m
[ 69%] [32mBuilding OBJC object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFWindow.m.o[0m
[ 70%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFWindowController.mm.o[0m
[ 71%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/SFViewController.mm.o[0m
[ 72%] [32mBuilding CXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/VideoModeImpl.cpp.o[0m
[ 72%] [1m[32mLinking CXX shared library ../../../lib/libsfml-audio.dylib[0m
ld: warning: dylib (/nix/store/q837jljxyjvgzs1k5avhzjyab2q4fi7b-libvorbis-1.3.7/lib/libvorbis.dylib) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/q837jljxyjvgzs1k5avhzjyab2q4fi7b-libvorbis-1.3.7/lib/libvorbis.dylib) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/rvalgcc62in13yp50crcd3xaspg3d6sa-libogg-1.3.6/lib/libogg.dylib) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: ld: warning: dylib (/nix/store/q837jljxyjvgzs1k5avhzjyab2q4fi7b-libvorbis-1.3.7/lib/libvorbisfile.dylib) was built for newer macOS version (14.0) than being linked (13.0)
dylib (/nix/store/q837jljxyjvgzs1k5avhzjyab2q4fi7b-libvorbis-1.3.7/lib/libvorbisenc.dylib) was built for newer macOS version (14.0) than being linked (13.0)
ld: warning: dylib (/nix/store/wd4r7kimcw2p4rd27msqmwyplyk932hr-flac-1.5.0/lib/libFLAC.dylib) was built for newer macOS version (14.0) than being linked (13.0)
[ 73%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/WindowImplCocoa.mm.o[0m
[ 74%] [32mBuilding OBJCXX object src/SFML/Window/CMakeFiles/sfml-window.dir/macOS/AutoreleasePoolWrapper.mm.o[0m
[ 74%] Built target sfml-audio
[ 75%] [1m[32mLinking CXX shared library ../../../lib/libsfml-window.dylib[0m
/nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292: 31884 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
clang++: [0;1;31merror: [0m[1mlinker command failed with exit code 133 (use -v to see invocation)[0m
make[2]: *** [src/SFML/Window/CMakeFiles/sfml-window.dir/build.make:726: lib/libsfml-window.3.0.2.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:315: src/SFML/Window/CMakeFiles/sfml-window.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```

### Additional context

SFML was only recently made possible to build on aarch64-darwin by https://github.com/NixOS/nixpkgs/pull/497578 which vendored one of it's dependencies, and now I am hitting into more build failures with the same package while trying to use dolphin-emu.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.13.1) 2.32.4`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

@GaetanLepage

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542841
