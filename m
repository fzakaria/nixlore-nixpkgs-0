From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes: ignore PendingDeprecationWarning
Date: Fri, 14 Aug 2026 23:07:23 +0000
Message-ID: <552796.c5299034203@nixpkgs.nixlore.dev>
In-Reply-To: <552796@nixpkgs.nixlore.dev>
References: <552796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552796#issuecomment-5299034203
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552796`
Commit: `022da8ed2bb90cdce389f4c8628cdf13ce3aba22`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.qcodes-contrib-drivers
- python314Packages.qcodes-contrib-drivers

  :white_check_mark: 2 packages built:

- python313Packages.qcodes
- python314Packages.qcodes

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.qcodes-contrib-drivers
- python314Packages.qcodes-contrib-drivers

  :white_check_mark: 2 packages built:

- python313Packages.qcodes
- python314Packages.qcodes

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.qcodes-contrib-drivers
- python314Packages.qcodes-contrib-drivers

  :white_check_mark: 2 packages built:

- python313Packages.qcodes
- python314Packages.qcodes

---

python313Packages.qcodes-contrib-drivers
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qcodes_contrib_drivers
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;qcodes-contrib-drivers&#x27; derivation has version &#x27;0.25.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

---

python313Packages.qcodes-contrib-drivers
<pre>stripping (with command strip and flags -S -p) in /nix/store/4q9qhk9zdkdln9lrja79gd1aq1s8rqgx-python3.13-qcodes-contrib-drivers-0.25.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/csvxkfpj85yh8frgpljr2cl8z2bamr4h-python3.13-qcodes-contrib-drivers-0.25.0-dist
checking for references to /build/ in /nix/store/csvxkfpj85yh8frgpljr2cl8z2bamr4h-python3.13-qcodes-contrib-drivers-0.25.0-dist...
patching script interpreter paths in /nix/store/csvxkfpj85yh8frgpljr2cl8z2bamr4h-python3.13-qcodes-contrib-drivers-0.25.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qcodes_contrib_drivers
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;qcodes-contrib-drivers&#x27; derivation has version &#x27;0.25.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.qcodes-contrib-drivers
<pre>stripping (with command strip and flags -S -p) in /nix/store/k0fim7jvfsaifh8a327bc6haajpj37k3-python3.14-qcodes-contrib-drivers-0.25.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/c38s5mc1m36cgip2xb8k8086y23qpps8-python3.14-qcodes-contrib-drivers-0.25.0-dist
checking for references to /build/ in /nix/store/c38s5mc1m36cgip2xb8k8086y23qpps8-python3.14-qcodes-contrib-drivers-0.25.0-dist...
patching script interpreter paths in /nix/store/c38s5mc1m36cgip2xb8k8086y23qpps8-python3.14-qcodes-contrib-drivers-0.25.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qcodes_contrib_drivers
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;qcodes-contrib-drivers&#x27; derivation has version &#x27;0.25.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

---

python313Packages.qcodes-contrib-drivers
<pre>patching script interpreter paths in /nix/store/z0jk9mw51ls1cy9vs5krx80lj55fdpyy-python3.13-qcodes-contrib-drivers-0.25.0
stripping (with command strip and flags -S) in /nix/store/z0jk9mw51ls1cy9vs5krx80lj55fdpyy-python3.13-qcodes-contrib-drivers-0.25.0/lib
checking for references to /nix/var/nix/builds/nix-94927-1139625399/ in /nix/store/a8lpf49amxfjvn2px6vj8kbqbg1lj1p1-python3.13-qcodes-contrib-drivers-0.25.0-dist...
patching script interpreter paths in /nix/store/a8lpf49amxfjvn2px6vj8kbqbg1lj1p1-python3.13-qcodes-contrib-drivers-0.25.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qcodes_contrib_drivers
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;qcodes-contrib-drivers&#x27; derivation has version &#x27;0.25.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.qcodes-contrib-drivers
<pre>patching script interpreter paths in /nix/store/6kg0ss09fg72001hixskh4r56swi7dsw-python3.14-qcodes-contrib-drivers-0.25.0
stripping (with command strip and flags -S) in /nix/store/6kg0ss09fg72001hixskh4r56swi7dsw-python3.14-qcodes-contrib-drivers-0.25.0/lib
checking for references to /nix/var/nix/builds/nix-96031-1440740212/ in /nix/store/2jk6gwmgyp482k7c4w8r6xhpi720ws2i-python3.14-qcodes-contrib-drivers-0.25.0-dist...
patching script interpreter paths in /nix/store/2jk6gwmgyp482k7c4w8r6xhpi720ws2i-python3.14-qcodes-contrib-drivers-0.25.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qcodes_contrib_drivers
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;qcodes-contrib-drivers&#x27; derivation has version &#x27;0.25.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
