From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 5.0.7 -> 6.0.2
Date: Fri, 10 Jul 2026 13:55:00 +0000
Message-ID: <528182.c4936061852@nixpkgs.nixlore.dev>
In-Reply-To: <528182@nixpkgs.nixlore.dev>
References: <528182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528182#issuecomment-4936061852
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528182`
Commit: `f289bbc036f91f966de3b16faa7b70365d0cc6a0`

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
<pre>fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [osc/CMakeFiles/oscstatic.dir/build.make:93: osc/CMakeFiles/oscstatic.dir/nix/var/nix/builds/nix-1988-90970642/source/architecture/osclib/faust/src/lib/OSCFError.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:376: osc/CMakeFiles/oscstatic.dir/all] Error 2
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:93: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-1988-90970642/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:107: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-1988-90970642/source/compiler/boxes/boxes.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:121: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-1988-90970642/source/compiler/boxes/boxtype.cpp.o] Error 1
20 errors generated.
make[2]: *** [CMakeFiles/staticlib.dir/build.make:93: CMakeFiles/staticlib.dir/nix/var/nix/builds/nix-1988-90970642/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:248: CMakeFiles/staticlib.dir/all] Error 2
20 errors generated.
make[2]: *** [CMakeFiles/dynamiclib.dir/build.make:135: CMakeFiles/dynamiclib.dir/nix/var/nix/builds/nix-1988-90970642/source/compiler/boxes/ppbox.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:280: CMakeFiles/dynamiclib.dir/all] Error 2
20 errors generated.
make[2]: *** [CMakeFiles/faust.dir/build.make:93: CMakeFiles/faust.dir/nix/var/nix/builds/nix-1988-90970642/source/compiler/boxes/boxcomplexity.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:216: CMakeFiles/faust.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
