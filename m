From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygit2: 1.18.1 -> 1.18.2
Date: Tue, 02 Sep 2025 19:00:34 +0000
Message-ID: <439621.c3246463316@nixpkgs.nixlore.dev>
In-Reply-To: <439621@nixpkgs.nixlore.dev>
References: <439621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439621#issuecomment-3246463316
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439621`
Commit: `cb547e8450e088d485dd2dfab43b891946f686bd`

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.notobuilder
- python312Packages.notobuilder.dist
- python312Packages.powerline
- python312Packages.powerline.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.notobuilder
- python313Packages.notobuilder.dist
- snapcraft
- snapcraft.dist

  :white_check_mark: 54 packages built:

- charmcraft
- charmcraft.dist
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- gitless
- gitless.dist
- jetbrains-mono
- mercurialFull
- nix-playground
- nix-playground.dist
- python312Packages.craft-application
- python312Packages.craft-application.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.gftools
- python312Packages.gftools.dist
- python312Packages.git-annex-adapter
- python312Packages.git-annex-adapter.dist
- python312Packages.gto
- python312Packages.gto.dist
- python312Packages.pygit2
- python312Packages.pygit2.dist
- python312Packages.scmrepo
- python312Packages.scmrepo.dist
- python313Packages.craft-application
- python313Packages.craft-application.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gftools
- python313Packages.gftools.dist
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist
- python313Packages.gto
- python313Packages.gto.dist
- python313Packages.pygit2
- python313Packages.pygit2.dist
- python313Packages.scmrepo
- python313Packages.scmrepo.dist
- rockcraft
- rockcraft.dist
- tartufo
- tartufo.dist
- turtle
- turtle.dist

---

Error logs: `aarch64-linux`

python312Packages.notobuilder
<pre>    maybe_version = _get_version(config, force_write_version_files=True)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wm34s4nq4n2rr6nwplldx09lmdhrrkxg-python3.12-setuptools-scm-9.0.1/lib/python3.12/site-packages/setuptools_scm/_get_version_impl.py&quot;, line 105, in _get_version
    parsed_version = parse_version(config)
                     ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wm34s4nq4n2rr6nwplldx09lmdhrrkxg-python3.12-setuptools-scm-9.0.1/lib/python3.12/site-packages/setuptools_scm/_get_version_impl.py&quot;, line 62, in parse_version
    _read_pretended_version_for(config)
  File &quot;/nix/store/wm34s4nq4n2rr6nwplldx09lmdhrrkxg-python3.12-setuptools-scm-9.0.1/lib/python3.12/site-packages/setuptools_scm/_overrides.py&quot;, line 291, in _read_pretended_version_for
    return version.meta(tag=pretended, preformatted=True, config=config)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wm34s4nq4n2rr6nwplldx09lmdhrrkxg-python3.12-setuptools-scm-9.0.1/lib/python3.12/site-packages/setuptools_scm/version.py&quot;, line 261, in meta
    parsed_version = _v.NonNormalizedVersion(tag)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wm34s4nq4n2rr6nwplldx09lmdhrrkxg-python3.12-setuptools-scm-9.0.1/lib/python3.12/site-packages/setuptools_scm/_version_cls.py&quot;, line 33, in __init__
    super().__init__(version)
  File &quot;/nix/store/w97abmiwp6g0is31xzb582jjs97jk42m-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/version.py&quot;, line 202, in __init__
    raise InvalidVersion(f&quot;Invalid version: {version!r}&quot;)
packaging.version.InvalidVersion: Invalid version: &#x27;0-unstable-2025-05-20&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.notobuilder
<pre>  File &quot;/nix/store/q2ar7bbm1faahagqvz2ylis1ysf34xd9-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_integration/setuptools.py&quot;, line 74, in _assign_version
    maybe_version = _get_version(config, force_write_version_files=True)
  File &quot;/nix/store/q2ar7bbm1faahagqvz2ylis1ysf34xd9-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_get_version_impl.py&quot;, line 105, in _get_version
    parsed_version = parse_version(config)
  File &quot;/nix/store/q2ar7bbm1faahagqvz2ylis1ysf34xd9-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_get_version_impl.py&quot;, line 62, in parse_version
    _read_pretended_version_for(config)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/q2ar7bbm1faahagqvz2ylis1ysf34xd9-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_overrides.py&quot;, line 291, in _read_pretended_version_for
    return version.meta(tag=pretended, preformatted=True, config=config)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/q2ar7bbm1faahagqvz2ylis1ysf34xd9-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/version.py&quot;, line 261, in meta
    parsed_version = _v.NonNormalizedVersion(tag)
  File &quot;/nix/store/q2ar7bbm1faahagqvz2ylis1ysf34xd9-python3.13-setuptools-scm-9.0.1/lib/python3.13/site-packages/setuptools_scm/_version_cls.py&quot;, line 33, in __init__
    super().__init__(version)
    ~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/mybhw3qab3w8b51a1pd04xhrrn2lm3x9-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py&quot;, line 202, in __init__
    raise InvalidVersion(f&quot;Invalid version: {version!r}&quot;)
packaging.version.InvalidVersion: Invalid version: &#x27;0-unstable-2025-05-20&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

snapcraft
<pre>adding &#x27;snapcraft_legacy/storeapi/v2/whoami.py&#x27;
adding &#x27;snapcraft_legacy/yaml_utils/__init__.py&#x27;
adding &#x27;snapcraft_legacy/yaml_utils/errors.py&#x27;
adding &#x27;snapcraft-8.10.2.dist-info/METADATA&#x27;
adding &#x27;snapcraft-8.10.2.dist-info/WHEEL&#x27;
adding &#x27;snapcraft-8.10.2.dist-info/entry_points.txt&#x27;
adding &#x27;snapcraft-8.10.2.dist-info/top_level.txt&#x27;
adding &#x27;snapcraft-8.10.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built snapcraft-8.10.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/snapcraft-8.10.2...OK
Repacking wheel as ./snapcraft-8.10.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for snapcraft-8.10.2-py3-none-any.whl
  - setuptools&lt;80.9.0,&gt;=69.0 not satisfied by version 80.9.0.post0</pre>
