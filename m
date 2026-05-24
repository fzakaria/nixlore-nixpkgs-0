From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] libsolv: 0.7.35 -> 0.7.37
Date: Sun, 24 May 2026 22:24:55 +0000
Message-ID: <523789.c4530260545@nixpkgs.nixlore.dev>
In-Reply-To: <523789@nixpkgs.nixlore.dev>
References: <523789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523789#issuecomment-4530260545
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523789`
Commit: [`c0ec54b02edb287fa7005aaf950897097f590bd7`](https://github.com/NixOS/nixpkgs/commit/c0ec54b02edb287fa7005aaf950897097f590bd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0ec54b02edb287fa7005aaf950897097f590bd7..pull/523789/head))
Merge: [`8b6348bf8d23b1455b3285903ad6e4cef2d21339`](https://github.com/NixOS/nixpkgs/commit/8b6348bf8d23b1455b3285903ad6e4cef2d21339)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26373580312

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man

  :white_check_mark: 37 packages built:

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
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- python312Packages.conda-libmamba-solver.dist
- python312Packages.conda.dist
- python312Packages.dnf-plugins-core
- python312Packages.dnf-plugins-core.man
- python312Packages.dnf4
- python312Packages.dnf4.man
- python312Packages.dnf4.py
- python312Packages.libdnf (python312Packages.libdnf.dev, python312Packages.libdnf.py)
- python312Packages.libmambapy
- python312Packages.libmambapy.dist
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- tdnf

---

Error logs: `x86_64-linux`

rpm-ostree
<pre>    Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
    to tell CMake that the project requires at least &lt;min&gt; but has been updated
    to work with policies introduced by &lt;max&gt; or earlier.

    Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

  thread &#x27;main&#x27; (20812) panicked at /build/rpm-ostree-2024.8/vendor/cmake/src/lib.rs:1098:5:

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

  :x: 4 packages failed to build:

- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man

  :white_check_mark: 37 packages built:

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
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- python312Packages.conda-libmamba-solver.dist
- python312Packages.conda.dist
- python312Packages.dnf-plugins-core
- python312Packages.dnf-plugins-core.man
- python312Packages.dnf4
- python312Packages.dnf4.man
- python312Packages.dnf4.py
- python312Packages.libdnf (python312Packages.libdnf.dev, python312Packages.libdnf.py)
- python312Packages.libmambapy
- python312Packages.libmambapy.dist
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- tdnf

---

Error logs: `aarch64-linux`

rpm-ostree
<pre>    Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
    to tell CMake that the project requires at least &lt;min&gt; but has been updated
    to work with policies introduced by &lt;max&gt; or earlier.

    Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

  thread &#x27;main&#x27; (20812) panicked at /build/rpm-ostree-2024.8/vendor/cmake/src/lib.rs:1098:5:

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

  :white_check_mark: 17 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- python312Packages.conda-libmamba-solver.dist
- python312Packages.conda.dist
- python312Packages.libmambapy
- python312Packages.libmambapy.dist
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 17 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- python312Packages.conda-libmamba-solver.dist
- python312Packages.conda.dist
- python312Packages.libmambapy
- python312Packages.libmambapy.dist
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
