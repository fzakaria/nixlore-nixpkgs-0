From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cxxheaderparser: 1.7.0 -> 1.7.3
Date: Tue, 16 Jun 2026 21:24:56 +0000
Message-ID: <519892.c4723777008@nixpkgs.nixlore.dev>
In-Reply-To: <519892@nixpkgs.nixlore.dev>
References: <519892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519892#issuecomment-4723777008
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519892`
Commit: `88646e2e42c675a979384186c8268a51cd736d37`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- angr-management
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop

  :white_check_mark: 27 packages built:

- cynthion (python313Packages.cynthion)
- fusesoc
- glasgow
- librelane
- mcy
- openroad
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.cxxheaderparser
- python313Packages.edalize
- python313Packages.luna-soc
- python313Packages.luna-usb
- yosys (python313Packages.yosys)
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cxxheaderparser
- python314Packages.cynthion
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- python314Packages.yosys
- sby
- silice
- yosys-bluespec
- yosys-ghdl

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- angr-management
- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop

  :white_check_mark: 26 packages built:

- cynthion (python313Packages.cynthion)
- fusesoc
- glasgow
- librelane
- mcy
- openroad
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.cxxheaderparser
- python313Packages.edalize
- python313Packages.luna-soc
- python313Packages.luna-usb
- yosys (python313Packages.yosys)
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cxxheaderparser
- python314Packages.cynthion
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- python314Packages.yosys
- sby
- silice
- yosys-bluespec

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python313Packages.angr
- python313Packages.angrcli
- python313Packages.angrop
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.angrop

  :white_check_mark: 25 packages built:

- cynthion (python313Packages.cynthion)
- fusesoc
- glasgow
- mcy
- openroad
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-soc
- python313Packages.cxxheaderparser
- python313Packages.edalize
- python313Packages.luna-soc
- python313Packages.luna-usb
- yosys (python313Packages.yosys)
- python314Packages.amaranth
- python314Packages.amaranth-boards
- python314Packages.amaranth-soc
- python314Packages.cxxheaderparser
- python314Packages.cynthion
- python314Packages.edalize
- python314Packages.luna-soc
- python314Packages.luna-usb
- python314Packages.yosys
- sby
- silice
- yosys-bluespec

---

python313Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/r8d856zv8fs8n4bcg4yfd6dc5xxrc808-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/r8d856zv8fs8n4bcg4yfd6dc5xxrc808-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/91insdcxgjldd15qhiahnkkddn4ahzvd-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/91insdcxgjldd15qhiahnkkddn4ahzvd-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/i8z291fipycmgk4bw3b0ldgs9jsw26bi-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---

python313Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/zmawsv9ca848ii5p317wzrk8myz66y74-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zmawsv9ca848ii5p317wzrk8myz66y74-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/638ql46a08wmw470a1p3d3sjcdfrhc5d-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/638ql46a08wmw470a1p3d3sjcdfrhc5d-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/638ql46a08wmw470a1p3d3sjcdfrhc5d-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/28m8m34hd79xxhyn0cnw9npmiflp4n1h-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/28m8m34hd79xxhyn0cnw9npmiflp4n1h-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/y1s3faw7868r055p94z2b400hhs54lxr-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/y1s3faw7868r055p94z2b400hhs54lxr-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/y1s3faw7868r055p94z2b400hhs54lxr-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---

python313Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/h3nb89cy9l2hx7k2yjcpa88h97wan9mx-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/h3nb89cy9l2hx7k2yjcpa88h97wan9mx-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/x9c9xlcr5ni505471kmamgq7zypg0x6q-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/x9c9xlcr5ni505471kmamgq7zypg0x6q-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/x9c9xlcr5ni505471kmamgq7zypg0x6q-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/6nqbs7qav6g1bs65ahdk19zb6av6njbb-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/6nqbs7qav6g1bs65ahdk19zb6av6njbb-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/wsc8jz5lqh7grfzlx2hrcn5ysg2nvgv8-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wsc8jz5lqh7grfzlx2hrcn5ysg2nvgv8-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/wsc8jz5lqh7grfzlx2hrcn5ysg2nvgv8-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
