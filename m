From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wallpaper-engine-plugin
Date: Sat, 25 Oct 2025 09:41:17 +0000
Message-ID: <455497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455497
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

Include the package in systemPackages

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310851997

### Relevant log output
```console
error: Cannot build '/nix/store/prhrqxssyl3c28wip5j55vl7pdkdh29q-wallpaper-engine-kde-plugin-0.5.4-unstable-2025-06-29.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/izwzvy0w35x4rhq05g4acxdyk1354pwn-wallpaper-engine-kde-plugin-0.5.4-unstable-2025-06-29-debug
         /nix/store/jiph1j361pc90m72sx5nman0i84q4z53-wallpaper-engine-kde-plugin-0.5.4-unstable-2025-06-29-devtools
         /nix/store/jqks8kfh865cmz7rcg86fmykcqanjzqq-wallpaper-engine-kde-plugin-0.5.4-unstable-2025-06-29-dev
         /nix/store/q9j1gicnzxaag0s8ydslv7fxa55zbspx-wallpaper-engine-kde-plugin-0.5.4-unstable-2025-06-29
       Last 25 log lines:
       > In static member function ‘static constexpr _Up* std::__copy_move<_IsMove, true, std::random_access_iterator_tag>::__copy_m(_Tp*, _Tp*, _Up*) [with _Tp = unsigned char; _Up = unsigned char; bool _IsMove = false]’,
       >     inlined from ‘constexpr _OI std::__copy_move_a2(_II, _II, _OI) [with bool _IsMove = false; _II = unsigned char*; _OI = unsigned char*]’ at /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/stl_algobase.h:521:30,
       >     inlined from ‘constexpr _OI std::__copy_move_a1(_II, _II, _OI) [with bool _IsMove = false; _II = unsigned char*; _OI = unsigned char*]’ at /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/stl_algobase.h:548:42,
       >     inlined from ‘constexpr _OI std::__copy_move_a(_II, _II, _OI) [with bool _IsMove = false; _II = __gnu_cxx::__normal_iterator<unsigned char*, vector<unsigned char> >; _OI = unsigned char*]’ at /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/stl_algobase.h:555:31,
       >     inlined from ‘constexpr _OI std::copy(_II, _II, _OI) [with _II = __gnu_cxx::__normal_iterator<unsigned char*, vector<unsigned char> >; _OI = unsigned char*]’ at /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/stl_algobase.h:651:7,
       >     inlined from ‘virtual wallpaper::usize wallpaper::fs::MemBinaryStream::Read(void*, wallpaper::usize)’ at /build/source/src/backend_scene/src/Fs/include/Fs/MemBinaryStream.h:29:18,
       >     inlined from ‘T wallpaper::fs::IBinaryStream::_ReadInt() [with T = unsigned char]’ at /build/source/src/backend_scene/src/Fs/include/Fs/IBinaryStream.h:34:17,
       >     inlined from ‘wallpaper::u8 wallpaper::fs::IBinaryStream::ReadUint8()’ at /build/source/src/backend_scene/src/Fs/include/Fs/IBinaryStream.h:76:41,
       >     inlined from ‘static bool wallpaper::WPMdlParser::Parse(std::string_view, wallpaper::fs::VFS&, wallpaper::WPMdl&)’ at /build/source/src/backend_scene/src/WPMdlParser.cpp:208:36:
       > /nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/include/c++/14.3.0/bits/stl_algobase.h:452:30: warning: ‘void* __builtin_memcpy(void*, const void*, long unsigned int)’ writing between 2 and 9223372036854775807 bytes into a region of size 1 overflows the destination [-Wstringop-overflow=]
       >   452 |             __builtin_memmove(__result, __first, sizeof(_Tp) * _Num);
       >       |             ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/backend_scene/src/Fs/include/Fs/IBinaryStream.h: In static member function ‘static bool wallpaper::WPMdlParser::Parse(std::string_view, wallpaper::fs::VFS&, wallpaper::WPMdl&)’:
       > /build/source/src/backend_scene/src/Fs/include/Fs/IBinaryStream.h:33:11: note: destination object ‘x’ of size 1
       >    33 |         T x { 0 };
       >       |           ^
       > [107/134] Building CXX object src/backend_scene/src/CMakeFiles/wescene-renderer.dir/WPShaderValueUpdater.cpp.o
       > [108/134] Building CXX object src/backend_scene/src/CMakeFiles/wescene-renderer.dir/WPPuppet.cpp.o
       > [109/134] Building CXX object src/backend_scene/src/CMakeFiles/wescene-renderer.dir/WPTexImageParser.cpp.o
       > [110/134] Building CXX object src/backend_scene/src/CMakeFiles/wescene-renderer.dir/SceneWallpaper.cpp.o
       > [111/134] Building CXX object src/backend_scene/src/CMakeFiles/wescene-renderer.dir/WPShaderParser.cpp.o
       > [112/134] Building CXX object src/backend_scene/src/Audio/CMakeFiles/wpAudio.dir/SoundManager.cpp.o
       > [113/134] Building CXX object src/backend_scene/src/CMakeFiles/wescene-renderer.dir/WPSceneParser.cpp.o
       > [114/134] Building CXX object src/backend_scene/third_party/glslang/glslang/CMakeFiles/MachineIndependent.dir/MachineIndependent/glslang_tab.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/prhrqxssyl3c28wip5j55vl7pdkdh29q-wallpaper-engine-kde-plugin-0.5.4-unstable-2025-06-29.drv
error: Cannot build '/nix/store/bp6xrhl0n3lqld8639zraransn7ympz4-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hplk188hz1qw74qd3lcz9xfs2smijv13-system-path
error: Cannot build '/nix/store/fg1hqi0a8l8rshcd079g2z8p7ml1nhy7-nixos-system-puppypc-25.11.20251022.01f116e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7lr2g3rxb8c6bp50i00jx7yi1hwbhfa9-nixos-system-puppypc-25.11.20251022.01f116e
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."puppypc".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers

@Sicheng-Pan

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/455497
