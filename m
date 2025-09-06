From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fasteners: 0.19 -> 0.20
Date: Sat, 06 Sep 2025 02:03:01 +0000
Message-ID: <440473.c3260202046@nixpkgs.nixlore.dev>
In-Reply-To: <440473@nixpkgs.nixlore.dev>
References: <440473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440473#issuecomment-3260202046
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440473`
Commit: `66ad20f4b4fe097d4a5ede1d555dda0c6c1829fc`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- portmod
- portmod.dist
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist

  :white_check_mark: 110 packages built:

- conan
- conan.dist
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- datatrove
- datatrove.dist
- deja-dup
- duplicity
- duplicity.dist
- duply
- jenkins-job-builder (python313Packages.jenkins-job-builder)
- jenkins-job-builder.dist (python313Packages.jenkins-job-builder.dist)
- maestral (python313Packages.maestral)
- maestral-gui
- maestral-gui.dist
- maestral.dist (python313Packages.maestral.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- picard
- picard.dist
- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.executor
- python312Packages.executor.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.fasteners
- python312Packages.fasteners.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.jenkins-job-builder
- python312Packages.jenkins-job-builder.dist
- python312Packages.maestral
- python312Packages.maestral.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.oslo-concurrency
- python312Packages.oslo-concurrency.dist
- python312Packages.osprofiler
- python312Packages.osprofiler.dist
- python312Packages.python-aodhclient
- python312Packages.python-aodhclient.dist
- python312Packages.python-magnumclient
- python312Packages.python-magnumclient.dist
- python312Packages.python-mistralclient
- python312Packages.python-mistralclient.dist
- python312Packages.python-neutronclient
- python312Packages.python-neutronclient.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python312Packages.python-troveclient
- python312Packages.python-troveclient.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python312Packages.sqlalchemy-file
- python312Packages.sqlalchemy-file.dist
- python312Packages.starlette-admin
- python312Packages.starlette-admin.dist
- python312Packages.tempest
- python312Packages.tempest.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.update-dotdee
- python312Packages.update-dotdee.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.fasteners
- python313Packages.fasteners.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.sqlalchemy-file
- python313Packages.sqlalchemy-file.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- python313Packages.tempest
- python313Packages.tempest.dist

---

Error logs: `x86_64-linux`

python312Packages.datalad-next
<pre>    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/fchziciizl7dmxlh4xdzqhfp0giklq6y-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 512, in run_setup
    super().run_setup(setup_script=setup_script)
  File &quot;/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
  File &quot;&lt;string&gt;&quot;, line 7, in &lt;module&gt;
  File &quot;/build/source/_datalad_buildsupport/setup.py&quot;, line 16, in &lt;module&gt;
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name &#x27;DistutilsOptionError&#x27; from &#x27;setuptools&#x27; (/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.datalad-next
<pre>  File &quot;/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 331, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 7, in &lt;module&gt;
  File &quot;/build/source/_datalad_buildsupport/setup.py&quot;, line 16, in &lt;module&gt;
    from setuptools import Command, DistutilsOptionError
ImportError: cannot import name &#x27;DistutilsOptionError&#x27; from &#x27;setuptools&#x27; (/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py)

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
