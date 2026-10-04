From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.12.17 -> 0.12.22
Date: Sun, 04 Oct 2026 09:08:52 +0000
Message-ID: <569593.r5405182331@nixpkgs.nixlore.dev>
In-Reply-To: <569593@nixpkgs.nixlore.dev>
References: <569593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569593#pullrequestreview-5405182331
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569593`
Commit: `23627ff1b89f18b4e1f406766bed4b5888c25127`

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- python313Packages.kestra
- python314Packages.kestra
- mistral-vibe

  ✅ 39 packages built:

- python313Packages.uv
- python313Packages.nox
- gcovr
- python313Packages.py-build-cmake
- python314Packages.amazon-ion
- python313Packages.amazon-ion
- python314Packages.nox
- python314Packages.uv
- python314Packages.py-build-cmake
- uv
- hatch
- python314Packages.hatch
- vimPlugins.uv-nvim
- python314Packages.crewai-cli
- fromager
- python313Packages.hatch
- windmill
- python313Packages.crewai-cli
- python314Packages.comfyui-manager
- python314Packages.ipycanvas
- python313Packages.ipycanvas
- python313Packages.comfyui-manager
- python314Packages.perplexityai
- python314Packages.langchain-perplexity
- anki
- servo
- mnemosyne
- python313Packages.perplexityai
- python314Packages.bqplot
- python313Packages.langchain-perplexity
- python314Packages.bqscales
- ki
- python314Packages.ipydatagrid
- python313Packages.bqscales
- python313Packages.bqplot
- python313Packages.ipydatagrid
- python314Packages.crewai
- crewai
- python313Packages.crewai

---

python313Packages.kestra
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: kestra
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;kestra&#x27; derivation has version &#x27;1.3.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

mistral-vibe
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
10.22s call     tests/core/test_history_properties.py::test_manual_edits_during_review_stay_projectable
8.52s call     tests/onboarding/test_ui_onboarding.py::test_ui_switches_to_manual_path_while_browser_sign_in_is_running
7.53s call     tests/onboarding/test_ui_onboarding.py::test_ui_allows_manual_path_when_browser_sign_in_is_supported
7.19s call     tests/onboarding/test_ui_onboarding.py::test_ui_can_pick_a_theme_and_saves_selection
6.86s call     tests/onboarding/test_ui_onboarding.py::test_ui_browser_sign_in_falls_back_to_mistral_env_var_when_missing
6.79s call     tests/onboarding/test_ui_onboarding.py::test_ui_keeps_manual_flow_when_browser_sign_in_is_unsupported
6.77s call     tests/autocompletion/test_ui_chat_autocompletion.py::test_does_not_trigger_completion_when_navigating_history
6.69s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_submit_derives_api_base_from_domain
6.36s call     tests/onboarding/test_ui_onboarding.py::test_ui_custom_domain_input_resets_when_reentered
5.66s call     tests/cli/textual_ui/test_queue_selection_ui.py::test_edit_mode_hint_persists_until_exit
=========================== short test summary info ============================
FAILED tests/core/config/test_fingerprint.py::TestCreateFileFingerprint::test_changes_when_file_changes - AssertionError: assert &#x27;33:5068:1791100607634401148:7&#x27; != &#x27;33:5068:1791100607634401148:7&#x27;
 +  where &#x27;33:5068:1791100607634401148:7&#x27; = create_file_fingerprint(&lt;_io.BufferedReader name=&#x27;/build/pytest-of-nixbld/pytest-0/popen-gw26/test_cwd64/config.toml&#x27;&gt;)
FAILED tests/test_install_script.py::test_install_reports_missing_path_for_uv_tool_bin - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_fails_when_vibe_not_in_uv_tool_dir - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_install_succeeds_when_uv_bin_dir_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
FAILED tests/test_install_script.py::test_update_succeeds_when_vibe_is_already_on_path - FileNotFoundError: [Errno 2] No such file or directory: &#x27;bash&#x27;
==== 5 failed, 10479 passed, 239 skipped, 354 warnings in 65.47s (0:01:05) =====</pre>

---

[![](https://hydra-banner.harinn.dev/build/347243369)](https://hydra.nixos.org/build/347243369)

(mistral-vibe also already failed on master, reproduced locally)

Reviewed-by: MiniHarinn <MiniHarinn@users.noreply.github.com>
