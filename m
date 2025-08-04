From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightning-utilities: 0.15.0 -> 0.15.1
Date: Mon, 04 Aug 2025 20:51:03 +0000
Message-ID: <431019.c3152375270@nixpkgs.nixlore.dev>
In-Reply-To: <431019@nixpkgs.nixlore.dev>
References: <431019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431019#issuecomment-3152375270
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431019`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16733707174

---
### `x86_64-linux`

  :x: 38 packages failed to build:

- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist
- python312Packages.gluonts
- python312Packages.gluonts.dist
- python312Packages.lightning
- python312Packages.lightning-utilities
- python312Packages.lightning-utilities.dist
- python312Packages.lightning.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.torchmetrics
- python312Packages.torchmetrics.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.lightning
- python313Packages.lightning-utilities
- python313Packages.lightning-utilities.dist
- python313Packages.lightning.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.torchmetrics
- python313Packages.torchmetrics.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python312Packages.lightning-utilities
<pre>0.01s call     tests/unittests/core/test_imports.py::test_get_dependency_min_version_spec
0.01s setup    tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional]
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional]
0.01s setup    src/lightning_utilities/cli/dependencies.py::lightning_utilities.cli.dependencies._replace_package_name
0.01s teardown src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.module_available
0.01s setup    src/lightning_utilities/core/enums.py::lightning_utilities.core.enums.StrEnum
0.01s teardown tests/unittests/core/test_imports.py::test_torch_class_raised
0.01s setup    tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[positional]
0.01s call     tests/unittests/cli/test_dependencies.py::test_prune_packages_txt
0.01s call     tests/unittests/core/test_imports.py::test_lazy_import
=========================== short test summary info ============================
FAILED tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::test_version - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[optional] - assert 1 == 0
============ 8 failed, 51 passed, 4 deselected, 5 warnings in 4.17s ============</pre>

python313Packages.lightning-utilities
<pre>0.01s setup    tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional]
0.01s call     src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.module_available
0.01s teardown tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml
0.01s call     tests/unittests/core/test_apply_func.py::test_application_to_collection_return_type[ori1-target1]
0.01s setup    tests/unittests/core/test_imports.py::testcompare_version
0.01s call     src/lightning_utilities/core/enums.py::lightning_utilities.core.enums.StrEnum
0.01s call     tests/unittests/core/test_imports.py::test_get_dependency_min_version_spec
0.01s setup    tests/unittests/core/test_apply_func.py::test_application_to_collection_return_type[ori2-target2]
0.01s call     tests/unittests/core/test_imports.py::test_requirement_cache_with_extras
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[mixed]
=========================== short test summary info ============================
FAILED tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::test_version - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[optional] - assert 1 == 0
============ 8 failed, 51 passed, 4 deselected, 5 warnings in 4.15s ============</pre>

---
### `aarch64-linux`

  :x: 38 packages failed to build:

- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist
- python312Packages.gluonts
- python312Packages.gluonts.dist
- python312Packages.lightning
- python312Packages.lightning-utilities
- python312Packages.lightning-utilities.dist
- python312Packages.lightning.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.torchmetrics
- python312Packages.torchmetrics.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.lightning
- python313Packages.lightning-utilities
- python313Packages.lightning-utilities.dist
- python313Packages.lightning.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.torchmetrics
- python313Packages.torchmetrics.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-linux`

python312Packages.lightning-utilities
<pre>0.01s call     tests/unittests/core/test_apply_func.py::test_apply_to_collection_allow_frozen_dataclass
0.01s setup    tests/unittests/core/test_inheritance.py::test_get_all_subclasses
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[mixed]
0.01s call     tests/unittests/core/test_imports.py::test_get_dependency_min_version_spec
0.01s call     src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.requires
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional]
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[positional]
0.01s teardown tests/unittests/core/test_apply_func.py::test_apply_to_collection_allow_frozen_dataclass
0.01s teardown scripts/adjust-torch-versions.py::adjust-torch-versions._determine_torchaudio
0.01s teardown tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional]
=========================== short test summary info ============================
FAILED tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::test_version - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[optional] - assert 1 == 0
============ 8 failed, 51 passed, 4 deselected, 5 warnings in 3.06s ============</pre>

