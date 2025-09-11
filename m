From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pymodbus: 3.11.1 -> 3.11.2
Date: Thu, 11 Sep 2025 21:15:20 +0000
Message-ID: <442189.c3282660111@nixpkgs.nixlore.dev>
In-Reply-To: <442189@nixpkgs.nixlore.dev>
References: <442189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442189#issuecomment-3282660111
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442189`
Commit: `9ddd3cb2a966ef2b1a378ccbfe0c6f3aaeb8d46b`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- expliot
- expliot.dist
- home-assistant-component-tests.iskra
- python312Packages.pyiskra
- python312Packages.pyiskra.dist
- python313Packages.pyiskra
- python313Packages.pyiskra.dist

  :white_check_mark: 20 packages built:

- home-assistant-component-tests.modbus
- home-assistant-component-tests.smarty
- home-assistant-component-tests.stiebel_eltron
- home-assistant-custom-components.solax_modbus
- python312Packages.pymodbus
- python312Packages.pymodbus.dist
- python312Packages.pysmarty2
- python312Packages.pysmarty2.dist
- python312Packages.pystiebeleltron
- python312Packages.pystiebeleltron.dist
- python312Packages.python-dali
- python312Packages.python-dali.dist
- python313Packages.pymodbus
- python313Packages.pymodbus.dist
- python313Packages.pysmarty2
- python313Packages.pysmarty2.dist
- python313Packages.pystiebeleltron
- python313Packages.pystiebeleltron.dist
- python313Packages.python-dali
- python313Packages.python-dali.dist

---

Error logs: `x86_64-linux`

python312Packages.pyiskra
<pre>adding &#x27;pyiskra/adapters/__init__.py&#x27;
adding &#x27;pyiskra/devices/BaseDevice.py&#x27;
adding &#x27;pyiskra/devices/IMPACT.py&#x27;
adding &#x27;pyiskra/devices/MeasuringCenter.py&#x27;
adding &#x27;pyiskra/devices/SmartGateway.py&#x27;
adding &#x27;pyiskra/devices/WM.py&#x27;
adding &#x27;pyiskra/devices/__init__.py&#x27;
adding &#x27;pyiskra-0.1.26.dist-info/METADATA&#x27;
adding &#x27;pyiskra-0.1.26.dist-info/WHEEL&#x27;
adding &#x27;pyiskra-0.1.26.dist-info/top_level.txt&#x27;
adding &#x27;pyiskra-0.1.26.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pyiskra-0.1.26-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyiskra-0.1.26-py3-none-any.whl
  - pymodbus==3.11.1 not satisfied by version 3.11.2</pre>
