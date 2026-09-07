From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: exegol4
Date: Mon, 07 Sep 2026 20:34:45 +0000
Message-ID: <561021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561021
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Try to build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343722747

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
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/9mfqjzh0crrj17h6fg1hhxar58967z64-exegol-4.3.11.tar.gz
source root is exegol-4.3.11
setting SOURCE_DATE_EPOCH to timestamp 1744217923 of file "exegol-4.3.11/pyproject.toml"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting PDM_BUILD_SCM_VERSION to 4.3.11
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
 - Adding .pdm-build/exegol-4.3.11.dist-info/METADATA -> exegol-4.3.11.dist-info/METADATA
 - Adding .pdm-build/exegol-4.3.11.dist-info/WHEEL -> exegol-4.3.11.dist-info/WHEEL
 - Adding .pdm-build/exegol-4.3.11.dist-info/entry_points.txt -> exegol-4.3.11.dist-info/entry_points.txt
 - Adding .pdm-build/exegol-4.3.11.dist-info/licenses/LICENSE -> exegol-4.3.11.dist-info/licenses/LICENSE
 - Adding exegol/__init__.py -> exegol/__init__.py
 - Adding exegol/__main__.py -> exegol/__main__.py
 - Adding exegol/config/ConstantConfig.py -> exegol/config/ConstantConfig.py
 - Adding exegol/config/DataCache.py -> exegol/config/DataCache.py
 - Adding exegol/config/EnvInfo.py -> exegol/config/EnvInfo.py
 - Adding exegol/config/UserConfig.py -> exegol/config/UserConfig.py
 - Adding exegol/config/__init__.py -> exegol/config/__init__.py
 - Adding exegol/console/ConsoleFormat.py -> exegol/console/ConsoleFormat.py
 - Adding exegol/console/ExegolProgress.py -> exegol/console/ExegolProgress.py
 - Adding exegol/console/ExegolPrompt.py -> exegol/console/ExegolPrompt.py
 - Adding exegol/console/LayerTextColumn.py -> exegol/console/LayerTextColumn.py
 - Adding exegol/console/MetaGitProgress.py -> exegol/console/MetaGitProgress.py
 - Adding exegol/console/TUI.py -> exegol/console/TUI.py
 - Adding exegol/console/__init__.py -> exegol/console/__init__.py
 - Adding exegol/console/cli/ExegolCompleter.py -> exegol/console/cli/ExegolCompleter.py
 - Adding exegol/console/cli/ParametersManager.py -> exegol/console/cli/ParametersManager.py
 - Adding exegol/console/cli/__init__.py -> exegol/console/cli/__init__.py
 - Adding exegol/console/cli/actions/Command.py -> exegol/console/cli/actions/Command.py
 - Adding exegol/console/cli/actions/ExegolParameters.py -> exegol/console/cli/actions/ExegolParameters.py
 - Adding exegol/console/cli/actions/GenericParameters.py -> exegol/console/cli/actions/GenericParameters.py
 - Adding exegol/console/cli/actions/__init__.py -> exegol/console/cli/actions/__init__.py
 - Adding exegol/exceptions/ExegolExceptions.py -> exegol/exceptions/ExegolExceptions.py
 - Adding exegol/exceptions/__init__.py -> exegol/exceptions/__init__.py
 - Adding exegol/manager/ExegolController.py -> exegol/manager/ExegolController.py
 - Adding exegol/manager/ExegolManager.py -> exegol/manager/ExegolManager.py
 - Adding exegol/manager/UpdateManager.py -> exegol/manager/UpdateManager.py
 - Adding exegol/manager/__init__.py -> exegol/manager/__init__.py
 - Adding exegol/model/CacheModels.py -> exegol/model/CacheModels.py
 - Adding exegol/model/ContainerConfig.py -> exegol/model/ContainerConfig.py
 - Adding exegol/model/ExegolContainer.py -> exegol/model/ExegolContainer.py
 - Adding exegol/model/ExegolContainerTemplate.py -> exegol/model/ExegolContainerTemplate.py
 - Adding exegol/model/ExegolImage.py -> exegol/model/ExegolImage.py
 - Adding exegol/model/ExegolModules.py -> exegol/model/ExegolModules.py
 - Adding exegol/model/MetaImages.py -> exegol/model/MetaImages.py
 - Adding exegol/model/SelectableInterface.py -> exegol/model/SelectableInterface.py
 - Adding exegol/model/__init__.py -> exegol/model/__init__.py
 - Adding exegol/utils/ContainerLogStream.py -> exegol/utils/ContainerLogStream.py
 - Adding exegol/utils/DataFileUtils.py -> exegol/utils/DataFileUtils.py
 - Adding exegol/utils/DockerUtils.py -> exegol/utils/DockerUtils.py
 - Adding exegol/utils/ExeLog.py -> exegol/utils/ExeLog.py
 - Adding exegol/utils/FsUtils.py -> exegol/utils/FsUtils.py
 - Adding exegol/utils/GitUtils.py -> exegol/utils/GitUtils.py
 - Adding exegol/utils/GuiUtils.py -> exegol/utils/GuiUtils.py
 - Adding exegol/utils/MetaSingleton.py -> exegol/utils/MetaSingleton.py
 - Adding exegol/utils/WebUtils.py -> exegol/utils/WebUtils.py
 - Adding exegol/utils/__init__.py -> exegol/utils/__init__.py
 - Adding exegol/utils/argParse.py -> exegol/utils/argParse.py
 - Adding exegol/utils/imgsync/ImageScriptSync.py -> exegol/utils/imgsync/ImageScriptSync.py
 - Adding exegol/utils/imgsync/__init__.py -> exegol/utils/imgsync/__init__.py
 - Adding exegol/utils/imgsync/entrypoint.sh -> exegol/utils/imgsync/entrypoint.sh
 - Adding exegol/utils/imgsync/spawn.sh -> exegol/utils/imgsync/spawn.sh
 - Adding exegol-4.3.11.dist-info/RECORD -> exegol-4.3.11.dist-info/RECORD
[1m[92mSuccessfully built [4mexegol-4.3.11-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
/build/exegol-4.3.11/dist /build/exegol-4.3.11
Unpacking to: unpacked/exegol-4.3.11...OK
Repacking wheel as ./exegol-4.3.11-py3-none-any.whl...OK
/build/exegol-4.3.11
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for exegol-4.3.11-py3-none-any.whl
  - docker~=7.1.0 not satisfied by version 7.2.0
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.49, NixOS, 26.11 (Zokor), 26.11.20260905.c043004`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/igrbwnqkyn9z88d3kvwhgfrwh6firl0w-source`

### Notify maintainers

@0b11stan @charB66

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
GitHub: https://github.com/NixOS/nixpkgs/issues/561021
