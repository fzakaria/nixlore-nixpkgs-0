From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imnodes: unstable-2024-03-12 -> unstable-2025-06-25
Date: Wed, 08 Apr 2026 17:37:26 +0000
Message-ID: <505138.r4077034816@nixpkgs.nixlore.dev>
In-Reply-To: <505138@nixpkgs.nixlore.dev>
References: <505138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505138#pullrequestreview-4077034816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does not build
```
[ 77%] Building CXX object CMakeFiles/hello.dir/example/hello.cpp.o
patching script interpreter paths in /nix/store/q71g3w4h14adhhj3jm9175m8l13icrdr-imnodes-unstable-2025-06-25-dev
stripping (with command strip and flags -S -p) in  /nix/store/q71g3w4h14adhhj3jm9175m8l13icrdr-imnodes-unstable-2025-06-25-dev/lib
/build/source/example/main.cpp:4:10: fatal error: imgui_impl_sdl2.h: No such file or directory
    4 | #include <imgui_impl_sdl2.h>
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
/build/source/example/main.cpp:4:10: fatal error: imgui_impl_sdl2.h: No such file or directory
    4 | #include <imgui_impl_sdl2.h>
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/multieditor.dir/build.make:93: CMakeFiles/multieditor.dir/example/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/colornode.dir/build.make:93: CMakeFiles/colornode.dir/example/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/example/main.cpp:4:10: fatal error: imgui_impl_sdl2.h: No such file or directory
    4 | #include <imgui_impl_sdl2.h>
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hello.dir/build.make:93: CMakeFiles/hello.dir/example/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/example/main.cpp:4:10: fatal error: imgui_impl_sdl2.h: No such file or directory
    4 | #include <imgui_impl_sdl2.h>
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/saveload.dir/build.make:93: CMakeFiles/saveload.dir/example/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:163: CMakeFiles/multieditor.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:227: CMakeFiles/hello.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:195: CMakeFiles/saveload.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:131: CMakeFiles/colornode.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: Cannot build '/nix/store/n18z66dy4wpjnpng0mxkj366cpnbhsb6-imnodes-unstable-2025-06-25.drv'.
```
