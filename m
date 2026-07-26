From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixos/firewalld
Date: Sun, 26 Jul 2026 15:47:13 +0000
Message-ID: <545992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545992
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`services.firewalld` failed to built

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ayfj1g2ljn2q0s30l3s9ly34y8pm2xfl-nftables-1.1.6.tar.xz
source root is nftables-1.1.6/py
setting SOURCE_DATE_EPOCH to timestamp 1764937077 of file "nftables-1.1.6/py/src/schema.json"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/xv8alksljvbyk0mrbf9xvl16ygx27ajn-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: Setupto>
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v2 (GPLv2)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating nftables.egg-info
writing nftables.egg-info/PKG-INFO
writing dependency_links to nftables.egg-info/dependency_links.txt
writing top-level names to nftables.egg-info/top_level.txt
writing manifest file 'nftables.egg-info/SOURCES.txt'
reading manifest file 'nftables.egg-info/SOURCES.txt'
writing manifest file 'nftables.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/xv8alksljvbyk0mrbf9xvl16ygx27ajn-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: Setupto>
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v2 (GPLv2)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/nftables
copying src/__init__.py -> build/lib/nftables
copying src/nftables.py -> build/lib/nftables
copying src/schema.json -> build/lib/nftables
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/nftables
copying build/lib/nftables/__init__.py -> build/bdist.linux-x86_64/wheel/./nftables
copying build/lib/nftables/nftables.py -> build/bdist.linux-x86_64/wheel/./nftables
copying build/lib/nftables/schema.json -> build/bdist.linux-x86_64/wheel/./nftables
running install_egg_info
running egg_info
writing nftables.egg-info/PKG-INFO
writing dependency_links to nftables.egg-info/dependency_links.txt
writing top-level names to nftables.egg-info/top_level.txt
reading manifest file 'nftables.egg-info/SOURCES.txt'
writing manifest file 'nftables.egg-info/SOURCES.txt'
Copying nftables.egg-info to build/bdist.linux-x86_64/wheel/./nftables-0.1-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/nftables-0.1.dist-info/WHEEL
creating '/build/nftables-1.1.6/py/dist/.tmp-3wxaa2zj/nftables-0.1-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'nftables/__init__.py'
adding 'nftables/nftables.py'
adding 'nftables/schema.json'
adding 'nftables-0.1.dist-info/METADATA'
adding 'nftables-0.1.dist-info/WHEEL'
adding 'nftables-0.1.dist-info/top_level.txt'
adding 'nftables-0.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built nftables-0.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nftables-0.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed nftables-0.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/k6f5cwakfqqdm25lykzhf6s5d4a65ng2-python3.14-nftables-1.1.6
checking for references to /build/ in /nix/store/k6f5cwakfqqdm25lykzhf6s5d4a65ng2-python3.14-nftables-1.1.6...
patching script interpreter paths in /nix/store/k6f5cwakfqqdm25lykzhf6s5d4a65ng2-python3.14-nftables-1.1.6
stripping (with command strip and flags -S -p) in  /nix/store/k6f5cwakfqqdm25lykzhf6s5d4a65ng2-python3.14-nftables-1.1.6/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/138kpc9mspdn1s2w25a9xj1jiv9k519q-python3.14-nftables-1.1.6-dist
checking for references to /build/ in /nix/store/138kpc9mspdn1s2w25a9xj1jiv9k519q-python3.14-nftables-1.1.6-dist...
patching script interpreter paths in /nix/store/138kpc9mspdn1s2w25a9xj1jiv9k519q-python3.14-nftables-1.1.6-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nftables
Running phase: pythonMetadataCheckPhase
@nix { "action": "setPhase", "phase": "pythonMetadataCheckPhase" }
Executing pythonMetadataCheckPhase
The 'nftables' derivation has version '1.1.6' but .dist-info/METADATA specifies version '0.1'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```

### Additional context

_No response_

### System metadata

```Sh
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260715.753cc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.1`
 - nixpkgs: `/nix/store/7hlsbdxjq2mgczhlipabzn52sarzx0yd-source`
```

### Notify maintainers

@Prince213 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545992
