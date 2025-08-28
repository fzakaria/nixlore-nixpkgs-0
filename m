From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.optuna: 4.4.0 -> 4.5.0
Date: Thu, 28 Aug 2025 11:35:31 +0000
Message-ID: <437881.c3233139553@nixpkgs.nixlore.dev>
In-Reply-To: <437881@nixpkgs.nixlore.dev>
References: <437881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437881#issuecomment-3233139553
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437881`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17293677073

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)

  :white_check_mark: 60 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- exo
- exo.dist
- pianotrans
- pianotrans.dist
- pitivi
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- supergee
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python312Packages.beetcamp
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built beetcamp-0.22.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for beetcamp-0.22.0-py3-none-any.whl
  - beets not installed</pre>

python312Packages.whisperx
<pre>adding 'whisperx/vads/vad.py'
adding 'whisperx-3.4.2.dist-info/licenses/LICENSE'
adding 'whisperx-3.4.2.dist-info/METADATA'
adding 'whisperx-3.4.2.dist-info/WHEEL'
adding 'whisperx-3.4.2.dist-info/entry_points.txt'
adding 'whisperx-3.4.2.dist-info/top_level.txt'
adding 'whisperx-3.4.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built whisperx-3.4.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/whisperx-3.4.2...OK
Repacking wheel as ./whisperx-3.4.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for whisperx-3.4.2-py3-none-any.whl
  - ctranslate2<4.5.0 not satisfied by version 4.6.0</pre>

python313Packages.beetcamp
<pre>tests/test_real_queries.py F.                                            [ 78%]
tests/test_search.py ..........                                          [ 81%]
tests/test_track.py .................................................... [ 95%]
..................                                                       [100%]

=================================== FAILURES ===================================
________________________________ test_get_html _________________________________
tests/test_real_queries.py:18: in test_get_html
    assert html
E   AssertionError: assert ''
=============================== warnings summary ===============================
../../nix/store/cjjgrdb4nfqgxhi6ppi94l08cv812afy-python3.13-confuse-1.7.0/lib/python3.13/site-packages/confuse/util.py:126
  /nix/store/cjjgrdb4nfqgxhi6ppi94l08cv812afy-python3.13-confuse-1.7.0/lib/python3.13/site-packages/confuse/util.py:126: DeprecationWarning: 'pkgutil.get_loader' is deprecated and slated for removal in Python 3.14; use importlib.util.find_spec() instead
    loader = pkgutil.get_loader(name)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
---------- generated xml file: /build/source/.reports/test-report.xml ----------
=========================== short test summary info ============================
FAILED tests/test_real_queries.py::test_get_html - AssertionError: assert ''
============ 1 failed, 372 passed, 1 deselected, 1 warning in 3.84s ============</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)

  :white_check_mark: 54 packages built:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- pianotrans
- pianotrans.dist
- pitivi
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- supergee
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-linux`

python312Packages.beetcamp
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built beetcamp-0.22.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for beetcamp-0.22.0-py3-none-any.whl
  - beets not installed</pre>

python312Packages.whisperx
<pre>adding 'whisperx/vads/vad.py'
adding 'whisperx-3.4.2.dist-info/licenses/LICENSE'
adding 'whisperx-3.4.2.dist-info/METADATA'
adding 'whisperx-3.4.2.dist-info/WHEEL'
adding 'whisperx-3.4.2.dist-info/entry_points.txt'
adding 'whisperx-3.4.2.dist-info/top_level.txt'
adding 'whisperx-3.4.2.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built whisperx-3.4.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/whisperx-3.4.2...OK
Repacking wheel as ./whisperx-3.4.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for whisperx-3.4.2-py3-none-any.whl
  - ctranslate2<4.5.0 not satisfied by version 4.6.0</pre>

python313Packages.beetcamp
<pre>tests/test_real_queries.py F.                                            [ 78%]
tests/test_search.py ..........                                          [ 81%]
tests/test_track.py .................................................... [ 95%]
..................                                                       [100%]

=================================== FAILURES ===================================
________________________________ test_get_html _________________________________
tests/test_real_queries.py:18: in test_get_html
    assert html
