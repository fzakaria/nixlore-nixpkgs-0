From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lightning-utilities: 0.14.3 -> 0.15.0
Date: Sat, 26 Jul 2025 09:26:07 +0000
Message-ID: <428555.c3121560410@nixpkgs.nixlore.dev>
In-Reply-To: <428555@nixpkgs.nixlore.dev>
References: <428555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428555#issuecomment-3121560410
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428555`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16538162991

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
<pre>0.01s call     scripts/adjust-torch-versions.py::adjust-torch-versions.find_latest
0.01s teardown tests/unittests/core/test_enums.py::test_comparison_with_other_enum
0.01s call     tests/unittests/core/test_overrides.py::test_is_overridden
0.01s setup    tests/unittests/core/test_rank_zero.py::test_rank_prefixed_message[0]
0.01s call     src/lightning_utilities/cli/dependencies.py::lightning_utilities.cli.dependencies._replace_package_name
0.01s setup    tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml
0.01s call     tests/unittests/core/test_imports.py::test_get_dependency_min_version_spec
0.01s call     tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml
0.01s setup    tests/unittests/core/test_inheritance.py::test_get_all_subclasses
0.01s call     tests/unittests/core/test_imports.py::test_lazy_import
0.01s call     scripts/adjust-torch-versions.py::adjust-torch-versions._determine_torchvision
0.01s teardown tests/unittests/core/test_imports.py::test_requirement_cache_with_prerelease_package
0.01s teardown tests/unittests/cli/test_dependencies.py::test_replace_packages_txt
0.01s setup    tests/unittests/cli/test_dependencies.py::test_prune_packages_txt
0.01s teardown tests/unittests/core/test_imports.py::test_rand_class_passed

(2 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml - ModuleNotFoundError: No module named 'tomlkit'
============ 1 failed, 49 passed, 4 deselected, 5 warnings in 1.44s ============</pre>

python313Packages.lightning-utilities
<pre>        """Replace all `>=` with `==` in the standard pyproject.toml file in [project.dependencies]."""
>       import tomlkit
E       ModuleNotFoundError: No module named 'tomlkit'

src/lightning_utilities/cli/dependencies.py:57: ModuleNotFoundError
============================= slowest 25 durations =============================
0.11s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.01s call     src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.requires
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.01s call     src/lightning_utilities/core/enums.py::lightning_utilities.core.enums.StrEnum
0.01s setup    tests/unittests/core/test_imports.py::test_get_dependency_min_version_spec
0.01s call     tests/unittests/core/test_imports.py::test_requirement_cache
0.01s call     tests/unittests/core/test_imports.py::test_get_dependency_min_version_spec
0.01s setup    src/lightning_utilities/cli/dependencies.py::lightning_utilities.cli.dependencies._replace_package_name
0.01s setup    src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.package_available

(16 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml - ModuleNotFoundError: No module named 'tomlkit'
============ 1 failed, 49 passed, 4 deselected, 5 warnings in 1.26s ============</pre>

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
<pre>fname = '/build/pytest-of-nixbld/pytest-0/test_oldest_packages_pyproject0/pyproject.toml'

    def _replace_min_pyproject_toml(fname: str) -> None:
        """Replace all `>=` with `==` in the standard pyproject.toml file in [project.dependencies]."""
>       import tomlkit
E       ModuleNotFoundError: No module named 'tomlkit'

src/lightning_utilities/cli/dependencies.py:57: ModuleNotFoundError
============================= slowest 25 durations =============================
0.04s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.01s call     src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.requires
0.01s setup    tests/unittests/core/test_enums.py::test_consistency
0.01s setup    scripts/adjust-torch-versions.py::adjust-torch-versions._determine_torchtext
0.01s setup    src/lightning_utilities/core/imports.py::lightning_utilities.core.imports.module_available
0.01s call     tests/unittests/core/test_imports.py::test_requirement_cache

(19 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml - ModuleNotFoundError: No module named 'tomlkit'
============ 1 failed, 49 passed, 4 deselected, 5 warnings in 0.82s ============</pre>

python313Packages.lightning-utilities
<pre>============================= slowest 25 durations =============================
0.05s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.02s setup    tests/unittests/core/test_enums.py::test_consistency
0.02s call     tests/unittests/core/test_enums.py::test_consistency
0.01s call     tests/unittests/core/test_imports.py::test_requirement_cache
0.01s call     tests/unittests/core/test_overrides.py::test_is_overridden
0.01s call     tests/unittests/core/test_enums.py::test_comparison_with_other_enum
0.01s setup    tests/unittests/cli/test_dependencies.py::test_prune_packages_txt
0.01s call     tests/unittests/core/test_apply_func.py::test_apply_to_collection_allow_frozen_dataclass
0.01s teardown tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml
0.01s setup    tests/unittests/core/test_imports.py::testcompare_version
0.01s call     tests/unittests/core/test_imports.py::test_module_exists
0.01s call     tests/unittests/core/test_imports.py::test_get_dependency_min_version_spec
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.01s teardown tests/unittests/core/test_imports.py::test_rand_class_passed

(11 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml - ModuleNotFoundError: No module named 'tomlkit'
============ 1 failed, 49 passed, 4 deselected, 5 warnings in 1.02s ============</pre>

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
<pre>    _replace_min_pyproject_toml(fname)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

fname = '/nix/build/nix-build-python3.12-lightning-utilities-0.15.0.drv-7614-2984391490/pytest-of-_nixbld1/pytest-0/test_oldest_packages_pyproject0/pyproject.toml'

    def _replace_min_pyproject_toml(fname: str) -> None:
        """Replace all `>=` with `==` in the standard pyproject.toml file in [project.dependencies]."""
>       import tomlkit
E       ModuleNotFoundError: No module named 'tomlkit'

src/lightning_utilities/cli/dependencies.py:57: ModuleNotFoundError
============================= slowest 25 durations =============================
0.15s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.08s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.01s call     tests/unittests/core/test_imports.py::test_requirement_cache

(22 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml - ModuleNotFoundError: No module named 'tomlkit'
============ 1 failed, 49 passed, 4 deselected, 5 warnings in 0.76s ============</pre>

python313Packages.lightning-utilities
<pre>    _replace_min_pyproject_toml(fname)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

fname = '/nix/build/nix-build-python3.13-lightning-utilities-0.15.0.drv-7614-2984391491/pytest-of-_nixbld2/pytest-0/test_oldest_packages_pyproject0/pyproject.toml'

    def _replace_min_pyproject_toml(fname: str) -> None:
        """Replace all `>=` with `==` in the standard pyproject.toml file in [project.dependencies]."""
>       import tomlkit
E       ModuleNotFoundError: No module named 'tomlkit'

src/lightning_utilities/cli/dependencies.py:57: ModuleNotFoundError
============================= slowest 25 durations =============================
0.16s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.10s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.01s call     tests/unittests/core/test_imports.py::test_requirement_cache

(22 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml - ModuleNotFoundError: No module named 'tomlkit'
============ 1 failed, 49 passed, 4 deselected, 5 warnings in 0.83s ============</pre>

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
<pre>src/lightning_utilities/cli/dependencies.py:87: in replace_oldest_version
    _replace_min_pyproject_toml(fname)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

fname = '/nix/build/nix-build-python3.12-lightning-utilities-0.15.0.drv-7376-926128441/pytest-of-_nixbld1/pytest-0/test_oldest_packages_pyproject0/pyproject.toml'

    def _replace_min_pyproject_toml(fname: str) -> None:
        """Replace all `>=` with `==` in the standard pyproject.toml file in [project.dependencies]."""
>       import tomlkit
E       ModuleNotFoundError: No module named 'tomlkit'

src/lightning_utilities/cli/dependencies.py:57: ModuleNotFoundError
============================= slowest 25 durations =============================
0.04s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call
0.01s setup    tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call

(23 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml - ModuleNotFoundError: No module named 'tomlkit'
============ 1 failed, 49 passed, 4 deselected, 5 warnings in 0.33s ============</pre>

python313Packages.lightning-utilities
<pre>_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
src/lightning_utilities/cli/dependencies.py:87: in replace_oldest_version
    _replace_min_pyproject_toml(fname)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

fname = '/nix/build/nix-build-python3.13-lightning-utilities-0.15.0.drv-7376-926128442/pytest-of-_nixbld2/pytest-0/test_oldest_packages_pyproject0/pyproject.toml'

    def _replace_min_pyproject_toml(fname: str) -> None:
        """Replace all `>=` with `==` in the standard pyproject.toml file in [project.dependencies]."""
>       import tomlkit
E       ModuleNotFoundError: No module named 'tomlkit'

src/lightning_utilities/cli/dependencies.py:57: ModuleNotFoundError
============================= slowest 25 durations =============================
0.03s call     tests/scripts/test_adjust_torch_versions.py::test_adjust_torch_versions_call

(24 durations < 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/unittests/cli/test_dependencies.py::test_oldest_packages_pyproject_toml - ModuleNotFoundError: No module named 'tomlkit'
============ 1 failed, 49 passed, 4 deselected, 5 warnings in 0.31s ============</pre>
