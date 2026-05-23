From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcslib: 8.7 -> 8.8
Date: Sat, 23 May 2026 14:18:52 +0000
Message-ID: <523206.c4525634377@nixpkgs.nixlore.dev>
In-Reply-To: <523206@nixpkgs.nixlore.dev>
References: <523206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523206#issuecomment-4525634377
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523206`
Commit: [`ae8284b80c49dea96d21b134081506ec6b4139a8`](https://github.com/NixOS/nixpkgs/commit/ae8284b80c49dea96d21b134081506ec6b4139a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae8284b80c49dea96d21b134081506ec6b4139a8..pull/523206/head))
Merge: [`34a6d3a517fd074845fcfe1c1469aa4801db25bc`](https://github.com/NixOS/nixpkgs/commit/34a6d3a517fd074845fcfe1c1469aa4801db25bc)

Logs: https://github.com/returntoreality/nixpkgs-review-gha/actions/runs/26332598464

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- casacore
- casacpp
- gnuastro
- kstars
- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools
- siril
- stellarsolver
- wcslib

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- casacore
- casacpp
- gnuastro
- kstars
- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools
- siril
- stellarsolver
- wcslib

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- casacore
- casacpp
- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools

  :white_check_mark: 3 packages built:

- gnuastro
- stellarsolver
- wcslib

---

casacore
<pre>   47 |                      Array&lt;RES&gt;&amp; result, BinaryOperator op)
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-4410-143744804/source/casa/Arrays/ArrayMath.tcc:63:6: note: candidate function template not viable: requires 4 arguments, but 3 were provided
   63 | void arrayTransform (const Array&lt;L&gt;&amp; left, R right,
      |      ^               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   64 |                      Array&lt;RES&gt;&amp; result, BinaryOperator op)
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-4410-143744804/source/casa/Arrays/ArrayMath.tcc:78:6: note: candidate function template not viable: requires 4 arguments, but 3 were provided
   78 | void arrayTransform (L left, const Array&lt;R&gt;&amp; right,
      |      ^               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   79 |                      Array&lt;RES&gt;&amp; result, BinaryOperator op)
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[  2%] Building CXX object tables/Dysco/CMakeFiles/dyscostman-object.dir/rowtimeblockencoder.cc.o
[  2%] Building CXX object casa/CMakeFiles/casa_casa.dir/Arrays/Array_tmpl.cc.o
2 errors generated.
make[2]: *** [casa/CMakeFiles/casa_casa.dir/build.make:190: casa/CMakeFiles/casa_casa.dir/Arrays/Array2Math.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  2%] Built target dyscostman-object
make[1]: *** [CMakeFiles/Makefile2:3765: casa/CMakeFiles/casa_casa.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- casacore
- casacpp
- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools

  :white_check_mark: 3 packages built:

- gnuastro
- stellarsolver
- wcslib

---

casacore
<pre>      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-49622-3023367630/source/casa/Arrays/ArrayMath.tcc:63:6: note: candidate function template not viable: requires 4 arguments, but 3 were provided
   63 | void arrayTransform (const Array&lt;L&gt;&amp; left, R right,
      |      ^               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   64 |                      Array&lt;RES&gt;&amp; result, BinaryOperator op)
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/build/nix-49622-3023367630/source/casa/Arrays/ArrayMath.tcc:78:6: note: candidate function template not viable: requires 4 arguments, but 3 were provided
   78 | void arrayTransform (L left, const Array&lt;R&gt;&amp; right,
      |      ^               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   79 |                      Array&lt;RES&gt;&amp; result, BinaryOperator op)
      |                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
2 errors generated.
make[2]: *** [casa/CMakeFiles/casa_casa.dir/build.make:190: casa/CMakeFiles/casa_casa.dir/Arrays/Array2Math.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  2%] Building CXX object tables/Dysco/CMakeFiles/dyscostman-object.dir/threadeddyscocolumn.cc.o
[  2%] Building CXX object tables/Dysco/CMakeFiles/dyscostman-object.dir/rftimeblockencoder.cc.o
[  2%] Building CXX object tables/Dysco/CMakeFiles/dyscostman-object.dir/rowtimeblockencoder.cc.o
[  2%] Built target dyscostman-object
make[1]: *** [CMakeFiles/Makefile2:3765: casa/CMakeFiles/casa_casa.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
