From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.8.1 -> 4.9.2
Date: Sun, 06 Sep 2026 16:56:14 +0000
Message-ID: <559616.c5560734272@nixpkgs.nixlore.dev>
In-Reply-To: <559616@nixpkgs.nixlore.dev>
References: <559616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559616#issuecomment-5560734272
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559616 --additional-package fish.tests`
Commit: `1c955345c9a4fdbd047347ab5df3a92bbae3ac92`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 67 packages built:

- ark-pixel-font
- bambuddy
- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- caelestia-shell
- connect-box
- direnv
- fish
- fish-lsp
- fish.tests.fishConfig
- fish.tests.nixos
- fishMinimal
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- ghcherry
- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- kitty
- mcp-nixos
- mise
- oh-my-fish
- oterm
- past-time
- pdf-mcp
- prefect
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.ha-mcp
- python313Packages.prefect
- python313Packages.pykrige
- python313Packages.pylitterbot
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.fastmcp
- python314Packages.gstools
- python314Packages.ha-mcp
- python314Packages.prefect
- python314Packages.pykrige
- python314Packages.pylitterbot
- python314Packages.pyvista
- swaynotificationcenter
- tests.home-assistant-components.litterrobot
- tests.writers.bin.fish
- tests.writers.simple.fish
- vscode-extensions.mkhl.direnv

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
= 3271 passed, 7 skipped, 6 deselected, 3 warnings, 1 error in 150.95s (0:02:30) =</pre>
