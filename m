From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semgrep: 1.164.0 -> 1.170.0
Date: Sat, 06 Jun 2026 05:23:38 +0000
Message-ID: <528661.c4637514131@nixpkgs.nixlore.dev>
In-Reply-To: <528661@nixpkgs.nixlore.dev>
References: <528661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528661#issuecomment-4637514131
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528661`
Commit: [`7b61dea721cc805c2eb3b2df0f0db088bf4c9cb7`](https://github.com/NixOS/nixpkgs/commit/7b61dea721cc805c2eb3b2df0f0db088bf4c9cb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b61dea721cc805c2eb3b2df0f0db088bf4c9cb7..pull/528661/head))
Merge: [`c2ac17acf74e9a508726151b366498f0b588d744`](https://github.com/NixOS/nixpkgs/commit/c2ac17acf74e9a508726151b366498f0b588d744)

Logs: https://github.com/caverav/nixpkgs-review-gha/actions/runs/27053502303

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- semgrep (python313Packages.semgrep)
- whispers (python313Packages.whispers)
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- semgrep-core
- swaggerhole

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- semgrep (python313Packages.semgrep)
- whispers (python313Packages.whispers)
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- swaggerhole

  :white_check_mark: 1 package built:

- semgrep-core

---

semgrep
<pre>FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects0-new_filenames0-expected_changed_subprojects0] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects1-new_filenames1-expected_changed_subprojects1] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects2-new_filenames2-expected_changed_subprojects2] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects0-changed_filenames0-expected_changed_subprojects0] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects1-changed_filenames1-expected_changed_subprojects1] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects2-changed_filenames2-expected_changed_subprojects2] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects3-changed_filenames3-expected_changed_subprojects3] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_pypi_subproject_maps_files_to_subproject - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_multiple_subprojects_files_mapped_to_closest - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_npm_subproject_maps_js_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_files_outside_subproject_not_mapped - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_pypi_only_maps_python_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_npm_only_maps_js_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_mixed_ecosystems_map_correct_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_skips_subprojects_outside_scanning_roots - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_calls_rpc_for_subproject_with_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_combines_results_from_multiple_subprojects - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_handles_rpc_failure_gracefully - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_npm_subproject_uses_ts_language - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
= 75 failed, 1259 passed, 54 deselected, 1 xfailed, 1 xpassed, 5 warnings in 50.54s =</pre>

python314Packages.semgrep
<pre>FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects0-new_filenames0-expected_changed_subprojects0] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects1-new_filenames1-expected_changed_subprojects1] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__new_code_files[baseline_subprojects2-new_filenames2-expected_changed_subprojects2] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects0-changed_filenames0-expected_changed_subprojects0] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects1-changed_filenames1-expected_changed_subprojects1] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects2-changed_filenames2-expected_changed_subprojects2] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_filter_changed_subprojects.py::test_with_baseline__changed_source_files[baseline_subprojects3-changed_filenames3-expected_changed_subprojects3] - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_pypi_subproject_maps_files_to_subproject - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_multiple_subprojects_files_mapped_to_closest - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_npm_subproject_maps_js_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_files_outside_subproject_not_mapped - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_pypi_only_maps_python_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_npm_only_maps_js_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestBuildSubprojectFileMapping::test_mixed_ecosystems_map_correct_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_skips_subprojects_outside_scanning_roots - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_calls_rpc_for_subproject_with_files - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_combines_results_from_multiple_subprojects - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_handles_rpc_failure_gracefully - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
FAILED tests/default/unit/test_symbol_analysis.py::TestRunScaSymbolAnalysis::test_npm_subproject_uses_ts_language - semgrep.error.SemgrepError: Failed to obtain target files from semgrep-core
= 75 failed, 1259 passed, 54 deselected, 1 xfailed, 1 xpassed, 5 warnings in 51.87s =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- semgrep (python313Packages.semgrep)
- whispers (python313Packages.whispers)
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- semgrep-core
- swaggerhole

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- semgrep (python313Packages.semgrep)
- whispers (python313Packages.whispers)
- python314Packages.semgrep
- python314Packages.whispers
- route-detect
- semgrep-core
- swaggerhole
