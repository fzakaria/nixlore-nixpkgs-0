From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flann: fix build with cmake4, modernize; dartsim: fix build on darwin
Date: Thu, 06 Nov 2025 11:52:16 +0000
Message-ID: <458755.c3496833877@nixpkgs.nixlore.dev>
In-Reply-To: <458755@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755#issuecomment-3496833877
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458755`
Commit: [`14ae8ab138cb15cf51219c6e1a6a2b4535233996`](https://github.com/NixOS/nixpkgs/commit/14ae8ab138cb15cf51219c6e1a6a2b4535233996) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14ae8ab138cb15cf51219c6e1a6a2b4535233996..pull/458755/head))
Merge: [`da0b9065b3751c1b625e36eafb75e9b33c51ea81`](https://github.com/NixOS/nixpkgs/commit/da0b9065b3751c1b625e36eafb75e9b33c51ea81)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19129831523

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- digikam
- hugin

  :white_check_mark: 9 packages built:

- cloudcompare
- colmap
- colmapWithCuda
- dartsim
- flann
- pcl
- python312Packages.dartsim
- python313Packages.dartsim
- rtabmap

---

Error logs: `x86_64-linux`

hugin
<pre>[ 59%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/LensTools.cpp.o
[ 59%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxLensDB.cpp.o
[ 60%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/HFOVDialog.cpp.o
[ 60%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/Command.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/PanoCommand.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxPanoCommand.cpp.o
[ 61%] Linking CXX executable hugin_stacker
[ 61%] Built target hugin_stacker
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/CommandHistory.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/Executor.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/AssistantExecutor.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/StitchingExecutor.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxcms.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxPlatform.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/GraphTools.cpp.o
[ 64%] Linking CXX shared library libhuginbasewx.so
[ 64%] Built target huginbasewx
[ 65%] Linking CXX executable verdandi
[ 65%] Built target verdandi
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- digikam
- hugin

  :white_check_mark: 9 packages built:

- cloudcompare
- colmap
- colmapWithCuda
- dartsim
- flann
- pcl
- python312Packages.dartsim
- python313Packages.dartsim
- rtabmap

---

Error logs: `aarch64-linux`

hugin
<pre>[ 59%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/LensTools.cpp.o
[ 59%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxLensDB.cpp.o
[ 60%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/HFOVDialog.cpp.o
[ 60%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/Command.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/PanoCommand.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxPanoCommand.cpp.o
[ 61%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/CommandHistory.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/Executor.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/AssistantExecutor.cpp.o
[ 62%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/StitchingExecutor.cpp.o
[ 62%] Linking CXX executable hugin_stacker
[ 62%] Built target hugin_stacker
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxcms.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/wxPlatform.cpp.o
[ 63%] Building CXX object src/hugin1/base_wx/CMakeFiles/huginbasewx.dir/GraphTools.cpp.o
[ 64%] Linking CXX shared library libhuginbasewx.so
[ 64%] Built target huginbasewx
[ 65%] Linking CXX executable verdandi
[ 65%] Built target verdandi
make: *** [Makefile:156: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- dartsim
- python312Packages.dartsim
- python313Packages.dartsim

  :white_check_mark: 3 packages built:

- colmap
- flann
- pcl

---

Error logs: `x86_64-darwin`

dartsim
<pre>/nix/build/nix-10925-3866612433/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-10925-3866612433/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-10925-3866612433/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3579: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4422: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

python312Packages.dartsim
<pre>  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-10925-3866612432/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-10925-3866612432/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/EulerIntegrator.cpp.o
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
make[2]: *** [CMakeFiles/Makefile2:3702: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4545: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

python313Packages.dartsim
<pre>/nix/build/nix-10925-3866612434/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-10925-3866612434/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-10925-3866612434/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3702: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4545: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- dartsim
- python312Packages.dartsim
- python313Packages.dartsim

  :white_check_mark: 3 packages built:

- colmap
- flann
- pcl

---

Error logs: `aarch64-darwin`

dartsim
<pre>/nix/build/nix-5122-1211129555/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-5122-1211129555/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-5122-1211129555/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[ 10%] Building CXX object dart/CMakeFiles/dart.dir/integration/EulerIntegrator.cpp.o
[ 12%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3579: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4422: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

python312Packages.dartsim
<pre>  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-5122-1211129554/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-5122-1211129554/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/EulerIntegrator.cpp.o
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
[ 11%] Building CXX object dart/CMakeFiles/dart.dir/integration/RK4Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3702: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4545: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>

python313Packages.dartsim
<pre>/nix/build/nix-5122-1211129556/source/dart/math/Helpers.hpp:353:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  353 | constexpr double operator&quot;&quot; _deg(long double angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-5122-1211129556/source/dart/math/Helpers.hpp:359:29: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  359 | constexpr double operator&quot;&quot; _deg(unsigned long long int angle)
      |                  ~~~~~~~~~~~^~~~
      |                  operator&quot;&quot;_deg
/nix/build/nix-5122-1211129556/source/dart/math/Helpers.hpp:361:21: error: identifier &#x27;_deg&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
  361 |   return operator&quot;&quot; _deg(static_cast&lt;long double&gt;(angle));
      |          ~~~~~~~~~~~^~~~
      |          operator&quot;&quot;_deg
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/EulerIntegrator.cpp.o
[  9%] Building CXX object dart/CMakeFiles/dart.dir/integration/Integrator.cpp.o
9 errors generated.
make[3]: *** [dart/CMakeFiles/dart.dir/build.make:415: dart/CMakeFiles/dart.dir/math/Geometry.cpp.o] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:3702: dart/CMakeFiles/dart.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:4545: tests/CMakeFiles/tests.dir/rule] Error 2
make: *** [Makefile:946: tests] Error 2</pre>
