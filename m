From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp-slim: fix Python 3.14 partial hints
Date: Mon, 17 Aug 2026 20:30:19 +0000
Message-ID: <553692.c5319892351@nixpkgs.nixlore.dev>
In-Reply-To: <553692@nixpkgs.nixlore.dev>
References: <553692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553692#issuecomment-5319892351
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553692`
Commit: `c4022e8e2ba5a3bc215255303d2ac801ebefd8be`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- ha-mcp
- mcp-nixos
- music-assistant
- oterm
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.fastmcp-slim
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 11 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.fastmcp-slim
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.pylitterbot
- python314Packages.pylitterbot

  :white_check_mark: 8 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.fastmcp-slim
- python314Packages.fastmcp
- python314Packages.fastmcp-slim

---

music-assistant
<pre>  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    beat_this_model.model = torch.ao.quantization.quantize_dynamic(  # type: ignore[no-untyped-call]

tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid
  /nix/store/c15xhd1avq66j3r5pzq80s4b84j0cy0g-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/ao/quantization/quantize.py:570: DeprecationWarning: torch.ao.quantization is deprecated and will be removed in 2.10.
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
ERROR tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid - RuntimeError: failed to initialize QNNPACK
= 3216 passed, 7 skipped, 6 deselected, 3 warnings, 1 error in 238.01s (0:03:58) =</pre>

---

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
================== 588 passed, 2 warnings, 81 errors in 5.95s ==================</pre>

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
================= 588 passed, 2 warnings, 81 errors in 15.20s ==================</pre>
