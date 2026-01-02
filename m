From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boxfort: 0.1.4 -> 0.1.5; criterion: 2.4.2 -> 2.4.3
Date: Fri, 02 Jan 2026 12:09:10 +0000
Message-ID: <455711.c3705198020@nixpkgs.nixlore.dev>
In-Reply-To: <455711@nixpkgs.nixlore.dev>
References: <455711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455711#issuecomment-3705198020
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455711`
Commit: `56e9b39daca0f65e4d0f2cd06a41eb24e4d9f7ba`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- openroad

  :white_check_mark: 11 packages built:

- boxfort
- boxfort.dev
- criterion
- criterion.dev
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- siril

---

Error logs: `x86_64-linux`

openroad
<pre> 1345 | int64_t PlacerBase::macroInstsArea() const
      |         ^~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp:1345:9: note: no functions named &#x27;int64_t gpl::PlacerBase::macroInstsArea() const&#x27;
/build/source/src/gpl/src/placerBase.h:378:7: note: &#x27;class gpl::PlacerBase&#x27; defined here
  378 | class PlacerBase
      |       ^~~~~~~~~~
make[2]: *** [src/gpl/CMakeFiles/gpl.dir/build.make:161: src/gpl/CMakeFiles/gpl.dir/src/placerBase.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 91%] Built target gpl_py
[ 91%] Built target openroad_swig_py
[ 91%] Built target psm
[ 91%] Built target ant_py
make[1]: *** [CMakeFiles/Makefile2:5275: src/gpl/CMakeFiles/gpl.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 91%] Built target rmp
[ 92%] Built target cts_py
[ 94%] Built target psm_py
[ 94%] Built target odbtcl
[ 97%] Built target drt_lib
make: *** [Makefile:146: all] Error 2</pre>
