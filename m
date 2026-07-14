From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pymodbus: 3.13.1 -> 3.14.0
Date: Tue, 14 Jul 2026 03:28:07 +0000
Message-ID: <541671.c4965112648@nixpkgs.nixlore.dev>
In-Reply-To: <541671@nixpkgs.nixlore.dev>
References: <541671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541671#issuecomment-4965112648
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541671`
Commit: `d023df074d3e31a67dcc3fb3d24a787ea5232301`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.systemair

  :white_check_mark: 25 packages built:

- expliot
- home-assistant-custom-components.solax_modbus
- pdudaemon
- python313Packages.modbus-connection
- python313Packages.pyiskra
- python313Packages.pymodbus
- python313Packages.pysaunum
- python313Packages.pysmarty2
- python313Packages.pystiebeleltron
- python313Packages.python-dali
- python313Packages.python-qube-heatpump
- python314Packages.modbus-connection
- python314Packages.pyiskra
- python314Packages.pymodbus
- python314Packages.pysaunum
- python314Packages.pysmarty2
- python314Packages.pystiebeleltron
- python314Packages.python-dali
- python314Packages.python-qube-heatpump
- tests.home-assistant-components.hr_energy_qube
- tests.home-assistant-components.iskra
- tests.home-assistant-components.modbus
- tests.home-assistant-components.saunum
- tests.home-assistant-components.smarty
- tests.home-assistant-components.stiebel_eltron

---

home-assistant-custom-components.systemair
<pre>no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/krs3ynw5n1y4gmkn4i2ij2yb6x43lmji-python3.14-AN3Orik-systemair-1.0.28
checking for references to /build/ in /nix/store/krs3ynw5n1y4gmkn4i2ij2yb6x43lmji-python3.14-AN3Orik-systemair-1.0.28...
patching script interpreter paths in /nix/store/krs3ynw5n1y4gmkn4i2ij2yb6x43lmji-python3.14-AN3Orik-systemair-1.0.28
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
Executing manifestCheckPhase
Checking manifests ./custom_components/systemair/manifest.json
  - pymodbus&lt;3.14,&gt;=3.11.2 not satisfied by version 3.14.0</pre>
