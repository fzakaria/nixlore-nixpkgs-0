From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pip: unvendor dependencies
Date: Wed, 25 Nov 2026 17:13:26 +0000
Message-ID: <580509.c7169188284@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509#issuecomment-7169188284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580509 --package mercurial.tests --package python3Packages.pip --package python3Packages.pip.tests --package mercurial --package lief --package lief.tests --package python3Packages.pep517`
Commit: `d58aea83ee22a2e5086800444db15d3c2351777e`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- mercurial.tests.mercurial-tests
- python3Packages.pip
- python3Packages.pip.tests.pip-tools
- python3Packages.pip.tests.pytest

  :white_check_mark: 5 packages built:

- lief
- lief.tests.pkg-config
- mercurial
- mercurial.tests.withExtensions
- python3Packages.pep517

---

mercurial.tests.mercurial-tests
<pre>./tests/md5sum.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/f: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/readlink.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/check-perf-code.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/test-status-inprocess.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/fsmonitor-run-tests.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/test-remotefilelog-histpack.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/test-remotefilelog-datapack.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/hghave: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/dumbhttp.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/run-tests.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/test-filelog.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/bundles/test-revlog-diff-relative-to-nullrev.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/bash&quot;
./tests/bundles/rename.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/sh&quot;
./tests/bundles/remote.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/bash&quot;
./tests/bundles/rebase.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/bash&quot;
./tests/filterpyflakes.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
./tests/check-gendoc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f6sxpy00xrlaszirn4fak3k0pl6rbwdx-bash-5.3p20/bin/sh&quot;
./tests/tinyproxy.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/bin/python3&quot;
substituteStream() in derivation mercurial-tests: ERROR: pattern distutils doesn&#x27;t match anything in file &#x27;tests/hghave.py&#x27;</pre>
