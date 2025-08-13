From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch-lightning: 2.5.2 -> 2.5.3
Date: Wed, 13 Aug 2025 22:18:27 +0000
Message-ID: <433497.c3186010621@nixpkgs.nixlore.dev>
In-Reply-To: <433497@nixpkgs.nixlore.dev>
References: <433497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433497#issuecomment-3186010621
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433497`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16949859344

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist

  :white_check_mark: 26 packages built:

- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.gluonts
- python312Packages.gluonts.dist
- python312Packages.lightning
- python312Packages.lightning.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.lightning
- python313Packages.lightning.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python312Packages.finetuning-scheduler
<pre>INFO:pytorch_lightning.utilities.rank_zero:💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO:pytorch_lightning.utilities.rank_zero:GPU available: False, used: False
INFO:pytorch_lightning.utilities.rank_zero:TPU available: False, using: 0 TPU cores
INFO:pytorch_lightning.utilities.rank_zero:HPU available: False, using: 0 HPUs
INFO:pytorch_lightning.utilities.rank_zero:No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO:pytorch_lightning.utilities.rank_zero:fine-tuning schedule dumped to /build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO:pytorch_lightning.utilities.rank_zero:Generated default fine-tuning schedule '/build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
------------------------------ Captured log call -------------------------------
INFO     pytorch_lightning.utilities.rank_zero:callback_connector.py:108 💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO     pytorch_lightning.utilities.rank_zero:setup.py:156 GPU available: False, used: False
INFO     pytorch_lightning.utilities.rank_zero:setup.py:159 TPU available: False, using: 0 TPU cores
INFO     pytorch_lightning.utilities.rank_zero:setup.py:169 HPU available: False, using: 0 HPUs
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1332 No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1421 fine-tuning schedule dumped to /build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1396 Generated default fine-tuning schedule '/build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
=========================== short test summary info ============================
FAILED tests/test_finetuning_scheduler_callback.py::test_fts_misconfiguration[no_multi_targ] - IndexError: list index out of range
===== 1 failed, 128 passed, 56 skipped, 510 warnings in 249.06s (0:04:09) ======

Epoch 7: 100%|██████████| 64/64 [00:18<00:00,  3.50it/s, v_num=0] </pre>

python313Packages.finetuning-scheduler
<pre>/nix/store/39qfvci8jdb0af7wdh5rxs5amnnnml4z-python3.13-finetuning-scheduler-2.5.1/lib/python3.13/site-packages/finetuning_scheduler/fts_supporters.py:154: IndexError
----------------------------- Captured stderr call -----------------------------
INFO:pytorch_lightning.utilities.rank_zero:💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO:pytorch_lightning.utilities.rank_zero:GPU available: False, used: False
INFO:pytorch_lightning.utilities.rank_zero:TPU available: False, using: 0 TPU cores
INFO:pytorch_lightning.utilities.rank_zero:HPU available: False, using: 0 HPUs
INFO:pytorch_lightning.utilities.rank_zero:No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO:pytorch_lightning.utilities.rank_zero:fine-tuning schedule dumped to /build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO:pytorch_lightning.utilities.rank_zero:Generated default fine-tuning schedule '/build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
------------------------------ Captured log call -------------------------------
INFO     pytorch_lightning.utilities.rank_zero:callback_connector.py:108 💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO     pytorch_lightning.utilities.rank_zero:setup.py:156 GPU available: False, used: False
INFO     pytorch_lightning.utilities.rank_zero:setup.py:159 TPU available: False, using: 0 TPU cores
INFO     pytorch_lightning.utilities.rank_zero:setup.py:169 HPU available: False, using: 0 HPUs
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1332 No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1421 fine-tuning schedule dumped to /build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1396 Generated default fine-tuning schedule '/build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
=========================== short test summary info ============================
FAILED tests/test_finetuning_scheduler_callback.py::test_fts_misconfiguration[no_multi_targ] - IndexError: list index out of range
= 1 failed, 126 passed, 56 skipped, 2 deselected, 499 warnings in 293.17s (0:04:53) =</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist

  :white_check_mark: 26 packages built:

- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.gluonts
- python312Packages.gluonts.dist
- python312Packages.lightning
- python312Packages.lightning.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.lightning
- python313Packages.lightning.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-linux`