python313Packages.lightning-utilities
<pre>0.02s call     tests/unittests/cli/test_dependencies.py::test_oldest_packages_txt
0.01s setup    tests/unittests/cli/test_dependencies.py::test_prune_packages_txt
0.01s call     tests/unittests/core/test_enums.py::test_create_from_string
0.01s teardown tests/unittests/cli/test_dependencies.py::test_replace_packages_txt
0.01s call     tests/unittests/cli/test_dependencies.py::test_replace_packages_txt
0.01s setup    tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[optional]
0.01s setup    src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.module_available
0.01s setup    tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional]
0.01s call     scripts/adjust-torch-versions.py::adjust-torch-versions._determine_torchaudio
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional]
=========================== short test summary info ============================
FAILED tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::test_version - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[optional] - assert 1 == 0
============ 8 failed, 51 passed, 4 deselected, 5 warnings in 2.76s ============</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 38 packages failed to build:

- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist
- python312Packages.gluonts
- python312Packages.gluonts.dist
- python312Packages.lightning
- python312Packages.lightning-utilities
- python312Packages.lightning-utilities.dist
- python312Packages.lightning.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.torchmetrics
- python312Packages.torchmetrics.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.lightning
- python313Packages.lightning-utilities
- python313Packages.lightning-utilities.dist
- python313Packages.lightning.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.torchmetrics
- python313Packages.torchmetrics.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-darwin`

python312Packages.lightning-utilities
<pre>0.04s call     tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml
0.01s call     tests/unittests/core/test_imports.py::test_requirement_cache
0.01s call     scripts/adjust-torch-versions.py::adjust-torch-versions.find_latest
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional]
0.01s call     src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.requires
0.01s setup    scripts/adjust-torch-versions.py::adjust-torch-versions._determine_torchaudio
0.01s call     tests/unittests/core/test_imports.py::test_get_dependency_min_version_spec
0.01s teardown tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[mixed]

(6 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::test_version - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[optional] - assert 1 == 0
============ 8 failed, 51 passed, 4 deselected, 5 warnings in 6.28s ============</pre>

python313Packages.lightning-utilities
<pre>0.16s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional]
0.05s call     tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml
0.03s call     src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.requires
0.03s call     scripts/adjust-torch-versions.py::adjust-torch-versions._determine_torchvision
0.02s call     src/lightning_utilities/core/enums.py::lightning_utilities.core.enums.StrEnum
0.01s call     tests/unittests/core/test_imports.py::test_requirement_cache
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional]
0.01s call     tests/unittests/core/test_imports.py::test_get_dependency_min_version_spec

(7 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::test_version - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[optional] - assert 1 == 0
============ 8 failed, 51 passed, 4 deselected, 5 warnings in 6.76s ============</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 38 packages failed to build:

- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist
- python312Packages.gluonts
- python312Packages.gluonts.dist
- python312Packages.lightning
- python312Packages.lightning-utilities
- python312Packages.lightning-utilities.dist
- python312Packages.lightning.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.torchmetrics
- python312Packages.torchmetrics.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.lightning
- python313Packages.lightning-utilities
- python313Packages.lightning-utilities.dist
- python313Packages.lightning.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.torchmetrics
- python313Packages.torchmetrics.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-darwin`

python312Packages.lightning-utilities
<pre>0.10s call     tests/unittests/cli/test_command_line.py::test_version
0.05s call     tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml
0.05s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[positional]
0.04s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional]
0.03s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[mixed]
0.03s call     tests/unittests/core/test_apply_func.py::test_apply_to_collection_allow_frozen_dataclass
0.02s call     tests/unittests/core/test_imports.py::test_requirement_cache
0.01s call     tests/unittests/cli/test_dependencies.py::test_replace_packages_txt

(11 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::test_version - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[optional] - assert 1 == 0
============ 8 failed, 51 passed, 4 deselected, 5 warnings in 1.58s ============</pre>

python313Packages.lightning-utilities
<pre>0.12s call     tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional]
0.10s call     tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional]
0.10s call     tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional]
0.05s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[positional]
0.04s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional]
0.03s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[mixed]
0.01s call     tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml
0.01s call     tests/unittests/core/test_imports.py::test_requirement_cache

(13 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::test_version - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_prune_pkgs[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_set_oldest[optional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[positional] - assert 1 == 0
FAILED tests/unittests/cli/test_command_line.py::TestRequirements::test_requirements_replace_pkg[optional] - assert 1 == 0
============ 8 failed, 51 passed, 4 deselected, 5 warnings in 1.49s ============</pre>
