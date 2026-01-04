From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.5.0 -> 3.9.2
Date: Sun, 04 Jan 2026 11:16:32 +0000
Message-ID: <476826.c3707991679@nixpkgs.nixlore.dev>
In-Reply-To: <476826@nixpkgs.nixlore.dev>
References: <476826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476826#issuecomment-3707991679
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current build failure do to `setuptools` not being found? This could be related to upstream switching to uv?
```
mealie> building '/nix/store/kic4nhb8sjkgjjlfhf8yxdpmna50jfb3-mealie-3.9.2.drv'
mealie> Sourcing python-remove-tests-dir-hook
mealie> Sourcing python-catch-conflicts-hook.sh
mealie> Sourcing python-remove-bin-bytecode-hook.sh
mealie> Sourcing pypa-build-hook
mealie> Using pypaBuildPhase
mealie> Sourcing python-runtime-deps-check-hook
mealie> Using pythonRuntimeDepsCheckHook
mealie> Sourcing pypa-install-hook
mealie> Using pypaInstallPhase
mealie> Sourcing python-imports-check-hook.sh
mealie> Using pythonImportsCheckPhase
mealie> Sourcing python-namespaces-hook
mealie> Sourcing python-catch-conflicts-hook.sh
mealie> Sourcing pytest-check-hook
mealie> Using pytestCheckPhase
mealie> Running phase: unpackPhase
mealie> unpacking source archive /nix/store/nwcanhqh41ziav6zlpp2a3i5mffp38if-source
mealie> source root is source
mealie> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
mealie> Running phase: patchPhase
mealie> Running phase: updateAutotoolsGnuConfigScriptsPhase
mealie> Running phase: configurePhase
mealie> no configure script, doing nothing
mealie> Running phase: buildPhase
mealie> Executing pypaBuildPhase
mealie> Creating a wheel...
mealie> pypa build flags: --no-isolation --outdir dist/ --wheel
mealie> * Getting build dependencies for wheel...
mealie> running egg_info
mealie> creating mealie.egg-info
mealie> writing mealie.egg-info/PKG-INFO
mealie> writing dependency_links to mealie.egg-info/dependency_links.txt
mealie> writing entry points to mealie.egg-info/entry_points.txt
mealie> writing requirements to mealie.egg-info/requires.txt
mealie> writing top-level names to mealie.egg-info/top_level.txt
mealie> writing manifest file 'mealie.egg-info/SOURCES.txt'
mealie> reading manifest file 'mealie.egg-info/SOURCES.txt'
mealie> adding license file 'LICENSE'
mealie> writing manifest file 'mealie.egg-info/SOURCES.txt'
mealie>
mealie> ERROR Missing dependencies:
mealie>         setuptools==80.9.0
```
