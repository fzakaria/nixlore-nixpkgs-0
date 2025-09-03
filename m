From: "MelihDarcanxyz" <MelihDarcanxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12-rapidocr-onnxruntime
Date: Wed, 03 Sep 2025 16:11:36 +0000
Message-ID: <439898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439898
X-GitHub-Login: MelihDarcanxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

- Install `python3.12-rapidocr-onnxruntime`

Couldn't really pinpoint the exact package that needs this as a dependency due to long list of packages in my system. The logs didn't give any more explanation unfortunately.

Edit: I guess it's about `python3.12-docling`. Thought OCR can be about that package, after removing it, the system continued the update process.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos-cuda.org/build/16064

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/x82s6qih3m5zrvi15ckmky2jfy4wfjqx-source
source root is source/python
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/python/tests/test_vino.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/jbnfsz5p3k19fd4np9bsmwqsyphcfxm1-setup-py-override-version-checking.patch
patching file setup_onnxruntime.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/build/source/docs/doc_whl_rapidocr_ort.md
running egg_info
creating rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info
writing rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/PKG-INFO
writing dependency_links to rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/dependency_links.txt
writing entry points to rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/entry_points.txt
writing requirements to rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/requires.txt
writing top-level names to rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/top_level.txt
writing manifest file 'rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/SOURCES.txt'
reading manifest file 'rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/SOURCES.txt'
writing manifest file 'rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/build/source/docs/doc_whl_rapidocr_ort.md
running bdist_wheel
running build
running build_py
creating build/lib/rapidocr_onnxruntime
copying rapidocr_onnxruntime/rapidocr_onnxruntime/__init__.py -> build/lib/rapidocr_onnxruntime
copying rapidocr_onnxruntime/rapidocr_onnxruntime/main.py -> build/lib/rapidocr_onnxruntime
creating build/lib/rapidocr_onnxruntime/cal_rec_boxes
copying rapidocr_onnxruntime/rapidocr_onnxruntime/cal_rec_boxes/__init__.py -> build/lib/rapidocr_onnxruntime/cal_rec_boxes
copying rapidocr_onnxruntime/rapidocr_onnxruntime/cal_rec_boxes/main.py -> build/lib/rapidocr_onnxruntime/cal_rec_boxes
creating build/lib/rapidocr_onnxruntime/ch_ppocr_det
copying rapidocr_onnxruntime/rapidocr_onnxruntime/ch_ppocr_det/utils.py -> build/lib/rapidocr_onnxruntime/ch_ppocr_det
copying rapidocr_onnxruntime/rapidocr_onnxruntime/ch_ppocr_det/text_detect.py -> build/lib/rapidocr_onnxruntime/ch_ppocr_det
copying rapidocr_onnxruntime/rapidocr_onnxruntime/ch_ppocr_det/__init__.py -> build/lib/rapidocr_onnxruntime/ch_ppocr_det
creating build/lib/rapidocr_onnxruntime/ch_ppocr_rec
copying rapidocr_onnxruntime/rapidocr_onnxruntime/ch_ppocr_rec/utils.py -> build/lib/rapidocr_onnxruntime/ch_ppocr_rec
copying rapidocr_onnxruntime/rapidocr_onnxruntime/ch_ppocr_rec/text_recognize.py -> build/lib/rapidocr_onnxruntime/ch_ppocr_rec
copying rapidocr_onnxruntime/rapidocr_onnxruntime/ch_ppocr_rec/__init__.py -> build/lib/rapidocr_onnxruntime/ch_ppocr_rec
creating build/lib/rapidocr_onnxruntime/ch_ppocr_cls
copying rapidocr_onnxruntime/rapidocr_onnxruntime/ch_ppocr_cls/text_cls.py -> build/lib/rapidocr_onnxruntime/ch_ppocr_cls
copying rapidocr_onnxruntime/rapidocr_onnxruntime/ch_ppocr_cls/utils.py -> build/lib/rapidocr_onnxruntime/ch_ppocr_cls
copying rapidocr_onnxruntime/rapidocr_onnxruntime/ch_ppocr_cls/__init__.py -> build/lib/rapidocr_onnxruntime/ch_ppocr_cls
creating build/lib/rapidocr_onnxruntime/utils
copying rapidocr_onnxruntime/rapidocr_onnxruntime/utils/infer_engine.py -> build/lib/rapidocr_onnxruntime/utils
copying rapidocr_onnxruntime/rapidocr_onnxruntime/utils/vis_res.py -> build/lib/rapidocr_onnxruntime/utils
copying rapidocr_onnxruntime/rapidocr_onnxruntime/utils/__init__.py -> build/lib/rapidocr_onnxruntime/utils
copying rapidocr_onnxruntime/rapidocr_onnxruntime/utils/process_img.py -> build/lib/rapidocr_onnxruntime/utils
copying rapidocr_onnxruntime/rapidocr_onnxruntime/utils/load_image.py -> build/lib/rapidocr_onnxruntime/utils
copying rapidocr_onnxruntime/rapidocr_onnxruntime/utils/logger.py -> build/lib/rapidocr_onnxruntime/utils
copying rapidocr_onnxruntime/rapidocr_onnxruntime/utils/parse_parameters.py -> build/lib/rapidocr_onnxruntime/utils
running egg_info
writing rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/PKG-INFO
writing dependency_links to rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/dependency_links.txt
writing entry points to rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/entry_points.txt
writing requirements to rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/requires.txt
writing top-level names to rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/top_level.txt
reading manifest file 'rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/SOURCES.txt'
writing manifest file 'rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info/SOURCES.txt'
copying rapidocr_onnxruntime/rapidocr_onnxruntime/config.yaml -> build/lib/rapidocr_onnxruntime
creating build/lib/rapidocr_onnxruntime/models
copying rapidocr_onnxruntime/rapidocr_onnxruntime/models/ch_PP-OCRv4_det_infer.onnx -> build/lib/rapidocr_onnxruntime/models
copying rapidocr_onnxruntime/rapidocr_onnxruntime/models/ch_PP-OCRv4_rec_infer.onnx -> build/lib/rapidocr_onnxruntime/models
copying rapidocr_onnxruntime/rapidocr_onnxruntime/models/ch_ppocr_mobile_v2.0_cls_infer.onnx -> build/lib/rapidocr_onnxruntime/models
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/rapidocr_onnxruntime
copying build/lib/rapidocr_onnxruntime/config.yaml -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime
creating build/bdist.linux-x86_64/wheel/rapidocr_onnxruntime/cal_rec_boxes
copying build/lib/rapidocr_onnxruntime/cal_rec_boxes/__init__.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/cal_rec_boxes
copying build/lib/rapidocr_onnxruntime/cal_rec_boxes/main.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/cal_rec_boxes
creating build/bdist.linux-x86_64/wheel/rapidocr_onnxruntime/ch_ppocr_det
copying build/lib/rapidocr_onnxruntime/ch_ppocr_det/utils.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/ch_ppocr_det
copying build/lib/rapidocr_onnxruntime/ch_ppocr_det/text_detect.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/ch_ppocr_det
copying build/lib/rapidocr_onnxruntime/ch_ppocr_det/__init__.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/ch_ppocr_det
creating build/bdist.linux-x86_64/wheel/rapidocr_onnxruntime/models
copying build/lib/rapidocr_onnxruntime/models/ch_PP-OCRv4_rec_infer.onnx -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/models
copying build/lib/rapidocr_onnxruntime/models/ch_ppocr_mobile_v2.0_cls_infer.onnx -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/models
copying build/lib/rapidocr_onnxruntime/models/ch_PP-OCRv4_det_infer.onnx -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/models
creating build/bdist.linux-x86_64/wheel/rapidocr_onnxruntime/ch_ppocr_rec
copying build/lib/rapidocr_onnxruntime/ch_ppocr_rec/utils.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/ch_ppocr_rec
copying build/lib/rapidocr_onnxruntime/ch_ppocr_rec/text_recognize.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/ch_ppocr_rec
copying build/lib/rapidocr_onnxruntime/ch_ppocr_rec/__init__.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/ch_ppocr_rec
creating build/bdist.linux-x86_64/wheel/rapidocr_onnxruntime/ch_ppocr_cls
copying build/lib/rapidocr_onnxruntime/ch_ppocr_cls/text_cls.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/ch_ppocr_cls
copying build/lib/rapidocr_onnxruntime/ch_ppocr_cls/utils.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/ch_ppocr_cls
copying build/lib/rapidocr_onnxruntime/ch_ppocr_cls/__init__.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/ch_ppocr_cls
creating build/bdist.linux-x86_64/wheel/rapidocr_onnxruntime/utils
copying build/lib/rapidocr_onnxruntime/utils/infer_engine.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/utils
copying build/lib/rapidocr_onnxruntime/utils/vis_res.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/utils
copying build/lib/rapidocr_onnxruntime/utils/__init__.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/utils
copying build/lib/rapidocr_onnxruntime/utils/process_img.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/utils
copying build/lib/rapidocr_onnxruntime/utils/load_image.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/utils
copying build/lib/rapidocr_onnxruntime/utils/logger.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/utils
copying build/lib/rapidocr_onnxruntime/utils/parse_parameters.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime/utils
copying build/lib/rapidocr_onnxruntime/__init__.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime
copying build/lib/rapidocr_onnxruntime/main.py -> build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime
running install_egg_info
Copying rapidocr_onnxruntime/rapidocr_onnxruntime.egg-info to build/bdist.linux-x86_64/wheel/./rapidocr_onnxruntime-1.4.4-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/rapidocr_onnxruntime-1.4.4.dist-info/WHEEL
creating '/build/source/python/dist/.tmp-0_nneg7n/rapidocr_onnxruntime-1.4.4-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'rapidocr_onnxruntime/__init__.py'
adding 'rapidocr_onnxruntime/config.yaml'
adding 'rapidocr_onnxruntime/main.py'
adding 'rapidocr_onnxruntime/cal_rec_boxes/__init__.py'
adding 'rapidocr_onnxruntime/cal_rec_boxes/main.py'
adding 'rapidocr_onnxruntime/ch_ppocr_cls/__init__.py'
adding 'rapidocr_onnxruntime/ch_ppocr_cls/text_cls.py'
adding 'rapidocr_onnxruntime/ch_ppocr_cls/utils.py'
adding 'rapidocr_onnxruntime/ch_ppocr_det/__init__.py'
adding 'rapidocr_onnxruntime/ch_ppocr_det/text_detect.py'
adding 'rapidocr_onnxruntime/ch_ppocr_det/utils.py'
adding 'rapidocr_onnxruntime/ch_ppocr_rec/__init__.py'
adding 'rapidocr_onnxruntime/ch_ppocr_rec/text_recognize.py'
adding 'rapidocr_onnxruntime/ch_ppocr_rec/utils.py'
adding 'rapidocr_onnxruntime/models/ch_PP-OCRv4_det_infer.onnx'
adding 'rapidocr_onnxruntime/models/ch_PP-OCRv4_rec_infer.onnx'
adding 'rapidocr_onnxruntime/models/ch_ppocr_mobile_v2.0_cls_infer.onnx'
adding 'rapidocr_onnxruntime/utils/__init__.py'
adding 'rapidocr_onnxruntime/utils/infer_engine.py'
adding 'rapidocr_onnxruntime/utils/load_image.py'
adding 'rapidocr_onnxruntime/utils/logger.py'
adding 'rapidocr_onnxruntime/utils/parse_parameters.py'
adding 'rapidocr_onnxruntime/utils/process_img.py'
adding 'rapidocr_onnxruntime/utils/vis_res.py'
adding 'rapidocr_onnxruntime-1.4.4.dist-info/METADATA'
adding 'rapidocr_onnxruntime-1.4.4.dist-info/WHEEL'
adding 'rapidocr_onnxruntime-1.4.4.dist-info/entry_points.txt'
adding 'rapidocr_onnxruntime-1.4.4.dist-info/top_level.txt'
adding 'rapidocr_onnxruntime-1.4.4.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mrapidocr_onnxruntime-1.4.4-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rapidocr_onnxruntime-1.4.4-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed rapidocr_onnxruntime-1.4.4-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/7a3b8l63vdf5kb0h1k0lkjsr4mz1rar7-python3.12-rapidocr-onnxruntime-1.4.4
checking for references to /build/ in /nix/store/7a3b8l63vdf5kb0h1k0lkjsr4mz1rar7-python3.12-rapidocr-onnxruntime-1.4.4...
patching script interpreter paths in /nix/store/7a3b8l63vdf5kb0h1k0lkjsr4mz1rar7-python3.12-rapidocr-onnxruntime-1.4.4
stripping (with command strip and flags -S -p) in  /nix/store/7a3b8l63vdf5kb0h1k0lkjsr4mz1rar7-python3.12-rapidocr-onnxruntime-1.4.4/lib /nix/store/7a3b8l63vdf5kb0h1k0lkjsr4mz1rar7-python3.12-rapidocr-onnxruntime-1.4.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/b670jsa4nigdxnbgljsv9nmcqyb26p4f-python3.12-rapidocr-onnxruntime-1.4.4-dist
checking for references to /build/ in /nix/store/b670jsa4nigdxnbgljsv9nmcqyb26p4f-python3.12-rapidocr-onnxruntime-1.4.4-dist...
patching script interpreter paths in /nix/store/b670jsa4nigdxnbgljsv9nmcqyb26p4f-python3.12-rapidocr-onnxruntime-1.4.4-dist
Rewriting #!/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/bin/python3.12 to #!/nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11
wrapping `/nix/store/7a3b8l63vdf5kb0h1k0lkjsr4mz1rar7-python3.12-rapidocr-onnxruntime-1.4.4/bin/rapidocr_onnxruntime'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: rapidocr_onnxruntime
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/test_vino.py --ignore-glob=tests/test_paddle.py -k not\ \(test_long_img\)
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source/python
[1mcollecting ... [0m[1m
collected 28 items / 1 deselected / 27 selected                                [0m

tests/test_ort.py Fatal Python error: Aborted

Current thread 0x00007ffff7f83740 (most recent call first):
  File "/nix/store/z9vpcn5cf2an0l0sv92k1wmngy6rh13g-python3.12-onnxruntime-1.22.0/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 561 in _create_inference_session
  File "/nix/store/z9vpcn5cf2an0l0sv92k1wmngy6rh13g-python3.12-onnxruntime-1.22.0/lib/python3.12/site-packages/onnxruntime/capi/onnxruntime_inference_collection.py", line 472 in __init__
  File "/build/source/python/rapidocr_onnxruntime/utils/infer_engine.py", line 43 in __init__
  File "/build/source/python/rapidocr_onnxruntime/ch_ppocr_det/text_detect.py", line 45 in __init__
  File "/build/source/python/rapidocr_onnxruntime/main.py", line 52 in __init__
  File "/build/source/python/tests/test_ort.py", line 39 in test_ort_cuda_warning
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py", line 159 in pytest_pyfunc_call
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py", line 1627 in runtest
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 174 in pytest_runtest_call
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 242 in <lambda>
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 341 in from_call
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 241 in call_and_report
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 132 in runtestprotocol
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 113 in pytest_runtest_protocol
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/6iwyxy5q5p1dmn8hfvvvrz9f5ia1g5dr-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/45qkw5qpx8p9krj65mwicpa4l8535qa4-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, yaml._yaml, PIL._imaging, PIL._imagingft, pyclipper._pyclipper, shapely.lib, shapely._geos, shapely._geometry_helpers, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md (total: 12)
/nix/store/4naw07v83hhwvy42r6w639b8idm2cr17-pytest-check-hook/nix-support/setup-hook: line 23:   275 Aborted                 (core dumped) /nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"
```
### Additional context

Changed my channels to stable (25.05) from unstable (25.11), and trying to update (or downgrade?) my system. Couldn't proceed due to this error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.11 (Xantusia), 25.11.20250828.dfb2f12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source`

### Notify maintainers

@pluiedev

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439898
