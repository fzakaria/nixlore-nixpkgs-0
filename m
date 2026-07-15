From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlflow: allow pandas 3
Date: Wed, 15 Jul 2026 17:50:24 +0000
Message-ID: <542004.c4983677142@nixpkgs.nixlore.dev>
In-Reply-To: <542004@nixpkgs.nixlore.dev>
References: <542004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542004#issuecomment-4983677142
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542004 --checkout commit`
Commit: `b4f4906389a5a5159baa7123be0eb4c97c43a10f`

---
### `aarch64-darwin`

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
  File &quot;/nix/store/pk6dksyard6wgnmlg9wggd2h8msfpixj-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/mf5h4q9x8j4cjhmk4laryf8pc946p4is-python3.13-setuptools-82.0.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mf5h4q9x8j4cjhmk4laryf8pc946p4is-python3.13-setuptools-82.0.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/mf5h4q9x8j4cjhmk4laryf8pc946p4is-python3.13-setuptools-82.0.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 520, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mf5h4q9x8j4cjhmk4laryf8pc946p4is-python3.13-setuptools-82.0.1/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.mmengine
<pre>    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9clm50ijawvd3d6rl3bysclc4n4935p7-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/39l0g2crpvjj5awjwgqndbmdvr00aq7i-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/39l0g2crpvjj5awjwgqndbmdvr00aq7i-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/39l0g2crpvjj5awjwgqndbmdvr00aq7i-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 520, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/39l0g2crpvjj5awjwgqndbmdvr00aq7i-python3.14-setuptools-82.0.1/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
