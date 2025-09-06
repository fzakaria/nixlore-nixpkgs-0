From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ncclient: 0.6.19 -> 0.7.0
Date: Sat, 06 Sep 2025 16:05:33 +0000
Message-ID: <440591.c3262499052@nixpkgs.nixlore.dev>
In-Reply-To: <440591@nixpkgs.nixlore.dev>
References: <440591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440591#issuecomment-3262499052
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440591`
Commit: `0c734a98a224b123b8d3c673ab24b985d0b749d8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist

  :white_check_mark: 76 packages built:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- ansible_2_18
- ansible_2_18.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.entrance-with-router-features
- python312Packages.entrance-with-router-features.dist
- python312Packages.junos-eznc
- python312Packages.junos-eznc.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm-ros
- python312Packages.napalm-ros.dist
- python312Packages.napalm.dist
- python312Packages.ncclient
- python312Packages.ncclient.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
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
- python313Packages.entrance-with-router-features
- python313Packages.entrance-with-router-features.dist
- python313Packages.junos-eznc
- python313Packages.junos-eznc.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.ncclient
- python313Packages.ncclient.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---

Error logs: `x86_64-linux`

ansible_2_16
<pre>Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/r5fjzzf47pj63jmpqzhzxff6wirpixmf-ansible_core-2.16.14.tar.gz
source root is ansible_core-2.16.14
setting SOURCE_DATE_EPOCH to timestamp 1733161595 of file &quot;ansible_core-2.16.14/test/units/vars/test_variable_manager.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
patching script interpreter paths in packaging/cli-doc/build.py
packaging/cli-doc/build.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python&quot;
setuptools replace: &quot;setuptools &gt;= 66.1.0, &lt;= 75.6.0&quot;
substituteStream() in derivation python3.13-ansible-core-2.16.14: ERROR: pattern wheel\ ==\ 0.45.1 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>

ansible_2_17
<pre>Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/hzcdidw0s2yin2659a26nlf58012nkmm-ansible_core-2.17.8.tar.gz
source root is ansible_core-2.17.8
setting SOURCE_DATE_EPOCH to timestamp 1738007128 of file &quot;ansible_core-2.17.8/test/units/vars/test_variable_manager.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
patching script interpreter paths in packaging/cli-doc/build.py
packaging/cli-doc/build.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python&quot;
setuptools replace: &quot;setuptools &gt;= 66.1.0, &lt;= 75.8.0&quot;
substituteStream() in derivation python3.13-ansible-core-2.17.8: ERROR: pattern wheel\ ==\ 0.45.1 doesn&#x27;t match anything in file &#x27;pyproject.toml&#x27;</pre>