python312Packages.finetuning-scheduler
<pre>INFO:pytorch_lightning.utilities.rank_zero:💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO:pytorch_lightning.utilities.rank_zero:GPU available: False, used: False
INFO:pytorch_lightning.utilities.rank_zero:TPU available: False, using: 0 TPU cores
INFO:pytorch_lightning.utilities.rank_zero:HPU available: False, using: 0 HPUs
INFO:pytorch_lightning.utilities.rank_zero:No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO:pytorch_lightning.utilities.rank_zero:fine-tuning schedule dumped to /build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO:pytorch_lightning.utilities.rank_zero:Generated default fine-tuning schedule '/build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
------------------------------ Captured log call -------------------------------
INFO     pytorch_lightning.utilities.rank_zero:callback_connector.py:108 💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO     pytorch_lightning.utilities.rank_zero:setup.py:156 GPU available: False, used: False
INFO     pytorch_lightning.utilities.rank_zero:setup.py:159 TPU available: False, using: 0 TPU cores
INFO     pytorch_lightning.utilities.rank_zero:setup.py:169 HPU available: False, using: 0 HPUs
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1332 No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1421 fine-tuning schedule dumped to /build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1396 Generated default fine-tuning schedule '/build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
=========================== short test summary info ============================
FAILED tests/test_finetuning_scheduler_callback.py::test_fts_misconfiguration[no_multi_targ] - IndexError: list index out of range
= 1 failed, 126 passed, 56 skipped, 2 deselected, 496 warnings in 196.18s (0:03:16) =

Epoch 7: 100%|██████████| 64/64 [00:10<00:00,  6.07it/s, v_num=0] </pre>

python313Packages.finetuning-scheduler
<pre>/nix/store/wskp3dsb99af3c6x4hi9awqmv4h4wlc0-python3.13-finetuning-scheduler-2.5.1/lib/python3.13/site-packages/finetuning_scheduler/fts_supporters.py:154: IndexError
----------------------------- Captured stderr call -----------------------------
INFO:pytorch_lightning.utilities.rank_zero:💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO:pytorch_lightning.utilities.rank_zero:GPU available: False, used: False
INFO:pytorch_lightning.utilities.rank_zero:TPU available: False, using: 0 TPU cores
INFO:pytorch_lightning.utilities.rank_zero:HPU available: False, using: 0 HPUs
INFO:pytorch_lightning.utilities.rank_zero:No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO:pytorch_lightning.utilities.rank_zero:fine-tuning schedule dumped to /build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO:pytorch_lightning.utilities.rank_zero:Generated default fine-tuning schedule '/build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
------------------------------ Captured log call -------------------------------
INFO     pytorch_lightning.utilities.rank_zero:callback_connector.py:108 💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO     pytorch_lightning.utilities.rank_zero:setup.py:156 GPU available: False, used: False
INFO     pytorch_lightning.utilities.rank_zero:setup.py:159 TPU available: False, using: 0 TPU cores
INFO     pytorch_lightning.utilities.rank_zero:setup.py:169 HPU available: False, using: 0 HPUs
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1332 No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1421 fine-tuning schedule dumped to /build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1396 Generated default fine-tuning schedule '/build/pytest-of-nixbld/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
=========================== short test summary info ============================
FAILED tests/test_finetuning_scheduler_callback.py::test_fts_misconfiguration[no_multi_targ] - IndexError: list index out of range
= 1 failed, 124 passed, 56 skipped, 4 deselected, 485 warnings in 212.44s (0:03:32) =</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist

  :white_check_mark: 26 packages built:

- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.gluonts
- python312Packages.gluonts.dist
- python312Packages.lightning
- python312Packages.lightning.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.lightning
- python313Packages.lightning.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-darwin`

python312Packages.finetuning-scheduler
<pre>/nix/store/nhdviyk7xpcg8qzpnwniwb5lkgxy19m7-python3.12-finetuning-scheduler-2.5.1/lib/python3.12/site-packages/finetuning_scheduler/fts_supporters.py:154: IndexError
----------------------------- Captured stderr call -----------------------------
INFO:pytorch_lightning.utilities.rank_zero:💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO:pytorch_lightning.utilities.rank_zero:GPU available: False, used: False
INFO:pytorch_lightning.utilities.rank_zero:TPU available: False, using: 0 TPU cores
INFO:pytorch_lightning.utilities.rank_zero:HPU available: False, using: 0 HPUs
INFO:pytorch_lightning.utilities.rank_zero:No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO:pytorch_lightning.utilities.rank_zero:fine-tuning schedule dumped to /nix/build/nix-build-python3.12-finetuning-scheduler-2.5.1.drv-5662-1325994810/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO:pytorch_lightning.utilities.rank_zero:Generated default fine-tuning schedule '/nix/build/nix-build-python3.12-finetuning-scheduler-2.5.1.drv-5662-1325994810/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
------------------------------ Captured log call -------------------------------
INFO     pytorch_lightning.utilities.rank_zero:callback_connector.py:108 💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO     pytorch_lightning.utilities.rank_zero:setup.py:156 GPU available: False, used: False
INFO     pytorch_lightning.utilities.rank_zero:setup.py:159 TPU available: False, using: 0 TPU cores
INFO     pytorch_lightning.utilities.rank_zero:setup.py:169 HPU available: False, using: 0 HPUs
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1332 No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1421 fine-tuning schedule dumped to /nix/build/nix-build-python3.12-finetuning-scheduler-2.5.1.drv-5662-1325994810/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1396 Generated default fine-tuning schedule '/nix/build/nix-build-python3.12-finetuning-scheduler-2.5.1.drv-5662-1325994810/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
=========================== short test summary info ============================
FAILED tests/test_finetuning_scheduler_callback.py::test_fts_misconfiguration[no_multi_targ] - IndexError: list index out of range
===== 1 failed, 126 passed, 58 skipped, 499 warnings in 285.56s (0:04:45) ======</pre>

python313Packages.finetuning-scheduler
<pre>/nix/store/lg5b15gs5xmp8kxmqmn1mam2g5ryaadh-python3.13-finetuning-scheduler-2.5.1/lib/python3.13/site-packages/finetuning_scheduler/fts_supporters.py:154: IndexError
----------------------------- Captured stderr call -----------------------------
INFO:pytorch_lightning.utilities.rank_zero:💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO:pytorch_lightning.utilities.rank_zero:GPU available: False, used: False
INFO:pytorch_lightning.utilities.rank_zero:TPU available: False, using: 0 TPU cores
INFO:pytorch_lightning.utilities.rank_zero:HPU available: False, using: 0 HPUs
INFO:pytorch_lightning.utilities.rank_zero:No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO:pytorch_lightning.utilities.rank_zero:fine-tuning schedule dumped to /nix/build/nix-build-python3.13-finetuning-scheduler-2.5.1.drv-5662-1325994817/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO:pytorch_lightning.utilities.rank_zero:Generated default fine-tuning schedule '/nix/build/nix-build-python3.13-finetuning-scheduler-2.5.1.drv-5662-1325994817/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
------------------------------ Captured log call -------------------------------
INFO     pytorch_lightning.utilities.rank_zero:callback_connector.py:108 💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO     pytorch_lightning.utilities.rank_zero:setup.py:156 GPU available: False, used: False
INFO     pytorch_lightning.utilities.rank_zero:setup.py:159 TPU available: False, using: 0 TPU cores
INFO     pytorch_lightning.utilities.rank_zero:setup.py:169 HPU available: False, using: 0 HPUs
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1332 No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1421 fine-tuning schedule dumped to /nix/build/nix-build-python3.13-finetuning-scheduler-2.5.1.drv-5662-1325994817/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1396 Generated default fine-tuning schedule '/nix/build/nix-build-python3.13-finetuning-scheduler-2.5.1.drv-5662-1325994817/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
=========================== short test summary info ============================
FAILED tests/test_finetuning_scheduler_callback.py::test_fts_misconfiguration[no_multi_targ] - IndexError: list index out of range
= 1 failed, 126 passed, 56 skipped, 2 deselected, 499 warnings in 240.49s (0:04:00) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.finetuning-scheduler
- python312Packages.finetuning-scheduler.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist

  :white_check_mark: 26 packages built:

- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.gluonts
- python312Packages.gluonts.dist
- python312Packages.lightning
- python312Packages.lightning.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-lightning
- python312Packages.pytorch-lightning.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.lightning
- python313Packages.lightning.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-darwin`

