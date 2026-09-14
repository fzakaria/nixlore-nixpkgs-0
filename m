From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywavelets: 1.9.0 -> 1.10.0
Date: Mon, 14 Sep 2026 17:05:57 +0000
Message-ID: <562243.c5667715212@nixpkgs.nixlore.dev>
In-Reply-To: <562243@nixpkgs.nixlore.dev>
References: <562243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562243#issuecomment-5667715212
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562243`
Commit: `3eed183171c8d14ffb8b3f8e881e560d0a245663`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- python313Packages.imagededup
- python313Packages.tsfresh
- python313Packages.ydata-profiling
- python314Packages.imagededup
- python314Packages.tsfresh

  ✅ 27 packages built:

- ghunt
- python313Packages.cleanvision
- python313Packages.imagehash
- python313Packages.biosppy
- python313Packages.invisible-watermark
- python313Packages.neurokit2
- python313Packages.pyssim
- python313Packages.pywavelets
- python313Packages.sigima
- python313Packages.visions
- python313Packages.datalab-platform
- datalab
- python314Packages.datalab-platform
- paperless-ngx
- python314Packages.imagehash
- python314Packages.biosppy
- python314Packages.invisible-watermark
- python314Packages.pyssim
- python314Packages.pywavelets
- python314Packages.cleanvision
- python314Packages.neurokit2
- python314Packages.visions
- python314Packages.sigima
- python314Packages.pyradiomics
- python313Packages.pyradiomics
- python313Packages.cleanlab
- sitespeed-io

---

Error logs: `x86_64-linux`

python313Packages.imagededup
<pre>shrinking /nix/store/p1wxl0jfy56hpry1n2ingdzr16rvk5l4-python3.13-imagededup-03.3/lib/python3.13/site-packages/brute_force_cython_ext.cpython-313-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/p1wxl0jfy56hpry1n2ingdzr16rvk5l4-python3.13-imagededup-03.3...
patching script interpreter paths in /nix/store/p1wxl0jfy56hpry1n2ingdzr16rvk5l4-python3.13-imagededup-03.3
stripping (with command strip and flags -S -p) in /nix/store/p1wxl0jfy56hpry1n2ingdzr16rvk5l4-python3.13-imagededup-03.3/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/8hdrvb01bgvv0brd83m1pjsfwycdxlmi-python3.13-imagededup-03.3-dist
checking for references to /build/ in /nix/store/8hdrvb01bgvv0brd83m1pjsfwycdxlmi-python3.13-imagededup-03.3-dist...
patching script interpreter paths in /nix/store/8hdrvb01bgvv0brd83m1pjsfwycdxlmi-python3.13-imagededup-03.3-dist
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
Check whether the following modules can be imported: imagededup
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase</pre>

python313Packages.tsfresh
<pre>                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b573ha6rxilqkcsw8j40yhkywk28vmlw-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/617y2m88sjwyx93z91irxm04zk7hnccc-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/617y2m88sjwyx93z91irxm04zk7hnccc-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/617y2m88sjwyx93z91irxm04zk7hnccc-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 520, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/617y2m88sjwyx93z91irxm04zk7hnccc-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 12, in &lt;module&gt;
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.ydata-profiling
<pre>adding &#x27;ydata_profiling/visualisation/utils.py&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/METADATA&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/WHEEL&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/entry_points.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/top_level.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ydata_profiling-4.18.1-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/ydata_profiling-4.18.1...OK
Repacking wheel as ./ydata_profiling-4.18.1-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ydata_profiling-4.18.1-py2.py3-none-any.whl
  - pandas!=1.4.0,&lt;3.0,&gt;1.5 not satisfied by version 3.0.4
  - visions&lt;0.8.2,&gt;=0.7.5 not satisfied by version 0.8.2</pre>

python314Packages.imagededup
<pre>stripping (with command strip and flags -S -p) in /nix/store/5qgsm9wxlm43m5ja09m9x5c604wfs87p-python3.14-imagededup-03.3/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/shv0f3s9mlwg35hvjbqzp8hfqy77fili-python3.14-imagededup-03.3-dist
checking for references to /build/ in /nix/store/shv0f3s9mlwg35hvjbqzp8hfqy77fili-python3.14-imagededup-03.3-dist...
patching script interpreter paths in /nix/store/shv0f3s9mlwg35hvjbqzp8hfqy77fili-python3.14-imagededup-03.3-dist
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
Check whether the following modules can be imported: imagededup
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The &#x27;imagededup&#x27; derivation has version &#x27;03.3&#x27; but .dist-info/METADATA specifies version &#x27;0.3.3&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.tsfresh
<pre>                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/khhd398h6fy0alc7fjfyqssd1bz58xr1-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 520, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 12, in &lt;module&gt;
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
