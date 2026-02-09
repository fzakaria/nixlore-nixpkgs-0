From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ultralytics: 8.4.9 -> 8.4.13
Date: Mon, 09 Feb 2026 11:15:44 +0000
Message-ID: <488684.c3871105085@nixpkgs.nixlore.dev>
In-Reply-To: <488684@nixpkgs.nixlore.dev>
References: <488684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488684#issuecomment-3871105085
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488684`
Commit: `433b7b1ad280c60e429ccc67206208e3eafc12d6`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

---

Error logs: `x86_64-darwin`

python313Packages.ultralytics
<pre>Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: ultralytics
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest tests/test_python.py -k not\ \(test_predict_gray_and_4ch\)\ and\ not\ \(test_all_model_yamls\)\ and\ not\ \(test_data_annotator\)\ and\ not\ \(test_labels_and_crops\)\ and\ not\ \(test_model_embeddings\)\ and\ not\ \(test_model_methods\)\ and\ not\ \(test_predict_callback_and_setup\)\ and\ not\ \(test_predict_grey_and_4ch\)\ and\ not\ \(test_predict_img\)\ and\ not\ \(test_predict_txt\)\ and\ not\ \(test_predict_visualize\)\ and\ not\ \(test_results\)\ and\ not\ \(test_train_pretrained\)\ and\ not\ \(test_train_scratch\)\ and\ not\ \(test_utils_torchutils\)\ and\ not\ \(test_val\)\ and\ not\ \(test_workflow\)\ and\ not\ \(test_yolo_world\)\ and\ not\ \(test_yolov10\)\ and\ not\ \(test_yoloe\)\ and\ not\ \(test_multichannel\)\ and\ not\ \(test_grayscale\)\ and\ not\ \(test_utils_checks\)\ and\ not\ \(test_utils_benchmarks\)\ and\ not\ \(test_train_ndjson\)
============================= test session starts ==============================
platform darwin -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-39658-3810773336/source
configfile: pyproject.toml
plugins: hypothesis-6.145.1
collected 76 items / 48 deselected / 28 selected

tests/test_python.py Fatal Python error: Segmentation fault

Thread 0x0000000202492e40 (most recent call first):
  File &quot;/nix/var/nix/builds/nix-39658-3810773336/source/ultralytics/utils/torch_utils.py&quot;, line 255 in fuse_conv_and_bn
  File &quot;/nix/var/nix/builds/nix-39658-3810773336/source/ultralytics/nn/tasks.py&quot;, line 236 in fuse
  File &quot;/nix/var/nix/builds/nix-39658-3810773336/source/ultralytics/nn/autobackend.py&quot;, line 223 in __init__
  File &quot;/nix/store/hyvj1hjp65pz4vid43s79ysr24jdyllw-python3.13-torch-2.9.1/lib/python3.13/site-packages/torch/utils/_contextlib.py/nix/store/ial0ri1xc2ycv0bifmj9abxrvhwifzlz-pytest-check-hook/nix-support/setup-hook: line 23: 40657 Segmentation fault: 11     /nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.ultralytics
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: ultralytics
pythonImportsCheckPhase completed in 1 minutes 49 seconds
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest tests/test_python.py -k not\ \(test_predict_gray_and_4ch\)\ and\ not\ \(test_all_model_yamls\)\ and\ not\ \(test_data_annotator\)\ and\ not\ \(test_labels_and_crops\)\ and\ not\ \(test_model_embeddings\)\ and\ not\ \(test_model_methods\)\ and\ not\ \(test_predict_callback_and_setup\)\ and\ not\ \(test_predict_grey_and_4ch\)\ and\ not\ \(test_predict_img\)\ and\ not\ \(test_predict_txt\)\ and\ not\ \(test_predict_visualize\)\ and\ not\ \(test_results\)\ and\ not\ \(test_train_pretrained\)\ and\ not\ \(test_train_scratch\)\ and\ not\ \(test_utils_torchutils\)\ and\ not\ \(test_val\)\ and\ not\ \(test_workflow\)\ and\ not\ \(test_yolo_world\)\ and\ not\ \(test_yolov10\)\ and\ not\ \(test_yoloe\)\ and\ not\ \(test_multichannel\)\ and\ not\ \(test_grayscale\)\ and\ not\ \(test_utils_checks\)\ and\ not\ \(test_utils_benchmarks\)\ and\ not\ \(test_train_ndjson\)
============================= test session starts ==============================
platform darwin -- Python 3.14.2, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-93003-1099661570/source
configfile: pyproject.toml
plugins: hypothesis-6.145.1
collected 76 items / 48 deselected / 28 selected

tests/test_python.py Fatal Python error: Fatal Python error: Segmentation fault

/nix/store/lmznla43cfj0dg4h7yzqaih1x7z585zr-pytest-check-hook/nix-support/setup-hook: line 23: 27618 Segmentation fault: 11     /nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
