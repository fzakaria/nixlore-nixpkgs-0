From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tweeny: 3.2.1 -> 4.1.0
Date: Tue, 04 Aug 2026 15:54:58 +0000
Message-ID: <548731.c5181486973@nixpkgs.nixlore.dev>
In-Reply-To: <548731@nixpkgs.nixlore.dev>
References: <548731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548731#issuecomment-5181486973
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ 21%] Building CXX object library/borealis/library/CMakeFiles/borealis.dir/lib/platforms/sdl/sdl_platform.cpp.o
In file included from /build/source/library/borealis/library/include/borealis/core/view.hpp:23,
                 from /build/source/library/borealis/library/include/borealis/core/activity.hpp:19,
                 from /build/source/library/borealis/library/include/borealis/core/application.hpp:21,
                 from /build/source/library/borealis/library/lib/platforms/sdl/sdl_input.cpp:18:
/build/source/library/borealis/library/include/borealis/core/animation.hpp:20:10: fatal error: tweeny.h: No such file or directory
   20 | #include <tweeny.h>
      |          ^~~~~~~~~~
compilation terminated.
make[2]: *** [library/borealis/library/CMakeFiles/borealis.dir/build.make:107: library/borealis/library/CMakeFiles/borealis.dir/lib/platforms/sdl/sdl_input.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 22%] Building C object library/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-paint.c.o
[ 22%] Building C object library/lunasvg/CMakeFiles/lunasvg.dir/3rdparty/plutovg/plutovg-geometry.c.o
In file included from /build/source/library/borealis/library/include/borealis/core/view.hpp:23,
                 from /build/source/library/borealis/library/include/borealis/core/activity.hpp:19,
                 from /build/source/library/borealis/library/include/borealis/core/application.hpp:21,
                 from /build/source/library/borealis/library/lib/platforms/sdl/sdl_platform.cpp:20:
/build/source/library/borealis/library/include/borealis/core/animation.hpp:20:10: fatal error: tweeny.h: No such file or directory
   20 | #include <tweeny.h>
      |          ^~~~~~~~~~
compilation terminated.
In file included from /build/source/library/borealis/library/include/borealis/core/view.hpp:23,
                 from /build/source/library/borealis/library/include/borealis/core/box.hpp:20,
                 from /build/source/library/borealis/library/include/borealis/views/edit_text_dialog.hpp:2,
                 from /build/source/library/borealis/library/lib/platforms/sdl/sdl_ime.cpp:20:
/build/source/library/borealis/library/include/borealis/core/animation.hpp:20:10: fatal error: tweeny.h: No such file or directory
   20 | #include <tweeny.h>
      |          ^~~~~~~~~~
compilation terminated.
make[2]: *** [library/borealis/library/CMakeFiles/borealis.dir/build.make:121: library/borealis/library/CMakeFiles/borealis.dir/lib/platforms/sdl/sdl_platform.cpp.o] Error 1
```
Should be an easy fix...
