From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydocket: 0.23.1 -> 0.24.1
Date: Tue, 25 Aug 2026 09:50:56 +0000
Message-ID: <556339.c5408634326@nixpkgs.nixlore.dev>
In-Reply-To: <556339@nixpkgs.nixlore.dev>
References: <556339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556339#issuecomment-5408634326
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

  :x: 3 packages failed to build:

- python313Packages.pylitterbot
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

  :white_check_mark: 14 packages built:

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
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.prefect
- python314Packages.pydocket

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

python313Packages.pylitterbot
<pre>INTERNALERROR&gt;     timeout_sigalrm(item, settings)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/jkzxa0nbprjxkz47zp859niwq0af96d3-python3.13-pytest-timeout-2.4.0/lib/python3.13/site-packages/pytest_timeout.py&quot;, line 498, in timeout_sigalrm
INTERNALERROR&gt;     terminal.sep(&quot;+&quot;, title=&quot;Timeout&quot;)
INTERNALERROR&gt;     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/_io/terminalwriter.py&quot;, line 152, in sep
INTERNALERROR&gt;     self.line(line, **markup)
INTERNALERROR&gt;     ~~~~~~~~~^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/_io/terminalwriter.py&quot;, line 184, in line
INTERNALERROR&gt;     self.write(&quot;\n&quot;)
INTERNALERROR&gt;     ~~~~~~~~~~^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/_io/terminalwriter.py&quot;, line 164, in write
INTERNALERROR&gt;     self.write_raw(msg, flush=flush)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/a7lm41z7pfa50hh887qqxhgd8y9ixlzx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/_io/terminalwriter.py&quot;, line 168, in write_raw
INTERNALERROR&gt;     self._file.write(msg)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~^^^^^
INTERNALERROR&gt; RuntimeError: reentrant call inside &lt;_io.BufferedWriter name=&#x27;&lt;stdout&gt;&#x27;&gt;

====================== 603 passed, 19 warnings in 22.33s =======================</pre>

python314Packages.pylitterbot
<pre>INTERNALERROR&gt;     timeout_sigalrm(item, settings)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/7lza1px9hk423fffic6vqc0p4pixcgl2-python3.14-pytest-timeout-2.4.0/lib/python3.14/site-packages/pytest_timeout.py&quot;, line 498, in timeout_sigalrm
INTERNALERROR&gt;     terminal.sep(&quot;+&quot;, title=&quot;Timeout&quot;)
INTERNALERROR&gt;     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/_io/terminalwriter.py&quot;, line 152, in sep
INTERNALERROR&gt;     self.line(line, **markup)
INTERNALERROR&gt;     ~~~~~~~~~^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/_io/terminalwriter.py&quot;, line 184, in line
INTERNALERROR&gt;     self.write(&quot;\n&quot;)
INTERNALERROR&gt;     ~~~~~~~~~~^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/_io/terminalwriter.py&quot;, line 164, in write
INTERNALERROR&gt;     self.write_raw(msg, flush=flush)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/5srgg0xydsxbp6bkgnkqarw4i8bh40c8-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/_io/terminalwriter.py&quot;, line 168, in write_raw
INTERNALERROR&gt;     self._file.write(msg)
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~^^^^^
INTERNALERROR&gt; RuntimeError: reentrant call inside &lt;_io.BufferedWriter name=&#x27;&lt;stdout&gt;&#x27;&gt;

====================== 501 passed, 19 warnings in 19.64s =======================</pre>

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
= 3271 passed, 7 skipped, 6 deselected, 3 warnings, 1 error in 293.94s (0:04:53) =</pre>
