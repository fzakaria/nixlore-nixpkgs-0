From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudlet: 4.17.2 -> 4.19.1
Date: Thu, 23 Oct 2025 16:27:13 +0000
Message-ID: <451846.c3437958348@nixpkgs.nixlore.dev>
In-Reply-To: <451846@nixpkgs.nixlore.dev>
References: <451846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451846#issuecomment-3437958348
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451846`
Commit: [`9689a8d5ab3be1bcb809d499e3581e46a4ed72ad`](https://github.com/NixOS/nixpkgs/commit/9689a8d5ab3be1bcb809d499e3581e46a4ed72ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9689a8d5ab3be1bcb809d499e3581e46a4ed72ad..pull/451846/head))
Merge: [`932a1484f8c83931367afb54ccc79fefdde13891`](https://github.com/NixOS/nixpkgs/commit/932a1484f8c83931367afb54ccc79fefdde13891)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18754439505

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- mudlet

---

Error logs: `x86_64-darwin`

mudlet
<pre>[ 96%] Building CXX object src/CMakeFiles/mudlet.dir/TTextCodec.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TTextEdit.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TTimer.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TToolBar.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TTreeWidget.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TTrigger.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/TVar.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/VarUnit.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/XMLexport.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/XMLimport.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/AnnouncerMac.mm.o
[ 99%] Building CXX object src/CMakeFiles/mudlet.dir/sparkleupdater.mm.o
/nix/build/nix-9673-1969713731/source/src/sparkleupdater.mm:23:9: fatal error: &#x27;Sparkle/Sparkle.h&#x27; file not found
   23 | #import &lt;Sparkle/Sparkle.h&gt;
      |         ^~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [src/CMakeFiles/mudlet.dir/build.make:2662: src/CMakeFiles/mudlet.dir/sparkleupdater.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:682: src/CMakeFiles/mudlet.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- mudlet

---

Error logs: `aarch64-darwin`

mudlet
<pre>[ 96%] Building CXX object src/CMakeFiles/mudlet.dir/TTextCodec.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TTextEdit.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TTimer.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TToolBar.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TTreeWidget.cpp.o
[ 97%] Building CXX object src/CMakeFiles/mudlet.dir/TTrigger.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/TVar.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/VarUnit.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/XMLexport.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/XMLimport.cpp.o
[ 98%] Building CXX object src/CMakeFiles/mudlet.dir/AnnouncerMac.mm.o
[ 99%] Building CXX object src/CMakeFiles/mudlet.dir/sparkleupdater.mm.o
/nix/build/nix-5492-2581460342/source/src/sparkleupdater.mm:23:9: fatal error: &#x27;Sparkle/Sparkle.h&#x27; file not found
   23 | #import &lt;Sparkle/Sparkle.h&gt;
      |         ^~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [src/CMakeFiles/mudlet.dir/build.make:2662: src/CMakeFiles/mudlet.dir/sparkleupdater.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:682: src/CMakeFiles/mudlet.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
