From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 5.0.0 -> 5.0.6; binaryen: 126 -> 129
Date: Sat, 18 Apr 2026 04:00:08 +0000
Message-ID: <511035.c4272646620@nixpkgs.nixlore.dev>
In-Reply-To: <511035@nixpkgs.nixlore.dev>
References: <511035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511035#issuecomment-4272646620
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511035`
Commit: `baea8fde7d26d111caf9a28854eb3c5114890255`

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

  :white_check_mark: 21 packages built:

- binaryen
- emscripten
- ente-web
- go-away
- idmail
- ocamlPackages.wasm_of_ocaml-compiler (ocamlPackages_latest.wasm_of_ocaml-compiler)
- pagefind
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- python314Packages.rerun-sdk
- python314Packages.rerun-sdk.dist
- rerun
- rerun.dev
- stalwart-webadmin
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tinygo
- tuliprox
- vlang

---

Error logs: `aarch64-darwin`

faust
<pre>      |                               ^~~~~~~~
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/___wctype.h:86:33: error: use of undeclared identifier &#x27;_CTYPE_D&#x27;
   86 |         return (__istype(_wc, _CTYPE_A|_CTYPE_D));
      |                                        ^~~~~~~~
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:93: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-97487-2242441636/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
20 errors generated.
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:93: CMakeFiles/faust.dir/nix/var/nix/builds/nix-97487-2242441636/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
make[2]: *** [CMakeFiles/faust.dir/build.make:107: CMakeFiles/faust.dir/nix/var/nix/builds/nix-97487-2242441636/source/compiler/boxes/boxes.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:121: CMakeFiles/faust.dir/nix/var/nix/builds/nix-97487-2242441636/source/compiler/boxes/boxtype.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:216: CMakeFiles/faust.dir/all] Error 2
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:121: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-97487-2242441636/source/compiler/boxes/boxtype.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:107: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-97487-2242441636/source/compiler/boxes/boxes.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:280: CMakeFiles/dynamiclib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
