From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `mercurial.tests.mercurial-tests`
Date: Thu, 12 Feb 2026 22:51:09 +0000
Message-ID: <489951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489951
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```
$ git checkout e57b16a6fd  # nixpkgs master 2026-02-12
$ nix-build -A mercurial.tests.mercurial-tests
...
substituteStream() in derivation mercurial-tests: ERROR: pattern distutils doesn't match anything in file 'tests/hghave.py'
error: builder for '/nix/store/vvzijwkc0kvdr7f1bf2scsxhifwpfshl-mercurial-tests.drv' failed with exit code 1;
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
building '/nix/store/zg5lmgb4408052w6bnyvjs9na8hxr80w-mercurial-tests.drv'...
unpacking source archive /nix/store/rnx1jzs2m75vr5zb50qryhb1r7hshxas-mercurial-7.1.tar.gz
source root is mercurial-7.1
setting SOURCE_DATE_EPOCH to timestamp 1754324731 of file "mercurial-7.1/setup.cfg"
patching script interpreter paths in .
./contrib/adjust-pytype-cache.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./contrib/automation/automation.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/build-one-linux-wheel.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./contrib/byteify-strings.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/catapipe.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/check-code.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/check-commit: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/check-config.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/check-pytype.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./contrib/cleanup-pipeline.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./contrib/debugcmdserver.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/docker/pytype/recipe.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./contrib/dumprevlog: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/editmerge: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./contrib/hg-ssh: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/hgweb.fcgi: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/import-checker.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/import-lab-tree-color.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./contrib/packaging/build-linux-wheels.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./contrib/packaging/build-macos-wheels.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./contrib/packaging/builddeb: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh -e"
./contrib/packaging/buildrpm: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash -e"
./contrib/packaging/debian/rules: interpreter directive changed from "#!/usr/bin/make -f" to "/nix/store/vbah5c4rzy1q1hbqhginyxjhj8d4dj8j-gnumake-4.4.1/bin/make -f"
./contrib/packaging/dockerdeb: interpreter directive changed from "#!/bin/bash -eu" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash -eu"
./contrib/packaging/dockerrpm: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash -e"
./contrib/packaging/hg-docker: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/packaging/packaging.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/perf-utils/compare-discovery-case: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/perf-utils/discovery-helper.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./contrib/perf-utils/perf-revlog-write-plot.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/perf-utils/search-discovery-case: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/phab-clean.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/phab-refresh-stack.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./contrib/python-zstandard/setup.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/revsetbenchmarks.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./contrib/setup-dev-tool.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./contrib/tcsh_completion_build.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./contrib/undumprevlog: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./doc/check-seclevel.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./doc/docchecker: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./doc/gendoc.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./doc/runrst: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./hg: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./hgeditor: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./hgweb.cgi: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./i18n/check-translation.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./i18n/hggettext: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./i18n/posplit: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/artifacts/scripts/generate-churning-bundle.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/bundles/rebase.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./tests/bundles/remote.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./tests/bundles/rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/bundles/test-revlog-diff-relative-to-nullrev.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./tests/check-gendoc: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/check-perf-code.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/dumbhttp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/dummysmtpd.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/dummyssh: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/f: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/filterpyflakes.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/filtertraceback.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/fsmonitor-run-tests.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/get-with-headers.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/hghave: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/killdaemons.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/ls-l.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/md5sum.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/pdiff: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/printenv.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/readlink.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/revlog-formatv0.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/run-tests.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/seq.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/sha256line.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/svn/svndump-branches.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/svn/svndump-empty.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/svn/svndump-encoding.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/svn/svndump-move.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/svn/svndump-replace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/svn/svndump-startrev.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/svn/svndump-tags.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/svn-safe-append.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/test-filelog.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/test-remotefilelog-datapack.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/test-remotefilelog-histpack.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/test-status-inprocess.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/test-stdio.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/testlib/exchange-obsmarker-util.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/testlib/sigpipe-remote.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/testlib/sigpipe-worker.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
./tests/testlib/wait-on-file: interpreter directive changed from "#!/bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
./tests/tinyproxy.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3"
substituteStream() in derivation mercurial-tests: ERROR: pattern distutils doesn't match anything in file 'tests/hghave.py'

error: builder for '/nix/store/zg5lmgb4408052w6bnyvjs9na8hxr80w-mercurial-tests.drv' failed with exit code 1;
```
### Additional context

mercurial itself builds, but both `mercurial.tests` and `mercurialFull.tests` do not.

hydra seems to either only build the package and not the tests, or its last run was from too long ago to repro: <https://hydra.nixos.org/job/nixpkgs/unstable/mercurialFull.x86_64-linux>

### System metadata
```
NIX_PATH=nixpkgs=. nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/colin/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/etc/profiles/per-user/colin/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/kcf9khza3sidnaiccxzcxz5vw5n4jjsx-lix-2.94.0/share`
 - nixpkgs: `/home/colin/nixpkgs`
```
### Notify maintainers

@lukegb @pacien @techknowlogick

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489951
