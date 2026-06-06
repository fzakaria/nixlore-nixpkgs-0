From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cart: migrate to pyproject
Date: Sat, 06 Jun 2026 21:10:35 +0000
Message-ID: <528847.c4640369334@nixpkgs.nixlore.dev>
In-Reply-To: <528847@nixpkgs.nixlore.dev>
References: <528847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528847#issuecomment-4640369334
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528847`
Commit: [`2f3bdc7f64d5093d2c2698882efa7950a9e1d72b`](https://github.com/NixOS/nixpkgs/commit/2f3bdc7f64d5093d2c2698882efa7950a9e1d72b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f3bdc7f64d5093d2c2698882efa7950a9e1d72b..pull/528847/head))
Merge: [`c9f55739e3507cefb79032a293559961fc6ba376`](https://github.com/NixOS/nixpkgs/commit/c9f55739e3507cefb79032a293559961fc6ba376)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27065998637

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- angr-management
- angr-management.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist

  :white_check_mark: 8 packages built:

- python313Packages.cart
- python313Packages.cart.dist
- python313Packages.cle
- python313Packages.cle.dist
- python314Packages.cart
- python314Packages.cart.dist
- python314Packages.cle
- python314Packages.cle.dist

---

Error logs: `x86_64-linux`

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
### `aarch64-linux`

  :x: 14 packages failed to build:

- angr-management
- angr-management.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist

  :white_check_mark: 8 packages built:

- python313Packages.cart
- python313Packages.cart.dist
- python313Packages.cle
- python313Packages.cle.dist
- python314Packages.cart
- python314Packages.cart.dist
- python314Packages.cle
- python314Packages.cle.dist

---

Error logs: `aarch64-linux`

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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist

  :white_check_mark: 8 packages built:

- python313Packages.cart
- python313Packages.cart.dist
- python313Packages.cle
- python313Packages.cle.dist
- python314Packages.cart
- python314Packages.cart.dist
- python314Packages.cle
- python314Packages.cle.dist

---

Error logs: `x86_64-darwin`

python313Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/4a8xwkz80pp55fxr28g47mxi4pjrqmhm-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4a8xwkz80pp55fxr28g47mxi4pjrqmhm-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/964ahicqm57v32kq4nwpk9dcsr26yz24-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/964ahicqm57v32kq4nwpk9dcsr26yz24-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/964ahicqm57v32kq4nwpk9dcsr26yz24-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.angr
<pre>    main()
    ~~~~^^
  File &quot;/nix/store/rd0ffvigjb75c69l27ibgf6f9s8vkgmm-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rd0ffvigjb75c69l27ibgf6f9s8vkgmm-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/wbpvk9s9b1ixz2331av8v742vpsvbmi0-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wbpvk9s9b1ixz2331av8v742vpsvbmi0-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/wbpvk9s9b1ixz2331av8v742vpsvbmi0-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist

  :white_check_mark: 8 packages built:

- python313Packages.cart
- python313Packages.cart.dist
- python313Packages.cle
- python313Packages.cle.dist
- python314Packages.cart
- python314Packages.cart.dist
- python314Packages.cle
- python314Packages.cle.dist

---

Error logs: `aarch64-darwin`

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
