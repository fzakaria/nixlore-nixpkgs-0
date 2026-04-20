From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf5: 5.2.18.0 -> 5.4.1.0
Date: Mon, 20 Apr 2026 12:55:02 +0000
Message-ID: <510848.c4280914546@nixpkgs.nixlore.dev>
In-Reply-To: <510848@nixpkgs.nixlore.dev>
References: <510848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510848#issuecomment-4280914546
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510848`
Commit: [`9256c1ecb22974b2f83138a9286d2b735ff0f216`](https://github.com/NixOS/nixpkgs/commit/9256c1ecb22974b2f83138a9286d2b735ff0f216) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9256c1ecb22974b2f83138a9286d2b735ff0f216..pull/510848/head))
Merge: [`1895d5633fb25cfc735f666184a1dd39e161b4e5`](https://github.com/NixOS/nixpkgs/commit/1895d5633fb25cfc735f666184a1dd39e161b4e5)

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/24666025810

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man

  :white_check_mark: 34 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- libmamba
- libpkgmanifest
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.dnf4
- python314Packages.dnf4.man
- python314Packages.dnf4.py
- python314Packages.libdnf (python314Packages.libdnf.dev, python314Packages.libdnf.py)
- python314Packages.libmambapy
- python314Packages.libmambapy.dist
- tdnf

---

Error logs: `x86_64-linux`

python313Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/build/conda-26.1.0/dist /build/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/build/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

rpm-ostree
<pre>    Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
    to tell CMake that the project requires at least &lt;min&gt; but has been updated
    to work with policies introduced by &lt;max&gt; or earlier.

    Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

  thread &#x27;main&#x27; (20901) panicked at /build/rpm-ostree-2024.8/vendor/cmake/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make[2]: *** [Makefile:4736: cargo-build] Error 101
make[2]: Leaving directory &#x27;/build/rpm-ostree-2024.8&#x27;
make[1]: *** [Makefile:3728: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/rpm-ostree-2024.8&#x27;
make: *** [Makefile:1636: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man

  :white_check_mark: 34 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- libmamba
- libpkgmanifest
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.dnf4
- python314Packages.dnf4.man
- python314Packages.dnf4.py
- python314Packages.libdnf (python314Packages.libdnf.dev, python314Packages.libdnf.py)
- python314Packages.libmambapy
- python314Packages.libmambapy.dist
- tdnf

---

Error logs: `aarch64-linux`

python313Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/build/conda-26.1.0/dist /build/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/build/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

rpm-ostree
<pre>    Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
    to tell CMake that the project requires at least &lt;min&gt; but has been updated
    to work with policies introduced by &lt;max&gt; or earlier.

    Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

  thread &#x27;main&#x27; (20883) panicked at /build/rpm-ostree-2024.8/vendor/cmake/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make[2]: *** [Makefile:4736: cargo-build] Error 101
make[2]: Leaving directory &#x27;/build/rpm-ostree-2024.8&#x27;
make[1]: *** [Makefile:3728: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/rpm-ostree-2024.8&#x27;
make: *** [Makefile:1636: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- libpkgmanifest
- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 13 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist

---

Error logs: `x86_64-darwin`

libpkgmanifest
<pre>[  2%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/repositories.cpp.o
[  3%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/exception.cpp.o
[  5%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/version.cpp.o
[  6%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/input/input.cpp.o
In file included from /nix/build/nix-23110-2992290814/source/src/api/common/repositories.cpp:1:
/nix/build/nix-23110-2992290814/source/src/api/common/repositories_impl.hpp:37:20: error: private field &#x27;repositories&#x27; is not used [-Werror,-Wunused-private-field]
   37 |     Repositories * repositories;
      |                    ^
1 error generated.
make[2]: *** [src/CMakeFiles/libpkgmanifest.dir/build.make:93: src/CMakeFiles/libpkgmanifest.dir/api/common/repositories.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/build/nix-23110-2992290814/source/src/api/input/input.cpp:1:
In file included from /nix/build/nix-23110-2992290814/source/src/api/input/input_impl.hpp:9:
/nix/build/nix-23110-2992290814/source/src/./api/common/repositories_impl.hpp:37:20: error: private field &#x27;repositories&#x27; is not used [-Werror,-Wunused-private-field]
   37 |     Repositories * repositories;
      |                    ^
1 error generated.
make[2]: *** [src/CMakeFiles/libpkgmanifest.dir/build.make:135: src/CMakeFiles/libpkgmanifest.dir/api/input/input.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:217: src/CMakeFiles/libpkgmanifest.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

python313Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-23110-2992290827/conda-26.1.0/dist /nix/build/nix-23110-2992290827/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/nix/build/nix-23110-2992290827/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

python314Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-23110-2992290826/conda-26.1.0/dist /nix/build/nix-23110-2992290826/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/nix/build/nix-23110-2992290826/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- libpkgmanifest
- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 13 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist

---

Error logs: `aarch64-darwin`

libpkgmanifest
<pre>[  2%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/exception.cpp.o
[  3%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/repository.cpp.o
[  5%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/version.cpp.o
[  6%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/input/input.cpp.o
In file included from /nix/build/nix-17699-2421451661/source/src/api/common/repositories.cpp:1:
/nix/build/nix-17699-2421451661/source/src/api/common/repositories_impl.hpp:37:20: error: private field &#x27;repositories&#x27; is not used [-Werror,-Wunused-private-field]
   37 |     Repositories * repositories;
      |                    ^
1 error generated.
make[2]: *** [src/CMakeFiles/libpkgmanifest.dir/build.make:93: src/CMakeFiles/libpkgmanifest.dir/api/common/repositories.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/build/nix-17699-2421451661/source/src/api/input/input.cpp:1:
In file included from /nix/build/nix-17699-2421451661/source/src/api/input/input_impl.hpp:9:
/nix/build/nix-17699-2421451661/source/src/./api/common/repositories_impl.hpp:37:20: error: private field &#x27;repositories&#x27; is not used [-Werror,-Wunused-private-field]
   37 |     Repositories * repositories;
      |                    ^
1 error generated.
make[2]: *** [src/CMakeFiles/libpkgmanifest.dir/build.make:135: src/CMakeFiles/libpkgmanifest.dir/api/input/input.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:217: src/CMakeFiles/libpkgmanifest.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

python313Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-17699-2421451673/conda-26.1.0/dist /nix/build/nix-17699-2421451673/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/nix/build/nix-17699-2421451673/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>

python314Packages.conda
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 26.1.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built conda-26.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-17699-2421451672/conda-26.1.0/dist /nix/build/nix-17699-2421451672/conda-26.1.0
Unpacking to: unpacked/conda-26.1.0...OK
Repacking wheel as ./conda-26.1.0-py3-none-any.whl...OK
/nix/build/nix-17699-2421451672/conda-26.1.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for conda-26.1.0-py3-none-any.whl
  - ruamel-yaml&lt;0.19,&gt;=0.11.14 not satisfied by version 0.19.1</pre>
