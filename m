From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-patrol: init at 1.7-unstable-2022-05-02
Date: Sat, 27 Sep 2025 21:48:01 +0000
Message-ID: <446642.c3342067997@nixpkgs.nixlore.dev>
In-Reply-To: <446642@nixpkgs.nixlore.dev>
References: <446642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446642#issuecomment-3342067997
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446642`
Commit: [`fa844cc04249e7174cfd96efa1cbc44668652cb0`](https://github.com/NixOS/nixpkgs/commit/fa844cc04249e7174cfd96efa1cbc44668652cb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa844cc04249e7174cfd96efa1cbc44668652cb0..pull/446642/head))
Merge: [`1ad493d3a04325ece78b4da89e6a099711b21bb7`](https://github.com/NixOS/nixpkgs/commit/1ad493d3a04325ece78b4da89e6a099711b21bb7)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/18065293312

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ascii-patrol

---

Error logs: `x86_64-darwin`

ascii-patrol
<pre>unpacking source archive /nix/store/sifsr4mb3gd4hkhdl4xp14855y783ia3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash
Building dependencies...
g++ -c -Wno-multichar -O3 -D NIX -o manual.o manual.cpp
g++ -c -Wno-multichar -O3 -D NIX -o mo3.o mo3.cpp
g++ -c -Wno-multichar -O3 -D NIX -o unmo3.o unmo3.cpp
unmo3.cpp:9:10: fatal error: malloc.h: No such file or directory
    9 | #include &lt;malloc.h&gt;
      |          ^~~~~~~~~~
compilation terminated.
make: *** [Makefile:11: unmo3.o] Error 1
make: *** Waiting for unfinished jobs....</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ascii-patrol

---

Error logs: `aarch64-darwin`

ascii-patrol
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3 SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash
Building dependencies...
g++ -c -Wno-multichar -O3 -D NIX -o manual.o manual.cpp
g++ -c -Wno-multichar -O3 -D NIX -o mo3.o mo3.cpp
g++ -c -Wno-multichar -O3 -D NIX -o unmo3.o unmo3.cpp
unmo3.cpp:9:10: fatal error: malloc.h: No such file or directory
    9 | #include &lt;malloc.h&gt;
      |          ^~~~~~~~~~
compilation terminated.
make: *** [Makefile:11: unmo3.o] Error 1
make: *** Waiting for unfinished jobs....</pre>
