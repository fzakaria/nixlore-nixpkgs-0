From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chipwhisperer: 5.7.0 -> 6.0.0
Date: Sat, 07 Mar 2026 21:15:14 +0000
Message-ID: <490216.c4017387762@nixpkgs.nixlore.dev>
In-Reply-To: <490216@nixpkgs.nixlore.dev>
References: <490216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490216#issuecomment-4017387762
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tetsts fail for Python 3.14 right now.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490216`
Commit: [`31c022ea102293207b75907878460d06a4e4857d`](https://github.com/NixOS/nixpkgs/commit/31c022ea102293207b75907878460d06a4e4857d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31c022ea102293207b75907878460d06a4e4857d..pull/490216/head))
Merge: [`c86cb712094acd18594f007cad72231d4131d463`](https://github.com/NixOS/nixpkgs/commit/c86cb712094acd18594f007cad72231d4131d463)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/22807203508

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.chipwhisperer
- python314Packages.chipwhisperer.dist

  :white_check_mark: 2 packages built:

- python313Packages.chipwhisperer
- python313Packages.chipwhisperer.dist

---

Error logs: `x86_64-linux`

python314Packages.chipwhisperer
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_api.py::TestTraces::test_get_trace - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_number_of_segments - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_textin_individually - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_traces_len - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_create_and_save_project - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_individual_iterables - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_numpy_conversion - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_project_openable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_short_segments - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_traces_are_retrievable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_import_export_data_integrity - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_project_exportable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_project_importable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSNR::test_calculate_snr_with_project - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSNR::test_calculate_snr_with_traces - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestPreprocessing::test_resync - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSegment::test_trace_beyond_segment - ValueError: cannot resize an array that references or is referenced
============ 17 failed, 9 passed, 2 deselected, 1 warning in 2.17s =============</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.chipwhisperer
- python314Packages.chipwhisperer.dist

  :white_check_mark: 2 packages built:

- python313Packages.chipwhisperer
- python313Packages.chipwhisperer.dist

---

Error logs: `aarch64-linux`

python314Packages.chipwhisperer
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_api.py::TestTraces::test_get_trace - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_number_of_segments - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_textin_individually - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_traces_len - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_create_and_save_project - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_individual_iterables - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_numpy_conversion - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_project_openable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_short_segments - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_traces_are_retrievable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_import_export_data_integrity - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_project_exportable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_project_importable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSNR::test_calculate_snr_with_project - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSNR::test_calculate_snr_with_traces - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestPreprocessing::test_resync - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSegment::test_trace_beyond_segment - ValueError: cannot resize an array that references or is referenced
============ 17 failed, 9 passed, 2 deselected, 1 warning in 1.11s =============</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.chipwhisperer
- python314Packages.chipwhisperer.dist

  :white_check_mark: 2 packages built:

- python313Packages.chipwhisperer
- python313Packages.chipwhisperer.dist

---

Error logs: `x86_64-darwin`

python314Packages.chipwhisperer
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_api.py::TestTraces::test_get_trace - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_number_of_segments - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_textin_individually - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_traces_len - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_create_and_save_project - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_individual_iterables - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_numpy_conversion - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_project_openable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_short_segments - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_traces_are_retrievable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_import_export_data_integrity - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_project_exportable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_project_importable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSNR::test_calculate_snr_with_project - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSNR::test_calculate_snr_with_traces - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestPreprocessing::test_resync - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSegment::test_trace_beyond_segment - ValueError: cannot resize an array that references or is referenced
============ 17 failed, 9 passed, 2 deselected, 1 warning in 4.35s =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.chipwhisperer
- python314Packages.chipwhisperer.dist

  :white_check_mark: 2 packages built:

- python313Packages.chipwhisperer
- python313Packages.chipwhisperer.dist

---

Error logs: `aarch64-darwin`

python314Packages.chipwhisperer
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_api.py::TestTraces::test_get_trace - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_number_of_segments - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_textin_individually - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestTraces::test_traces_len - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_create_and_save_project - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_individual_iterables - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_numpy_conversion - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_project_openable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_short_segments - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProject::test_traces_are_retrievable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_import_export_data_integrity - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_project_exportable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestProjectExportImport::test_project_importable - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSNR::test_calculate_snr_with_project - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSNR::test_calculate_snr_with_traces - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestPreprocessing::test_resync - ValueError: cannot resize an array that references or is referenced
FAILED tests/test_api.py::TestSegment::test_trace_beyond_segment - ValueError: cannot resize an array that references or is referenced
============ 17 failed, 9 passed, 2 deselected, 1 warning in 1.87s =============</pre>
