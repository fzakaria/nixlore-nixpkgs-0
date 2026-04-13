From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 4.0.23 -> 5.0.0
Date: Mon, 13 Apr 2026 15:40:36 +0000
Message-ID: <489359.c4237689837@nixpkgs.nixlore.dev>
In-Reply-To: <489359@nixpkgs.nixlore.dev>
References: <489359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489359#issuecomment-4237689837
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489359`
Commit: `b80d341522cd29778c100f0f633487aee12533b0`

---
### `aarch64-darwin`

  :x: 9 packages failed to build:

- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- faust (faust2)
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2
- faust2sndfile

  :white_check_mark: 1 package built:

- emscripten

---

Error logs: `aarch64-darwin`

faust
<pre>/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/resource.h:224:2: error: unknown type name &#x27;uint64_t&#x27;
  224 |         uint64_t ri_resident_size;
      |         ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:93: CMakeFiles/dynamiclib.dir/private/tmp/nix-build-faust-2.85.5.drv-0/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:107: CMakeFiles/dynamiclib.dir/private/tmp/nix-build-faust-2.85.5.drv-0/source/compiler/boxes/boxes.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:121: CMakeFiles/dynamiclib.dir/private/tmp/nix-build-faust-2.85.5.drv-0/source/compiler/boxes/boxtype.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:149: CMakeFiles/dynamiclib.dir/private/tmp/nix-build-faust-2.85.5.drv-0/source/compiler/documentator/doc.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:135: CMakeFiles/dynamiclib.dir/private/tmp/nix-build-faust-2.85.5.drv-0/source/compiler/boxes/ppbox.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:177: CMakeFiles/dynamiclib.dir/private/tmp/nix-build-faust-2.85.5.drv-0/source/compiler/documentator/doc_autodoc.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:163: CMakeFiles/dynamiclib.dir/private/tmp/nix-build-faust-2.85.5.drv-0/source/compiler/documentator/doc_Text.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:280: CMakeFiles/dynamiclib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
