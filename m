From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pip: unvendor dependencies
Date: Wed, 25 Nov 2026 17:06:56 +0000
Message-ID: <580509.c7169026805@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509#issuecomment-7169026805
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580509 --package lief --package lief.tests --package python3Packages.pep517 --package mercurial --package python3Packages.pip.tests --package mercurial.tests --package python3Packages.pip`
Commit: `9db53d1df76537730999e1d2ad5b5dd2acf3d3e1`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- mercurial.tests.mercurial-tests
- python3Packages.pip.tests.pytest

  ✅ 3 tests built:

- mercurial.tests.withExtensions
- lief.tests.pkg-config
- python3Packages.pip.tests.pip-tools

  ✅ 4 packages built:

- lief
- python3Packages.pep517
- mercurial
- python3Packages.pip

---

mercurial.tests.mercurial-tests
<pre>./contrib/catapipe.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./contrib/import-checker.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./contrib/cleanup-pipeline.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/bash&quot;
./contrib/packaging/buildrpm: interpreter directive changed from &quot;#!/bin/bash -e&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/bash -e&quot;
./contrib/packaging/hg-docker: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./contrib/packaging/build-macos-wheels.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/sh&quot;
./contrib/packaging/build-linux-wheels.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/bash&quot;
./contrib/packaging/dockerrpm: interpreter directive changed from &quot;#!/bin/bash -e&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/bash -e&quot;
./contrib/packaging/builddeb: interpreter directive changed from &quot;#!/bin/sh -e&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/sh -e&quot;
./contrib/packaging/packaging.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./contrib/packaging/dockerdeb: interpreter directive changed from &quot;#!/bin/bash -eu&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/bash -eu&quot;
./contrib/packaging/debian/rules: interpreter directive changed from &quot;#!/usr/bin/make -f&quot; to &quot;/nix/store/y8g4z93zd3k0aiih41d3ixzixf23zlm2-gnumake-4.4.1/bin/make -f&quot;
./contrib/hg-ssh: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./contrib/automation/automation.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./contrib/docker/pytype/recipe.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/bash&quot;
./contrib/import-lab-tree-color.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/sh&quot;
./contrib/setup-dev-tool.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/sh&quot;
./contrib/undumprevlog: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./hgeditor: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/sh&quot;
substituteStream() in derivation mercurial-tests: ERROR: pattern distutils doesn&#x27;t match anything in file &#x27;tests/hghave.py&#x27;</pre>

python3Packages.pip.tests.pytest
<pre>no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestCheckPhase&quot;}
Executing pytestCheckPhase
pytest flags: -m pytest
ERROR: usage: python -m pytest [options] [file_or_dir] [file_or_dir] [...]
python -m pytest: error: unrecognized arguments: --disable-socket --allow-unix-socket --allow-hosts=localhost
  inifile: /build/source/pyproject.toml
  rootdir: /build/source
</pre>
