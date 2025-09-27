From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-patrol: init at 1.7-unstable-2022-05-02
Date: Sat, 27 Sep 2025 20:54:13 +0000
Message-ID: <446642.c3342040593@nixpkgs.nixlore.dev>
In-Reply-To: <446642@nixpkgs.nixlore.dev>
References: <446642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446642#issuecomment-3342040593
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446642`
Commit: [`d541c0ed54d4dd2a782511efcd38b5bc799d9197`](https://github.com/NixOS/nixpkgs/commit/d541c0ed54d4dd2a782511efcd38b5bc799d9197) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d541c0ed54d4dd2a782511efcd38b5bc799d9197..pull/446642/head))
Merge: [`4b8c69bdffd4c76136dd9e99ee487b1a1dbd292f`](https://github.com/NixOS/nixpkgs/commit/4b8c69bdffd4c76136dd9e99ee487b1a1dbd292f)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/18064579595

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ascii-patrol

---

Error logs: `x86_64-darwin`

ascii-patrol
<pre>build flags: -j3 SHELL=/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash CXX=c++ LD=c++
Building dependencies...
unmo3.cpp:9:10: fatal error: &#x27;malloc.h&#x27; file not found
    9 | #include &lt;malloc.h&gt;
      |          ^~~~~~~~~~
1 error generated.
spec_nix.cpp:41:11: fatal error: &#x27;linux/kd.h&#x27; file not found
   41 |         #include &lt;linux/kd.h&gt;
      |                  ^~~~~~~~~~~~
1 error generated.
c++ -c -Wno-multichar -O3 -D NIX -o manual.o manual.cpp
c++ -c -Wno-multichar -O3 -D NIX -o mo3.o mo3.cpp
c++ -c -Wno-multichar -O3 -D NIX -o unmo3.o unmo3.cpp
unmo3.cpp:9:10: fatal error: &#x27;malloc.h&#x27; file not found
    9 | #include &lt;malloc.h&gt;
      |          ^~~~~~~~~~
1 error generated.
c++ -c -Wno-multichar -O3 -D NIX -o stb_vorbis.o stb_vorbis.cpp
make: *** [Makefile:11: unmo3.o] Error 1
make: *** Waiting for unfinished jobs....</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ascii-patrol

---

Error logs: `aarch64-darwin`

ascii-patrol
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash CXX=c++ LD=c++
Building dependencies...
unmo3.cpp:9:10: fatal error: &#x27;malloc.h&#x27; file not found
    9 | #include &lt;malloc.h&gt;
      |          ^~~~~~~~~~
1 error generated.
spec_nix.cpp:41:11: fatal error: &#x27;linux/kd.h&#x27; file not found
   41 |         #include &lt;linux/kd.h&gt;
      |                  ^~~~~~~~~~~~
1 error generated.
c++ -c -Wno-multichar -O3 -D NIX -o manual.o manual.cpp
c++ -c -Wno-multichar -O3 -D NIX -o mo3.o mo3.cpp
c++ -c -Wno-multichar -O3 -D NIX -o unmo3.o unmo3.cpp
unmo3.cpp:9:10: fatal error: &#x27;malloc.h&#x27; file not found
    9 | #include &lt;malloc.h&gt;
      |          ^~~~~~~~~~
1 error generated.
make: *** [Makefile:11: unmo3.o] Error 1
make: *** Waiting for unfinished jobs....</pre>
