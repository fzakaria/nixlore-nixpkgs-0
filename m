From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydocket: 0.23.1 -> 0.24.1
Date: Tue, 25 Aug 2026 12:20:40 +0000
Message-ID: <556339.c5410285925@nixpkgs.nixlore.dev>
In-Reply-To: <556339@nixpkgs.nixlore.dev>
References: <556339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556339#issuecomment-5410285925
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556339`
Commit: `6f5d6b9208a31e602f23122f7db0679167f8c213`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- ha-mcp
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

  :white_check_mark: 16 packages built:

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
= 3271 passed, 7 skipped, 6 deselected, 3 warnings, 1 error in 524.34s (0:08:44) =</pre>
