From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ragnarwm: add update script, 1.4 -> 1.5
Date: Thu, 27 Nov 2025 08:06:43 +0000
Message-ID: <465525.c3584620761@nixpkgs.nixlore.dev>
In-Reply-To: <465525@nixpkgs.nixlore.dev>
References: <465525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465525#issuecomment-3584620761
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465525`
Commit: [`30bfc089886264e494cc0239c2d6b1d91418c045`](https://github.com/NixOS/nixpkgs/commit/30bfc089886264e494cc0239c2d6b1d91418c045) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30bfc089886264e494cc0239c2d6b1d91418c045..pull/465525/head))
Merge: [`0f890ed17dae10e333be799e8684e481a63ccd39`](https://github.com/NixOS/nixpkgs/commit/0f890ed17dae10e333be799e8684e481a63ccd39)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19729164575

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ragnarwm

---

Error logs: `x86_64-linux`

ragnarwm
<pre>build flags: -j4 SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash CC=cc
mkdir -p ./bin
cc -o bin/ragnar ./src/*.c ./src/ipc/*.c -lxcb -lxcb-keysyms -lxcb-icccm -lxcb-cursor -lxcb-randr -lxcb-composite -lxcb-ewmh -lX11 -lX11-xcb -lGL -lm -lconfig -O3 -ffast-math -Wall -Wextra -pedantic
In file included from ./src/config.h:3,
                 from ./src/config.c:1:
./src/structs.h:6:10: fatal error: xcb/xcb.h: No such file or directory
    6 | #include &lt;xcb/xcb.h&gt;
      |          ^~~~~~~~~~~
compilation terminated.
./src/ragnar.c:13:10: fatal error: xcb/xcb.h: No such file or directory
   13 | #include &lt;xcb/xcb.h&gt;
      |          ^~~~~~~~~~~
compilation terminated.
In file included from ./src/ipc/../funcs.h:3,
                 from ./src/ipc/sockets.c:13:
./src/ipc/../structs.h:6:10: fatal error: xcb/xcb.h: No such file or directory
    6 | #include &lt;xcb/xcb.h&gt;
      |          ^~~~~~~~~~~
compilation terminated.
make: *** [Makefile:9: all] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ragnarwm

---

Error logs: `aarch64-linux`

ragnarwm
<pre>build flags: -j4 SHELL=/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash CC=cc
mkdir -p ./bin
cc -o bin/ragnar ./src/*.c ./src/ipc/*.c -lxcb -lxcb-keysyms -lxcb-icccm -lxcb-cursor -lxcb-randr -lxcb-composite -lxcb-ewmh -lX11 -lX11-xcb -lGL -lm -lconfig -O3 -ffast-math -Wall -Wextra -pedantic
In file included from ./src/config.h:3,
                 from ./src/config.c:1:
./src/structs.h:6:10: fatal error: xcb/xcb.h: No such file or directory
    6 | #include &lt;xcb/xcb.h&gt;
      |          ^~~~~~~~~~~
compilation terminated.
./src/ragnar.c:13:10: fatal error: xcb/xcb.h: No such file or directory
   13 | #include &lt;xcb/xcb.h&gt;
      |          ^~~~~~~~~~~
compilation terminated.
In file included from ./src/ipc/../funcs.h:3,
                 from ./src/ipc/sockets.c:13:
./src/ipc/../structs.h:6:10: fatal error: xcb/xcb.h: No such file or directory
    6 | #include &lt;xcb/xcb.h&gt;
      |          ^~~~~~~~~~~
compilation terminated.
make: *** [Makefile:9: all] Error 1</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
