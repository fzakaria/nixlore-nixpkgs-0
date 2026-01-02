From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_criterion:_2.4.2_=E2=86=92_2.4.3?=
Date: Fri, 02 Jan 2026 12:09:38 +0000
Message-ID: <476134.c3705198737@nixpkgs.nixlore.dev>
In-Reply-To: <476134@nixpkgs.nixlore.dev>
References: <476134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476134#issuecomment-3705198737
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476134`
Commit: `550a4221f338be6076b6298d365d660a42c5c355`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- openroad
- python314Packages.ortools (python314Packages.ortools.python)

  :white_check_mark: 8 packages built:

- criterion
- criterion.dev
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- siril

---

Error logs: `x86_64-linux`

openroad
<pre>/build/source/src/gpl/src/routeBase.cpp:343:9: note: no functions named &#x27;int64_t gpl::RouteBase::inflatedAreaDelta() const&#x27;
/build/source/src/gpl/src/routeBase.h:171:7: note: &#x27;class gpl::RouteBase&#x27; defined here
  171 | class RouteBase
      |       ^~~~~~~~~
/build/source/src/gpl/src/routeBase.cpp: In member function &#x27;std::pair&lt;bool, bool&gt; gpl::RouteBase::routability()&#x27;:
/build/source/src/gpl/src/routeBase.cpp:616:3: error: &#x27;inflatedAreaDelta_&#x27; was not declared in this scope
  616 |   inflatedAreaDelta_ = 0;
      |   ^~~~~~~~~~~~~~~~~~
make[2]: *** [src/gpl/CMakeFiles/gpl.dir/build.make:226: src/gpl/CMakeFiles/gpl.dir/src/routeBase.cpp.o] Error 1
[ 91%] Built target psm
[ 91%] Built target ant_py
[ 91%] Built target rmp
make[1]: *** [CMakeFiles/Makefile2:5275: src/gpl/CMakeFiles/gpl.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 92%] Built target cts_py
[ 94%] Built target psm_py
[ 94%] Built target rmp_py
[ 94%] Built target odbtcl
[ 97%] Built target drt_lib
make: *** [Makefile:146: all] Error 2</pre>