python312Packages.finetuning-scheduler
<pre>/nix/store/5xqrqjs19nmlagwjpr39bd698ls9bsm5-python3.12-finetuning-scheduler-2.5.1/lib/python3.12/site-packages/finetuning_scheduler/fts_supporters.py:154: IndexError
----------------------------- Captured stderr call -----------------------------
INFO:pytorch_lightning.utilities.rank_zero:💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO:pytorch_lightning.utilities.rank_zero:GPU available: False, used: False
INFO:pytorch_lightning.utilities.rank_zero:TPU available: False, using: 0 TPU cores
INFO:pytorch_lightning.utilities.rank_zero:HPU available: False, using: 0 HPUs
INFO:pytorch_lightning.utilities.rank_zero:No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO:pytorch_lightning.utilities.rank_zero:fine-tuning schedule dumped to /nix/build/nix-build-python3.12-finetuning-scheduler-2.5.1.drv-4916-3081909964/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO:pytorch_lightning.utilities.rank_zero:Generated default fine-tuning schedule '/nix/build/nix-build-python3.12-finetuning-scheduler-2.5.1.drv-4916-3081909964/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
------------------------------ Captured log call -------------------------------
INFO     pytorch_lightning.utilities.rank_zero:callback_connector.py:108 💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO     pytorch_lightning.utilities.rank_zero:setup.py:156 GPU available: False, used: False
INFO     pytorch_lightning.utilities.rank_zero:setup.py:159 TPU available: False, using: 0 TPU cores
INFO     pytorch_lightning.utilities.rank_zero:setup.py:169 HPU available: False, using: 0 HPUs
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1332 No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1421 fine-tuning schedule dumped to /nix/build/nix-build-python3.12-finetuning-scheduler-2.5.1.drv-4916-3081909964/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1396 Generated default fine-tuning schedule '/nix/build/nix-build-python3.12-finetuning-scheduler-2.5.1.drv-4916-3081909964/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
=========================== short test summary info ============================
FAILED tests/test_finetuning_scheduler_callback.py::test_fts_misconfiguration[no_multi_targ] - IndexError: list index out of range
===== 1 failed, 126 passed, 58 skipped, 499 warnings in 132.64s (0:02:12) ======</pre>

python313Packages.finetuning-scheduler
<pre>/nix/store/vwzm9j89ymw35jbsb7zwdpgma176g794-python3.13-finetuning-scheduler-2.5.1/lib/python3.13/site-packages/finetuning_scheduler/fts_supporters.py:154: IndexError
----------------------------- Captured stderr call -----------------------------
INFO:pytorch_lightning.utilities.rank_zero:💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO:pytorch_lightning.utilities.rank_zero:GPU available: False, used: False
INFO:pytorch_lightning.utilities.rank_zero:TPU available: False, using: 0 TPU cores
INFO:pytorch_lightning.utilities.rank_zero:HPU available: False, using: 0 HPUs
INFO:pytorch_lightning.utilities.rank_zero:No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO:pytorch_lightning.utilities.rank_zero:fine-tuning schedule dumped to /nix/build/nix-build-python3.13-finetuning-scheduler-2.5.1.drv-4916-3081909971/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO:pytorch_lightning.utilities.rank_zero:Generated default fine-tuning schedule '/nix/build/nix-build-python3.13-finetuning-scheduler-2.5.1.drv-4916-3081909971/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
------------------------------ Captured log call -------------------------------
INFO     pytorch_lightning.utilities.rank_zero:callback_connector.py:108 💡 Tip: For seamless cloud uploads and versioning, try installing [litmodels](https://pypi.org/project/litmodels/) to enable LitModelCheckpoint, which syncs automatically with the Lightning model registry.
INFO     pytorch_lightning.utilities.rank_zero:setup.py:156 GPU available: False, used: False
INFO     pytorch_lightning.utilities.rank_zero:setup.py:159 TPU available: False, using: 0 TPU cores
INFO     pytorch_lightning.utilities.rank_zero:setup.py:169 HPU available: False, using: 0 HPUs
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1332 No fine-tuning schedule provided, max_depth set to -1 so iteratively thawing entire model
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1421 fine-tuning schedule dumped to /nix/build/nix-build-python3.13-finetuning-scheduler-2.5.1.drv-4916-3081909971/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml.
INFO     pytorch_lightning.utilities.rank_zero:fts_supporters.py:1396 Generated default fine-tuning schedule '/nix/build/nix-build-python3.13-finetuning-scheduler-2.5.1.drv-4916-3081909971/pytest-of-_nixbld3/pytest-0/test_fts_misconfiguration_no_m0/lightning_logs/version_0/FinetuningSchedulerBoringModel_ft_schedule.yaml' for iterative fine-tuning
=========================== short test summary info ============================
FAILED tests/test_finetuning_scheduler_callback.py::test_fts_misconfiguration[no_multi_targ] - IndexError: list index out of range
= 1 failed, 126 passed, 56 skipped, 2 deselected, 499 warnings in 144.85s (0:02:24) =</pre>
