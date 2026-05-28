From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] libsolv: 0.7.35 -> 0.7.37
Date: Thu, 28 May 2026 21:43:36 +0000
Message-ID: <523789.r4385015074@nixpkgs.nixlore.dev>
In-Reply-To: <523789@nixpkgs.nixlore.dev>
References: <523789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523789#pullrequestreview-4385015074
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Also confirmed the builds, no new failure.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523789`
Commit: `c0ec54b02edb287fa7005aaf950897097f590bd7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rpm-ostree

  :white_check_mark: 20 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf4
- dnf5
- libdnf (python313Packages.libdnf)
- libmamba
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python312Packages.conda
- python312Packages.conda-libmamba-solver
- python312Packages.dnf-plugins-core
- python312Packages.dnf4
- python312Packages.libdnf
- python312Packages.libmambapy
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.dnf4
- python313Packages.libmambapy
- tdnf

---

rpm-ostree
<pre>    Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
    to tell CMake that the project requires at least &lt;min&gt; but has been updated
    to work with policies introduced by &lt;max&gt; or earlier.

    Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

  thread &#x27;main&#x27; (20134) panicked at /build/rpm-ostree-2024.8/vendor/cmake/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make[2]: *** [Makefile:4736: cargo-build] Error 101
make[2]: Leaving directory &#x27;/build/rpm-ostree-2024.8&#x27;
make[1]: *** [Makefile:3728: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/rpm-ostree-2024.8&#x27;
make: *** [Makefile:1636: all] Error 2</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
