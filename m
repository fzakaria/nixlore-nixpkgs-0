From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elementpath: 5.1.0 -> 5.1.1
Date: Sat, 24 Jan 2026 16:50:29 +0000
Message-ID: <483349.c3795064029@nixpkgs.nixlore.dev>
In-Reply-To: <483349@nixpkgs.nixlore.dev>
References: <483349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483349#issuecomment-3795064029
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483349`
Commit: [`14c2fe84c879d53cce6ba9f40292c537f799321a`](https://github.com/NixOS/nixpkgs/commit/14c2fe84c879d53cce6ba9f40292c537f799321a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14c2fe84c879d53cce6ba9f40292c537f799321a..pull/483349/head))
Merge: [`511f7eaa9b0c18455d20834a77174e24af811a82`](https://github.com/NixOS/nixpkgs/commit/511f7eaa9b0c18455d20834a77174e24af811a82)

Logs: https://github.com/gaelj/nixpkgs-review-gha/actions/runs/21315955728

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- pretix
- pretix.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm-ros
- python314Packages.napalm-ros.dist
- python314Packages.napalm.dist

  :white_check_mark: 149 packages built:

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
- changedetection-io
- changedetection-io.dist
- cve-bin-tool
- cve-bin-tool.dist
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- freecad
- glasgow
- glasgow.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- peering-manager
- pretix-banktool
- pretix-banktool.dist
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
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
- python313Packages.elementpath
- python313Packages.elementpath.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.ifcopenshell
- python313Packages.lib4sbom
- python313Packages.lib4sbom.dist
- python313Packages.lib4vex
- python313Packages.lib4vex.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.reqif
- python313Packages.reqif.dist
- sbom2dot (python313Packages.sbom2dot)
- sbom2dot.dist (python313Packages.sbom2dot.dist)
- sbom4files (python313Packages.sbom4files)
- sbom4files.dist (python313Packages.sbom4files.dist)
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- python313Packages.xmlschema
- python313Packages.xmlschema.dist
- python313Packages.yangson
- python313Packages.yangson.dist
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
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
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.elementpath
- python314Packages.elementpath.dist
- python314Packages.fints
- python314Packages.fints.dist
- python314Packages.lib4sbom
- python314Packages.lib4sbom.dist
- python314Packages.lib4vex
- python314Packages.lib4vex.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- python314Packages.reqif
- python314Packages.reqif.dist
- python314Packages.sbom2dot
- python314Packages.sbom2dot.dist
- python314Packages.sbom4files
- python314Packages.sbom4files.dist
- python314Packages.sepaxml
- python314Packages.sepaxml.dist
- python314Packages.ttp
- python314Packages.ttp.dist
- python314Packages.xmlschema
- python314Packages.xmlschema.dist
- python314Packages.yangson
- python314Packages.yangson.dist
- saldo
- sbom4python
- sbom4python.dist
- sby
- scap-security-guide
- strictdoc
- strictdoc.dist
- tests.home-assistant-component-tests.fints

---

Error logs: `x86_64-linux`

pretix
<pre>adding &#x27;pretix-2025.10.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2025.10.1.dist-info/METADATA&#x27;
adding &#x27;pretix-2025.10.1.dist-info/WHEEL&#x27;
adding &#x27;pretix-2025.10.1.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2025.10.1.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2025.10.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pretix-2025.10.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pretix-2025.10.1...OK
Repacking wheel as ./pretix-2025.10.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 2 minutes 46 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2025.10.1-py3-none-any.whl
  - django-otp==1.6.* not satisfied by version 1.7.0</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- pretix
- pretix.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm-ros
- python314Packages.napalm-ros.dist
- python314Packages.napalm.dist

  :white_check_mark: 149 packages built:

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
- changedetection-io
- changedetection-io.dist
- cve-bin-tool
- cve-bin-tool.dist
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- freecad
- glasgow
- glasgow.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- peering-manager
- pretix-banktool
- pretix-banktool.dist
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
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
- python313Packages.elementpath
- python313Packages.elementpath.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.ifcopenshell
- python313Packages.lib4sbom
- python313Packages.lib4sbom.dist
- python313Packages.lib4vex
- python313Packages.lib4vex.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm-ros
- python313Packages.napalm-ros.dist
- python313Packages.napalm.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.reqif
- python313Packages.reqif.dist
- sbom2dot (python313Packages.sbom2dot)
- sbom2dot.dist (python313Packages.sbom2dot.dist)
- sbom4files (python313Packages.sbom4files)
- sbom4files.dist (python313Packages.sbom4files.dist)
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- python313Packages.xmlschema
- python313Packages.xmlschema.dist
- python313Packages.yangson
- python313Packages.yangson.dist
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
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
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.elementpath
- python314Packages.elementpath.dist
- python314Packages.fints
- python314Packages.fints.dist
- python314Packages.lib4sbom
- python314Packages.lib4sbom.dist
- python314Packages.lib4vex
- python314Packages.lib4vex.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- python314Packages.reqif
- python314Packages.reqif.dist
- python314Packages.sbom2dot
- python314Packages.sbom2dot.dist
- python314Packages.sbom4files
- python314Packages.sbom4files.dist
- python314Packages.sepaxml
- python314Packages.sepaxml.dist
- python314Packages.ttp
- python314Packages.ttp.dist
- python314Packages.xmlschema
- python314Packages.xmlschema.dist
- python314Packages.yangson
- python314Packages.yangson.dist
- saldo
- sbom4python
- sbom4python.dist
- sby
- scap-security-guide
- strictdoc
- strictdoc.dist
- tests.home-assistant-component-tests.fints

---

Error logs: `aarch64-linux`

pretix
<pre>adding &#x27;pretix-2025.10.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;pretix-2025.10.1.dist-info/METADATA&#x27;
adding &#x27;pretix-2025.10.1.dist-info/WHEEL&#x27;
adding &#x27;pretix-2025.10.1.dist-info/entry_points.txt&#x27;
adding &#x27;pretix-2025.10.1.dist-info/top_level.txt&#x27;
adding &#x27;pretix-2025.10.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built pretix-2025.10.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pretix-2025.10.1...OK
Repacking wheel as ./pretix-2025.10.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 54 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pretix-2025.10.1-py3-none-any.whl
  - django-otp==1.6.* not satisfied by version 1.7.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 18 packages failed to build:

- ansible-navigator
- ansible-navigator.dist
- bbot
- bbot.dist
- cve-bin-tool
- cve-bin-tool.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm.dist

  :white_check_mark: 97 packages built:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (python313Packages.ansible-core.dist)
- changedetection-io
- changedetection-io.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- pretix-banktool
- pretix-banktool.dist
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.elementpath
- python313Packages.elementpath.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.lib4sbom
- python313Packages.lib4sbom.dist
- python313Packages.lib4vex
- python313Packages.lib4vex.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.reqif
- python313Packages.reqif.dist
- sbom2dot (python313Packages.sbom2dot)
- sbom2dot.dist (python313Packages.sbom2dot.dist)
- sbom4files (python313Packages.sbom4files)
- sbom4files.dist (python313Packages.sbom4files.dist)
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- python313Packages.xmlschema
- python313Packages.xmlschema.dist
- python313Packages.yangson
- python313Packages.yangson.dist
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.ansible.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.elementpath
- python314Packages.elementpath.dist
- python314Packages.fints
- python314Packages.fints.dist
- python314Packages.lib4sbom
- python314Packages.lib4sbom.dist
- python314Packages.lib4vex
- python314Packages.lib4vex.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- python314Packages.reqif
- python314Packages.reqif.dist
- python314Packages.sbom2dot
- python314Packages.sbom2dot.dist
- python314Packages.sbom4files
- python314Packages.sbom4files.dist
- python314Packages.sepaxml
- python314Packages.sepaxml.dist
- python314Packages.ttp
- python314Packages.ttp.dist
- python314Packages.xmlschema
- python314Packages.xmlschema.dist
- python314Packages.yangson
- python314Packages.yangson.dist
- saldo
- sbom4python
- sbom4python.dist

---

Error logs: `x86_64-darwin`

python313Packages.ansible-runner
<pre>
test/unit/test_cleanup.py:27: AssertionError
=============================== warnings summary ===============================
test/unit/utils/test_utils.py::TestBase64IO::test_init_fails
  /nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: &lt;ansible_runner.utils.base64io.Base64IO object at 0x10d403460&gt;

  Traceback (most recent call last):
    File &quot;/nix/store/ap63644i96ragik01gv8qz894z44ybzi-python3.13-ansible-runner-2.4.2/lib/python3.13/site-packages/ansible_runner/utils/base64io.py&quot;, line 109, in close
      if self.__write_buffer:
         ^^^^^^^^^^^^^^^^^^^
  AttributeError: &#x27;Base64IO&#x27; object has no attribute &#x27;_Base64IO__write_buffer&#x27;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/unit/test_cleanup.py::test_simple_dir_cleanup_with_exclusions - assert 0 == 3
================== 1 failed, 1901 passed, 1 warning in 22.64s ==================</pre>

python314Packages.ansible-runner
<pre>test/unit/test_loader.py: 1 warning
  /nix/store/ny6yl0sbr25gv4vnrcpk045lj34c0ih9-python3.14-ansible-runner-2.4.2/lib/python3.14/site-packages/ansible_runner/loader.py:93: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with codecs.open(path, encoding=&#x27;utf-8&#x27;) as f:

test/unit/utils/test_utils.py::TestBase64IO::test_init_fails
  /nix/store/rkrlpipv4idy1ipgxr85d5mis42nyd04-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while finalizing file &lt;ansible_runner.utils.base64io.Base64IO object at 0x10de93130&gt;: None

  Traceback (most recent call last):
    File &quot;/nix/store/ny6yl0sbr25gv4vnrcpk045lj34c0ih9-python3.14-ansible-runner-2.4.2/lib/python3.14/site-packages/ansible_runner/utils/base64io.py&quot;, line 109, in close
      if self.__write_buffer:
         ^^^^^^^^^^^^^^^^^^^
  AttributeError: &#x27;Base64IO&#x27; object has no attribute &#x27;_Base64IO__write_buffer&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/unit/test_cleanup.py::test_simple_dir_cleanup_with_exclusions - assert 0 == 3
================= 1 failed, 1901 passed, 50 warnings in 17.28s =================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 33 packages failed to build:

- changedetection-io
- changedetection-io.dist
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- glasgow
- glasgow.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-boards.dist
- python314Packages.amaranth-soc
- python314Packages.amaranth-soc.dist
- python314Packages.amaranth.dist
- python314Packages.cynthion
- python314Packages.cynthion.dist
- python314Packages.luna-soc
- python314Packages.luna-soc.dist
- python314Packages.luna-usb
- python314Packages.luna-usb.dist
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-hp-procurve.dist
- python314Packages.napalm.dist
- sby

  :white_check_mark: 109 packages built:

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
- cve-bin-tool
- cve-bin-tool.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- napalm
- napalm.dist
- pretix-banktool
- pretix-banktool.dist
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
- python313Packages.elementpath
- python313Packages.elementpath.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.lib4sbom
- python313Packages.lib4sbom.dist
- python313Packages.lib4vex
- python313Packages.lib4vex.dist
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-hp-procurve.dist
- python313Packages.napalm.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.reqif
- python313Packages.reqif.dist
- sbom2dot (python313Packages.sbom2dot)
- sbom2dot.dist (python313Packages.sbom2dot.dist)
- sbom4files (python313Packages.sbom4files)
- sbom4files.dist (python313Packages.sbom4files.dist)
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- ttp (python313Packages.ttp)
- ttp.dist (python313Packages.ttp.dist)
- python313Packages.xmlschema
- python313Packages.xmlschema.dist
- python313Packages.yangson
- python313Packages.yangson.dist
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
- python314Packages.elementpath
- python314Packages.elementpath.dist
- python314Packages.fints
- python314Packages.fints.dist
- python314Packages.lib4sbom
- python314Packages.lib4sbom.dist
- python314Packages.lib4vex
- python314Packages.lib4vex.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- python314Packages.reqif
- python314Packages.reqif.dist
- python314Packages.sbom2dot
- python314Packages.sbom2dot.dist
- python314Packages.sbom4files
- python314Packages.sbom4files.dist
- python314Packages.sepaxml
- python314Packages.sepaxml.dist
- python314Packages.ttp
- python314Packages.ttp.dist
- python314Packages.xmlschema
- python314Packages.xmlschema.dist
- python314Packages.yangson
- python314Packages.yangson.dist
- saldo
- sbom4python
- sbom4python.dist
