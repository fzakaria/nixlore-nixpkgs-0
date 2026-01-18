From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy3Packages.matplotlib: fix failing dependencies
Date: Sun, 18 Jan 2026 19:46:52 +0000
Message-ID: <481375.c3765669987@nixpkgs.nixlore.dev>
In-Reply-To: <481375@nixpkgs.nixlore.dev>
References: <481375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481375#issuecomment-3765669987
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481375 -p pypy3Packages.matplotlib`
Commit: [`ca7340e211bae5e6afd2aedf748f1756a3dd48e5`](https://github.com/NixOS/nixpkgs/commit/ca7340e211bae5e6afd2aedf748f1756a3dd48e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca7340e211bae5e6afd2aedf748f1756a3dd48e5..pull/481375/head))
Merge: [`d5b8f6690a8cba31257ecbec95f2dbd4b98adf9f`](https://github.com/NixOS/nixpkgs/commit/d5b8f6690a8cba31257ecbec95f2dbd4b98adf9f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21116215541

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pypy3Packages.matplotlib
- pypy3Packages.matplotlib.dist (pypy3Packages.matplotlib.dist.dist)

---

Error logs: `x86_64-linux`

pypy3Packages.matplotlib
<pre>[17/30] Linking target src/ft2font.pypy311-pp73-x86_64-linux-gnu.so
[18/30] Linking target src/ft2font.pypy311-pp73-x86_64-linux-gnu.so
[18/30] Linking target src/_qhull.pypy311-pp73-x86_64-linux-gnu.so
[19/30] Linking target src/_qhull.pypy311-pp73-x86_64-linux-gnu.so
[19/30] Linking target src/_tkagg.pypy311-pp73-x86_64-linux-gnu.so
[20/30] Linking target src/_tkagg.pypy311-pp73-x86_64-linux-gnu.so
[20/30] Generating lib/matplotlib/mpl-data/matplotlibrc with a custom command
[21/30] Generating lib/matplotlib/mpl-data/matplotlibrc with a custom command
FAILED: [code=126] lib/matplotlib/mpl-data/matplotlibrc
/build/matplotlib-3.10.5/tools/generate_matplotlibrc.py ../lib/matplotlib/mpl-data/matplotlibrc lib/matplotlib/mpl-data/matplotlibrc auto
sh: /build/matplotlib-3.10.5/tools/generate_matplotlibrc.py: /usr/bin/env: bad interpreter: No such file or directory

[22/30] Compiling C++ object src/_image.pypy311-pp73-x86_64-linux-gnu.so.p/_image_wrapper.cpp.o
[23/30] Compiling C++ object src/_path.pypy311-pp73-x86_64-linux-gnu.so.p/_path_wrapper.cpp.o
[24/30] Compiling C++ object src/_tri.pypy311-pp73-x86_64-linux-gnu.so.p/tri__tri.cpp.o
[25/30] Compiling C++ object src/_backend_agg.pypy311-pp73-x86_64-linux-gnu.so.p/_backend_agg_wrapper.cpp.o
[26/30] Compiling C++ object src/_tri.pypy311-pp73-x86_64-linux-gnu.so.p/tri__tri_wrapper.cpp.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- pypy3Packages.matplotlib
- pypy3Packages.matplotlib.dist (pypy3Packages.matplotlib.dist.dist)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- pypy3Packages.matplotlib
- pypy3Packages.matplotlib.dist (pypy3Packages.matplotlib.dist.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- pypy3Packages.matplotlib
- pypy3Packages.matplotlib.dist (pypy3Packages.matplotlib.dist.dist)
