From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlflow: allow pandas 3
Date: Sun, 19 Jul 2026 11:36:00 +0000
Message-ID: <542004.c5015557645@nixpkgs.nixlore.dev>
In-Reply-To: <542004@nixpkgs.nixlore.dev>
References: <542004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542004#issuecomment-5015557645
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542004`
Commit: `b4f4906389a5a5159baa7123be0eb4c97c43a10f`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 3 packages built:

- mlflow-server
- python313Packages.mlflow
- python314Packages.mlflow

---

python313Packages.mmengine
<pre>    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/yfyarpbmbm1nv3zw22canqczjd4k9b40-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/18ryzdj45pmkjz9s63m1sv175dcbs69v-python3.13-setuptools-82.0.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18ryzdj45pmkjz9s63m1sv175dcbs69v-python3.13-setuptools-82.0.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/18ryzdj45pmkjz9s63m1sv175dcbs69v-python3.13-setuptools-82.0.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 520, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/18ryzdj45pmkjz9s63m1sv175dcbs69v-python3.13-setuptools-82.0.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.mmengine
<pre>    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/48azs8q3m2gc3vgrjlb2i89c12klzsna-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 520, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/g13nfjvdbmszw808xyzvw35in1s30s68-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
