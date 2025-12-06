From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 4.0.12 -> 4.0.21; binaryen: 124 -> 125
Date: Sat, 06 Dec 2025 00:30:11 +0000
Message-ID: <467871.c3619052707@nixpkgs.nixlore.dev>
In-Reply-To: <467871@nixpkgs.nixlore.dev>
References: <467871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467871#issuecomment-3619052707
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467871`
Commit: `5f9599e05cb87b4f85b9d06d6f2a76e1aef9c183`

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
- tuliprox

  :white_check_mark: 19 packages built:

- binaryen
- emscripten
- go-away
- idmail
- ocamlPackages.wasm_of_ocaml-compiler
- pagefind
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- rerun
- rerun.dev
- stalwart-mail-webadmin
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tinygo
- vlang

---

Error logs: `aarch64-darwin`

faust
<pre>      |         ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [http/CMakeFiles/httpdynamic.dir/build.make:121: http/CMakeFiles/httpdynamic.dir/private/tmp/nix-build-faust-2.79.3.drv-0/source/architecture/httpdlib/src/html/htmlfactory.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:472: http/CMakeFiles/httpdynamic.dir/all] Error 2
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:93: CMakeFiles/faust.dir/private/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:107: CMakeFiles/faust.dir/private/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxes.cpp.o] Error 1
20 errors generated.
20 errors generated.
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:135: CMakeFiles/faust.dir/private/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/ppbox.cpp.o] Error 1
make[2]: *** [CMakeFiles/faust.dir/build.make:121: CMakeFiles/faust.dir/private/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxtype.cpp.o] Error 1
make[2]: *** [CMakeFiles/faust.dir/build.make:149: CMakeFiles/faust.dir/private/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/documentator/doc.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:216: CMakeFiles/faust.dir/all] Error 2
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:93: CMakeFiles/dynamiclib.dir/private/tmp/nix-build-faust-2.79.3.drv-0/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:280: CMakeFiles/dynamiclib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

tuliprox
<pre>  |
  = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 7m 04s
2025-12-06T00:17:06.563582Z ERROR ❌ error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-bindgen
    3: couldn&#x27;t find the required version (0.2.105) of the application wasm-bindgen (found: 0.2.104), unable to download in offline mode
2025-12-06T00:17:06.564857Z ERROR error from build pipeline</pre>
