From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dvc-objects: 5.2.0 -> 5.3.1
Date: Mon, 09 Nov 2026 11:01:06 +0000
Message-ID: <585378.c6738389259@nixpkgs.nixlore.dev>
In-Reply-To: <585378@nixpkgs.nixlore.dev>
References: <585378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585378#issuecomment-6738389259
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585378`
Commit: `09fa53686fa8558d955ad187d9e78329d38426a7`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python313Packages.mmengine
- python313Packages.mmcv
- python314Packages.mmcv

  ✅ 29 packages built:

- python313Packages.dvc-objects
- python313Packages.dvc-webhdfs
- python313Packages.dvc-http
- python313Packages.dvc-azure
- python313Packages.dvc-gs
- python313Packages.dvc-webdav
- python313Packages.dvc-s3
- python314Packages.dvc-azure
- python314Packages.dvc-http
- python314Packages.dvc-objects
- python314Packages.dvc-oss
- python314Packages.dvc-data
- python313Packages.dvc-oss
- python313Packages.dvc-ssh
- python314Packages.dvc-ssh
- python313Packages.dvc-data
- python314Packages.dvc-s3
- python314Packages.dvc-webhdfs
- python314Packages.dvc-gs
- python314Packages.dvc-webdav
- python313Packages.dvc
- python313Packages.dvclive
- python313Packages.dvc-hdfs
- dvc
- dvc-with-remotes
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvclive
- python314Packages.mmengine

---

python313Packages.mmengine
<pre>tests/test_visualizer/test_visualizer.py::TestVisualizer::test_chain_call
  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_runner/test_runner.py::TestRunner::test_test - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/tmps_imjqor...
= 1 failed, 767 passed, 121 skipped, 118 deselected, 328 warnings in 195.96s (0:03:15) =</pre>

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/89dacwhngga7bach5w0qx1gxfh3bd1i4-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/89dacwhngga7bach5w0qx1gxfh3bd1i4-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
