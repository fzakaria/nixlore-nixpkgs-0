From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyclopts: 4.21.0 -> 4.22.0
Date: Thu, 23 Jul 2026 20:38:44 +0000
Message-ID: <543732.c5063186897@nixpkgs.nixlore.dev>
In-Reply-To: <543732@nixpkgs.nixlore.dev>
References: <543732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543732#issuecomment-5063186897
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543732`
Commit: `6db7bf1d6e10126b85dd941b9f8a3700d82eede9`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- ha-mcp
- mcp-nixos
- music-assistant
- oterm
- pdf-mcp
- python313Packages.emmiai-noether
- python313Packages.prefect
- python314Packages.emmiai-noether
- python314Packages.fastmcp
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  :white_check_mark: 21 packages built:

- ark-pixel-font
- bambuddy
- connect-box
- ghcherry
- past-time
- prefect
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.pykrige
- python313Packages.pylitterbot
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.prefect
- python314Packages.pykrige
- python314Packages.pyvista

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- music-assistant
- python313Packages.emmiai-noether
- python314Packages.emmiai-noether

  :white_check_mark: 29 packages built:

- ark-pixel-font
- bambuddy
- connect-box
- ghcherry
- ha-mcp
- mcp-nixos
- oterm
- past-time
- pdf-mcp
- prefect
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.prefect
- python313Packages.pykrige
- python313Packages.pylitterbot
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.fast-simplification
- python314Packages.fastmcp
- python314Packages.gstools
- python314Packages.prefect
- python314Packages.pykrige
- python314Packages.pylitterbot
- python314Packages.pyvista
- tests.home-assistant-components.litterrobot

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.emmiai-noether
- python313Packages.pylitterbot
- python314Packages.emmiai-noether
- python314Packages.pylitterbot

  :white_check_mark: 26 packages built:

- ark-pixel-font
- bambuddy
- connect-box
- ghcherry
- ha-mcp
- mcp-nixos
- oterm
- past-time
- pdf-mcp
- prefect
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.prefect
- python313Packages.pykrige
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.fast-simplification
- python314Packages.fastmcp
- python314Packages.gstools
- python314Packages.prefect
- python314Packages.pykrige
- python314Packages.pyvista

---

python313Packages.emmiai-noether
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
Check whether the following modules can be imported: noether
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;emmiai-noether&#x27; derivation has version &#x27;2026.4.0&#x27; but .dist-info/METADATA specifies version &#x27;2.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.fastmcp
<pre>
tests/server/auth/providers/test_http_client.py: 5 warnings
tests/server/auth/test_oidc_proxy.py: 10 warnings
tests/server/auth/test_oidc_proxy_token.py: 12 warnings
tests/server/auth/providers/test_azure_scopes.py: 7 warnings
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x7fffee32b950&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

tests/server/auth/providers/test_auth0.py::TestAuth0Provider::test_init_with_explicit_params
tests/server/auth/providers/test_auth0.py::TestAuth0Provider::test_init_defaults
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_init_with_explicit_params
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_init_defaults
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_oidc_discovery_integration
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_token_verifier_checks_client_id_not_aud
tests/server/auth/providers/test_aws.py::TestAWSCognitoProvider::test_token_verifier_supports_audience_override
  &lt;@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x7fffee2fb950&gt;:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/server/auth/providers/test_supabase.py::TestSupabaseProviderIntegration::test_unauthorized_access - RuntimeError: Server failed to start after 30 attempts
= 5465 passed, 8 skipped, 14 xfailed, 78 warnings, 1 error in 131.21s (0:02:11) =</pre>

---

music-assistant
<pre>  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    beat_this_model.model = torch.ao.quantization.quantize_dynamic(  # type: ignore[no-untyped-call]

tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid
  /nix/store/f5pqy2if98a8j7ln15ghkr9mijvpcy72-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/ao/quantization/quantize.py:570: DeprecationWarning: torch.ao.quantization is deprecated and will be removed in 2.10.
  For migrations of users:
  1. Eager mode quantization (torch.ao.quantization.quantize, torch.ao.quantization.quantize_dynamic), please migrate to use torchao eager mode quantize_ API instead
  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    convert(model, mapping, inplace=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
47 snapshots passed.
=========================== short test summary info ============================
FAILED tests/core/test_diagnostics.py::test_emit_does_no_disk_io - AssertionError: linecache hit on emit
ERROR tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid - RuntimeError: failed to initialize QNNPACK
= 1 failed, 3112 passed, 7 skipped, 6 deselected, 3 warnings, 1 error in 261.86s (0:04:21) =</pre>

python313Packages.emmiai-noether
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: noether
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
The &#x27;emmiai-noether&#x27; derivation has version &#x27;2026.4.0&#x27; but .dist-info/METADATA specifies version &#x27;2.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

---

Error logs: `aarch64-darwin`

python313Packages.emmiai-noether
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: noether
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
The &#x27;emmiai-noether&#x27; derivation has version &#x27;2026.4.0&#x27; but .dist-info/METADATA specifies version &#x27;2.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.pylitterbot
<pre>ERROR tests/test_litterrobot5.py::test_litter_robot_5_set_camera_audio - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_get_activities - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_set_sleep_mode - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_reassign_pet_visit - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_set_night_light_settings - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_setup - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds0-Sphynx] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds1-British Shorthair] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds2-Mixed-breed] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds3-Mixed-breed] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds4-Unknown] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[None-Unknown] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_with_unexpected_values - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_weight_history - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_fetch_pet_by_id - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_refresh - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_refresh_no_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_session.py::test_token_refresh - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_session.py::test_not_authorized - PermissionError: [Errno 1] Operation not permitted
================== 577 passed, 2 warnings, 78 errors in 7.26s ==================</pre>

python314Packages.pylitterbot
<pre>ERROR tests/test_litterrobot5.py::test_litter_robot_5_set_camera_audio - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_get_activities - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_set_sleep_mode - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_reassign_pet_visit - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_set_night_light_settings - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_setup - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds0-Sphynx] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds1-British Shorthair] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds2-Mixed-breed] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds3-Mixed-breed] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds4-Unknown] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[None-Unknown] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_with_unexpected_values - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_weight_history - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_fetch_pet_by_id - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_refresh - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_refresh_no_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_session.py::test_token_refresh - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_session.py::test_not_authorized - PermissionError: [Errno 1] Operation not permitted
================== 577 passed, 2 warnings, 78 errors in 6.65s ==================</pre>