E   AssertionError: assert ''
=============================== warnings summary ===============================
../../nix/store/x1hzqw8xxi8r9gr9mwnhwjyhdxybc5rr-python3.13-confuse-1.7.0/lib/python3.13/site-packages/confuse/util.py:126
  /nix/store/x1hzqw8xxi8r9gr9mwnhwjyhdxybc5rr-python3.13-confuse-1.7.0/lib/python3.13/site-packages/confuse/util.py:126: DeprecationWarning: 'pkgutil.get_loader' is deprecated and slated for removal in Python 3.14; use importlib.util.find_spec() instead
    loader = pkgutil.get_loader(name)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
---------- generated xml file: /build/source/.reports/test-report.xml ----------
=========================== short test summary info ============================
FAILED tests/test_real_queries.py::test_get_html - AssertionError: assert ''
============ 1 failed, 372 passed, 1 deselected, 1 warning in 1.57s ============</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 60 packages failed to build:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- pianotrans
- pianotrans.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-darwin`

python312Packages.optuna
<pre>FAILED tests/trial_tests/test_trial.py::test_suggest_int[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config0-grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config0-grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config1-grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config1-grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config2-grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config2-grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log[grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log_invalid_range[grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log_invalid_range[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_distributions[grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_distributions[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_relative_parameters[grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_relative_parameters[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_datetime_start[grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_datetime_start[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_lazy_trial_system_attrs[grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_lazy_trial_system_attrs[grpc_journal_file] - AssertionError: must not reach here
= 376 failed, 4207 passed, 128 skipped, 1 xpassed, 30 warnings in 1238.48s (0:20:38) =</pre>

python313Packages.optuna
<pre>FAILED tests/trial_tests/test_trial.py::test_suggest_int[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config0-grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config0-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config1-grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config1-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config2-grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config2-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log_invalid_range[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log_invalid_range[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_distributions[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_distributions[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_relative_parameters[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_relative_parameters[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_datetime_start[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_datetime_start[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_lazy_trial_system_attrs[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_lazy_trial_system_attrs[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
= 376 failed, 4207 passed, 128 skipped, 1 xpassed, 30 warnings in 1146.05s (0:19:06) =</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 60 packages failed to build:

- beets (beetsPackages.beets, beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man)
- pianotrans
- pianotrans.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-darwin`

python312Packages.optuna
<pre>FAILED tests/trial_tests/test_trial.py::test_suggest_int[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config0-grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config0-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config1-grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config1-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config2-grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config2-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log_invalid_range[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_suggest_int_log_invalid_range[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_distributions[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_distributions[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_relative_parameters[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_relative_parameters[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_datetime_start[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_datetime_start[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_lazy_trial_system_attrs[grpc_rdb] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
FAILED tests/trial_tests/test_trial.py::test_lazy_trial_system_attrs[grpc_journal_file] - PermissionError: [Errno 13] Permission denied: '/tmp/optuna_find_free_port.lock'
= 376 failed, 4207 passed, 128 skipped, 1 xpassed, 30 warnings in 366.45s (0:06:06) =</pre>

python313Packages.optuna
<pre>FAILED tests/trial_tests/test_trial.py::test_datetime_start[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_all_trials[grpc_rdb] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_all_trials[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_lazy_trial_system_attrs[grpc_rdb] - AssertionError: must not reach here
FAILED tests/trial_tests/test_trial.py::test_lazy_trial_system_attrs[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_all_trials_deepcopy_option[grpc_rdb] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_all_trials_deepcopy_option[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_all_trials_state_option[grpc_rdb] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_all_trials_state_option[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_all_trials_not_modified[grpc_rdb] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_all_trials_not_modified[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_n_trials[grpc_rdb] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_n_trials[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_n_trials_state_option[grpc_rdb] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_n_trials_state_option[grpc_journal_file] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_best_trial[values0-2-grpc_rdb] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_best_trial[values0-2-grpc_journal_file] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_best_trial[values0-1-grpc_rdb] - AssertionError: must not reach here
FAILED tests/storages_tests/test_storages.py::test_get_best_trial[values0-1-grpc_journal_file] - AssertionError: must not reach here
= 376 failed, 4207 passed, 128 skipped, 1 xpassed, 30 warnings in 393.87s (0:06:33) =</pre>
