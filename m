From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: 2.14 -> 2.15
Date: Tue, 12 May 2026 23:43:52 +0000
Message-ID: <519564.c4435724095@nixpkgs.nixlore.dev>
In-Reply-To: <519564@nixpkgs.nixlore.dev>
References: <519564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519564#issuecomment-4435724095
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519564 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package python314Packages.transformer-engine.tests --package python314Packages.transformer-engine --package python3Packages.transformer-engine --package python3Packages.transformer-engine.tests`
Commit: `3f16dedc1a84099a3cacb507be2417b994de9869`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python3Packages.transformer-engine.tests.withCusolvermp
- python3Packages.transformer-engine.tests.withCusolvermp.dist (python3Packages.transformer-engine.tests.withCusolvermp.dist.dist)

  :white_check_mark: 6 packages built:

- python3Packages.transformer-engine
- python3Packages.transformer-engine.dist (python3Packages.transformer-engine.dist.dist)
- python3Packages.transformer-engine.tests.withMpi
- python3Packages.transformer-engine.tests.withMpi.dist (python3Packages.transformer-engine.tests.withMpi.dist.dist)
- python3Packages.transformer-engine.tests.withNvshmem
- python3Packages.transformer-engine.tests.withNvshmem.dist (python3Packages.transformer-engine.tests.withNvshmem.dist.dist)

---

Error logs: `x86_64-linux`

python3Packages.transformer-engine.tests.withCusolvermp
<pre>  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/build/source/build_tools/build_ext.py&quot;, line 127, in run
    ext._build_cmake(
    ~~~~~~~~~~~~~~~~^
        build_dir=build_dir,
        ^^^^^^^^^^^^^^^^^^^^
        install_dir=install_dir,
        ^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/build/source/build_tools/build_ext.py&quot;, line 97, in _build_cmake
    raise RuntimeError(f&quot;Error when running CMake: {e}&quot;)
RuntimeError: Error when running CMake: Command &#x27;[&#x27;/nix/store/v2i1hgv567g3v91im5x4g5bff52143i0-cmake-4.1.2/bin/cmake&#x27;, &#x27;-S&#x27;, &#x27;/build/source/transformer_engine/common&#x27;, &#x27;-B&#x27;, &#x27;/build/source/build/cmake&#x27;, &#x27;-DPython_EXECUTABLE=/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13&#x27;, &#x27;-DPython_INCLUDE_DIR=/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/include/python3.13&#x27;, &#x27;-DPython_SITEARCH=/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/site-packages&#x27;, &#x27;-DCMAKE_BUILD_TYPE=Release&#x27;, &#x27;-DCMAKE_INSTALL_PREFIX=/build/source/build/lib.linux-x86_64-cpython-313&#x27;, &#x27;-DCMAKE_CUDA_ARCHITECTURES=75;80;86;89;90;100;120&#x27;, &#x27;-DNVTE_WITH_CUSOLVERMP=ON&#x27;, &#x27;-DCUSOLVERMP_DIR=/nix/store/mdlyb2fbvajsq0jvxvn619fmb3sbb4f8-cuda12.9-libcusolvermp-0.7.0.833&#x27;, &#x27;-DCUDNN_FRONTEND_INCLUDE_DIR:STRING=/nix/store/19bkx1zqfvsqn8g3f45s5qv4rv6cpqxw-cuda12.9-cudnn-frontend-1.16.0/include&#x27;, &#x27;-Dpybind11_DIR=/nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/lib/python3.13/site-packages/pybind11/share/cmake/pybind11&#x27;, &#x27;-GNinja&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
