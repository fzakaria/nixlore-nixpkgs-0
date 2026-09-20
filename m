From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imnodes: fix version; enable strictDeps, structuredAttrs
Date: Sun, 20 Sep 2026 01:02:58 +0000
Message-ID: <561110.c5746578061@nixpkgs.nixlore.dev>
In-Reply-To: <561110@nixpkgs.nixlore.dev>
References: <561110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561110#issuecomment-5746578061
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561110 --additional-package imnodes.tests`
Commit: `99b9b0fb574db72783f7165fc63468da93ebd779`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- imnodes.tests.examples

  :white_check_mark: 1 package built:

- imnodes

---

imnodes.tests.examples
<pre>      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
/build/source/example/main.cpp:4:10: fatal error: imgui_impl_sdl2.h: No such file or directory
    4 | #include &lt;imgui_impl_sdl2.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/colornode.dir/build.make:93: CMakeFiles/colornode.dir/example/main.cpp.o] Error 1
make[2]: *** [CMakeFiles/hello.dir/build.make:93: CMakeFiles/hello.dir/example/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/multieditor.dir/build.make:93: CMakeFiles/multieditor.dir/example/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/saveload.dir/build.make:93: CMakeFiles/saveload.dir/example/main.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:227: CMakeFiles/hello.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:131: CMakeFiles/colornode.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:195: CMakeFiles/saveload.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:163: CMakeFiles/multieditor.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
