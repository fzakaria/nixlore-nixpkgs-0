From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yamllint: 1.37.1 -> 1.38.0
Date: Sat, 02 May 2026 22:37:58 +0000
Message-ID: <515973.c4364871780@nixpkgs.nixlore.dev>
In-Reply-To: <515973@nixpkgs.nixlore.dev>
References: <515973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515973#issuecomment-4364871780
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, this appears to be blocked by an outdated version of `python3Packages.pathspec` - not sure why it was able to build/pass on my local machine.

---

## `nixpkgs-review` result for [#515973](https://github.com/NixOS/nixpkgs/pull/515973)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515973`
Commit: [`f49b857bf9eaaa56f9f6993e0df094ad7c88ee38`](https://github.com/NixOS/nixpkgs/commit/f49b857bf9eaaa56f9f6993e0df094ad7c88ee38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f49b857bf9eaaa56f9f6993e0df094ad7c88ee38..pull/515973/head))
Merge: [`a5da96f7366b66e4eef47e471c64421bb29366d8`](https://github.com/NixOS/nixpkgs/commit/a5da96f7366b66e4eef47e471c64421bb29366d8)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/25262707810

---
### `x86_64-linux`

  :x: 95 packages failed to build:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- bbot
- bbot.dist
- chart-testing
- fdroidserver
- fdroidserver.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- peering-manager
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netmiko
- python313Packages.netmiko.dist
- python313Packages.ntc-templates
- python313Packages.ntc-templates.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- yamllint (python313Packages.yamllint)
- yamllint.dist (python313Packages.yamllint.dist)
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.ansible.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.junos-eznc
- python314Packages.junos-eznc.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm-ros
- python314Packages.napalm-ros.dist
- python314Packages.napalm.dist
- python314Packages.netmiko
- python314Packages.netmiko.dist
- python314Packages.ntc-templates
- python314Packages.ntc-templates.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- python314Packages.ttp
- python314Packages.ttp.dist
- python314Packages.yamllint
- python314Packages.yamllint.dist
- scap-security-guide
- ubootPythonTools.binman
- ubootPythonTools.binman.dist

---

Error logs: `x86_64-linux`

yamllint
<pre>adding &#x27;yamllint/rules/new_lines.py&#x27;
adding &#x27;yamllint/rules/octal_values.py&#x27;
adding &#x27;yamllint/rules/quoted_strings.py&#x27;
adding &#x27;yamllint/rules/trailing_spaces.py&#x27;
adding &#x27;yamllint/rules/truthy.py&#x27;
adding &#x27;yamllint-1.38.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;yamllint-1.38.0.dist-info/METADATA&#x27;
adding &#x27;yamllint-1.38.0.dist-info/WHEEL&#x27;
adding &#x27;yamllint-1.38.0.dist-info/entry_points.txt&#x27;
adding &#x27;yamllint-1.38.0.dist-info/top_level.txt&#x27;
adding &#x27;yamllint-1.38.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built yamllint-1.38.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for yamllint-1.38.0-py3-none-any.whl
  - pathspec&gt;=1.0.0 not satisfied by version 0.12.1</pre>

---
### `aarch64-linux`

  :x: 95 packages failed to build:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- bbot
- bbot.dist
- chart-testing
- fdroidserver
- fdroidserver.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- peering-manager
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netmiko
- python313Packages.netmiko.dist
- python313Packages.ntc-templates
- python313Packages.ntc-templates.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- yamllint (python313Packages.yamllint)
- yamllint.dist (python313Packages.yamllint.dist)
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.ansible.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.junos-eznc
- python314Packages.junos-eznc.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm-ros
- python314Packages.napalm-ros.dist
- python314Packages.napalm.dist
- python314Packages.netmiko
- python314Packages.netmiko.dist
- python314Packages.ntc-templates
- python314Packages.ntc-templates.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- python314Packages.ttp
- python314Packages.ttp.dist
- python314Packages.yamllint
- python314Packages.yamllint.dist
- scap-security-guide
- ubootPythonTools.binman
- ubootPythonTools.binman.dist

---

Error logs: `aarch64-linux`

yamllint
<pre>adding &#x27;yamllint/rules/new_lines.py&#x27;
adding &#x27;yamllint/rules/octal_values.py&#x27;
adding &#x27;yamllint/rules/quoted_strings.py&#x27;
adding &#x27;yamllint/rules/trailing_spaces.py&#x27;
adding &#x27;yamllint/rules/truthy.py&#x27;
adding &#x27;yamllint-1.38.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;yamllint-1.38.0.dist-info/METADATA&#x27;
adding &#x27;yamllint-1.38.0.dist-info/WHEEL&#x27;
adding &#x27;yamllint-1.38.0.dist-info/entry_points.txt&#x27;
adding &#x27;yamllint-1.38.0.dist-info/top_level.txt&#x27;
adding &#x27;yamllint-1.38.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built yamllint-1.38.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for yamllint-1.38.0-py3-none-any.whl
  - pathspec&gt;=1.0.0 not satisfied by version 0.12.1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 85 packages failed to build:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- bbot
- bbot.dist
- chart-testing
- fdroidserver
- fdroidserver.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.netmiko
- python313Packages.netmiko.dist
- python313Packages.ntc-templates
- python313Packages.ntc-templates.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- yamllint (python313Packages.yamllint)
- yamllint.dist (python313Packages.yamllint.dist)
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.ansible.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.junos-eznc
- python314Packages.junos-eznc.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm.dist
- python314Packages.netmiko
- python314Packages.netmiko.dist
- python314Packages.ntc-templates
- python314Packages.ntc-templates.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- python314Packages.ttp
- python314Packages.ttp.dist
- python314Packages.yamllint
- python314Packages.yamllint.dist

---

Error logs: `x86_64-darwin`

yamllint
<pre>adding &#x27;yamllint/rules/new_lines.py&#x27;
adding &#x27;yamllint/rules/octal_values.py&#x27;
adding &#x27;yamllint/rules/quoted_strings.py&#x27;
adding &#x27;yamllint/rules/trailing_spaces.py&#x27;
adding &#x27;yamllint/rules/truthy.py&#x27;
adding &#x27;yamllint-1.38.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;yamllint-1.38.0.dist-info/METADATA&#x27;
adding &#x27;yamllint-1.38.0.dist-info/WHEEL&#x27;
adding &#x27;yamllint-1.38.0.dist-info/entry_points.txt&#x27;
adding &#x27;yamllint-1.38.0.dist-info/top_level.txt&#x27;
adding &#x27;yamllint-1.38.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built yamllint-1.38.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for yamllint-1.38.0-py3-none-any.whl
  - pathspec&gt;=1.0.0 not satisfied by version 0.12.1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 85 packages failed to build:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- bbot
- bbot.dist
- chart-testing
- fdroidserver
- fdroidserver.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.netmiko
- python313Packages.netmiko.dist
- python313Packages.ntc-templates
- python313Packages.ntc-templates.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- yamllint (python313Packages.yamllint)
- yamllint.dist (python313Packages.yamllint.dist)
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.ansible.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.junos-eznc
- python314Packages.junos-eznc.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm.dist
- python314Packages.netmiko
- python314Packages.netmiko.dist
- python314Packages.ntc-templates
- python314Packages.ntc-templates.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- python314Packages.ttp
- python314Packages.ttp.dist
- python314Packages.yamllint
- python314Packages.yamllint.dist

---

Error logs: `aarch64-darwin`

yamllint
<pre>adding &#x27;yamllint/rules/new_lines.py&#x27;
adding &#x27;yamllint/rules/octal_values.py&#x27;
adding &#x27;yamllint/rules/quoted_strings.py&#x27;
adding &#x27;yamllint/rules/trailing_spaces.py&#x27;
adding &#x27;yamllint/rules/truthy.py&#x27;
adding &#x27;yamllint-1.38.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;yamllint-1.38.0.dist-info/METADATA&#x27;
adding &#x27;yamllint-1.38.0.dist-info/WHEEL&#x27;
adding &#x27;yamllint-1.38.0.dist-info/entry_points.txt&#x27;
adding &#x27;yamllint-1.38.0.dist-info/top_level.txt&#x27;
adding &#x27;yamllint-1.38.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built yamllint-1.38.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for yamllint-1.38.0-py3-none-any.whl
  - pathspec&gt;=1.0.0 not satisfied by version 0.12.1</pre>
