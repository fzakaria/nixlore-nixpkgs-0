From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: 1.164.0 -> 1.170.0
Date: Sat, 06 Jun 2026 05:01:57 +0000
Message-ID: <528590.c4637460115@nixpkgs.nixlore.dev>
In-Reply-To: <528590@nixpkgs.nixlore.dev>
References: <528590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528590#issuecomment-4637460115
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528590`
Commit: [`d5736d2db67700d84031616f8cb0724bab6a3a5e`](https://github.com/NixOS/nixpkgs/commit/d5736d2db67700d84031616f8cb0724bab6a3a5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5736d2db67700d84031616f8cb0724bab6a3a5e..pull/528590/head))
Merge: [`c01b770f92d93bd333f2e194301665671bab9688`](https://github.com/NixOS/nixpkgs/commit/c01b770f92d93bd333f2e194301665671bab9688)

Logs: https://github.com/caverav/nixpkgs-review-gha/actions/runs/27053097636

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
= 75 failed, 1259 passed, 54 deselected, 1 xfailed, 1 xpassed, 5 warnings in 57.63s =</pre>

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
= 75 failed, 1259 passed, 54 deselected, 1 xfailed, 1 xpassed, 5 warnings in 57.81s =</pre>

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
