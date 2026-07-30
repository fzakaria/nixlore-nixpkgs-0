From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 6.0.2 -> 6.0.5
Date: Thu, 30 Jul 2026 00:21:53 +0000
Message-ID: <547254.c5124773081@nixpkgs.nixlore.dev>
In-Reply-To: <547254@nixpkgs.nixlore.dev>
References: <547254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547254#issuecomment-5124773081
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547254`
Commit: `0599776be2430e403167c515e224da5c9f043832`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- emscriptenPackages.libxml2
- faust (faust2)
- faust-benchmark-tools
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- faust2sndfile

  :white_check_mark: 1 package built:

- emscripten

---

faust
<pre>/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/resource.h:224:2: error: unknown type name &#x27;uint64_t&#x27;
  224 |         uint64_t ri_resident_size;
      |         ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:93: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-24801-2909528229/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
20 errors generated.
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:121: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-24801-2909528229/source/compiler/boxes/boxtype.cpp.o] Error 1
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:107: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-24801-2909528229/source/compiler/boxes/boxes.cpp.o] Error 1
20 errors generated.
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:163: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-24801-2909528229/source/compiler/documentator/doc_Text.cpp.o] Error 1
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:149: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-24801-2909528229/source/compiler/documentator/doc.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:135: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-24801-2909528229/source/compiler/boxes/ppbox.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:177: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-24801-2909528229/source/compiler/documentator/doc_autodoc.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:280: CMakeFiles/dynamiclib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
