From: "wihanuys" <wihanuys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry: Cannot Build version 2.2.1
Date: Tue, 20 Jan 2026 09:40:49 +0000
Message-ID: <481899.c3771928863@nixpkgs.nixlore.dev>
In-Reply-To: <481899@nixpkgs.nixlore.dev>
References: <481899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481899#issuecomment-3771928863
X-GitHub-Login: wihanuys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added build logs for the specific store:

```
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/l5iwg8jrqm1l3s1zjyqnzsjpdmcvs3cs-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/vcs/git/test_system.py"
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
* Building wheel...
Successfully built poetry-2.2.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/poetry-2.2.1...OK
Repacking wheel as ./poetry-2.2.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
```
