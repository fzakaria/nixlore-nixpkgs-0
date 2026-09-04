From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydocket: 0.24.1 -> 0.25.0
Date: Fri, 04 Sep 2026 11:25:23 +0000
Message-ID: <559756.c5539755109@nixpkgs.nixlore.dev>
In-Reply-To: <559756@nixpkgs.nixlore.dev>
References: <559756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559756#issuecomment-5539755109
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559756`
Commit: `d646c2398d366c0c57eda0dbf3635ae199c897a8`

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- mcp-nixos
- music-assistant
- oterm
- pdf-mcp
- prefect
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.prefect
- python313Packages.pydocket
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.prefect
- python314Packages.pydocket
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 17 packages built:

- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- mcp-nixos
- oterm
- pdf-mcp
- prefect
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.prefect
- python313Packages.pydocket
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.prefect
- python314Packages.pydocket
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

---
### `aarch64-darwin`

  :white_check_mark: 15 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- prefect
- python313Packages.fastmcp
- python313Packages.ha-mcp
- python313Packages.prefect
- python313Packages.pydocket
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.prefect
- python314Packages.pydocket
- python314Packages.pylitterbot

---

music-assistant
<pre>
tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid
  /nix/store/wrba9iw633j41rwwa6cd10dvjxv5cqhx-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/ao/quantization/quantize.py:570: DeprecationWarning: torch.ao.quantization is deprecated and will be removed in 2.10.
  For migrations of users:
  1. Eager mode quantization (torch.ao.quantization.quantize, torch.ao.quantization.quantize_dynamic), please migrate to use torchao eager mode quantize_ API instead
  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    convert(model, mapping, inplace=True)

tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid
  /nix/store/wrba9iw633j41rwwa6cd10dvjxv5cqhx-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/ao/nn/quantized/modules/utils.py:72: UserWarning: torch.quantize_per_tensor, torch.quantize_per_channel and other quantized tensor creation functions that produce tensors with dtype torch.quint8, torch.qint8, and torch.qint32 are deprecated and will be removed in a future PyTorch release. Please see https://github.com/pytorch/pytorch/issues/184982 for more information. (Triggered internally at /build/pytorch/aten/src/ATen/quantized/Quantizer.cpp:111.)
    qweight = torch.quantize_per_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
47 snapshots passed.
=========================== short test summary info ============================
ERROR tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid - RuntimeError: failed to initialize QNNPACK
= 3271 passed, 7 skipped, 6 deselected, 4 warnings, 1 error in 233.73s (0:03:53) =</pre>
