From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.datalad-next: 1.5.0 -> 0.unstable-2025-07-04
Date: Sat, 13 Sep 2025 08:11:42 +0000
Message-ID: <442567.c3287773337@nixpkgs.nixlore.dev>
In-Reply-To: <442567@nixpkgs.nixlore.dev>
References: <442567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442567#issuecomment-3287773337
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442567`
Commit: `fe7c40ce0a62aed40ddb537b8d69dbaf3719c4aa`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist

  :white_check_mark: 4 packages built:

- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist

  :white_check_mark: 4 packages built:

- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist

---

Error logs: `x86_64-linux`

datalad-gooey
<pre>  File "/nix/store/g5f076y19h1z7gbggv0kg3ssm0llqmzy-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/ybb7fxf4gx0y3yqynh39sr6qhkzp832i-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python312Packages.datalad-gooey
<pre>    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bzvrg3w5fl6814rw2q4fly92pz53mdq8-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
  File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
  File "<string>", line 7, in <module>
  File "/build/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/59pcizvg9ihq2kblyvpq1b4qxk0v7c48-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---

Error logs: `aarch64-darwin`

datalad-gooey
<pre>  File "/nix/store/vq6yhhgypad729c79hi9g9kq422acpg8-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File "/nix/store/mp6x17glc9whm5ia46hk2lbn5wrny9yh-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mp6x17glc9whm5ia46hk2lbn5wrny9yh-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/mp6x17glc9whm5ia46hk2lbn5wrny9yh-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mp6x17glc9whm5ia46hk2lbn5wrny9yh-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 7, in <module>
  File "/private/tmp/nix-build-python3.13-datalad-gooey-unstable-2024-02-20.drv-0/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/mp6x17glc9whm5ia46hk2lbn5wrny9yh-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python312Packages.datalad-gooey
<pre>    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r6jvmn45r94rdkl252kh4psafaqglrx3-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/iyidscbmqgyb192gcj76fvmkp1bvnyhb-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/iyidscbmqgyb192gcj76fvmkp1bvnyhb-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
  File "/nix/store/iyidscbmqgyb192gcj76fvmkp1bvnyhb-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/iyidscbmqgyb192gcj76fvmkp1bvnyhb-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
  File "<string>", line 7, in <module>
  File "/private/tmp/nix-build-python3.12-datalad-gooey-unstable-2024-02-20.drv-0/source/_datalad_buildsupport/setup.py", line 16, in <module>
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name 'DistutilsOptionError' from 'setuptools' (/nix/store/iyidscbmqgyb192gcj76fvmkp1bvnyhb-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
