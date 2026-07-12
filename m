From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: fix build on darwin
Date: Sun, 12 Jul 2026 05:04:39 +0000
Message-ID: <540940.c4950034314@nixpkgs.nixlore.dev>
In-Reply-To: <540940@nixpkgs.nixlore.dev>
References: <540940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540940#issuecomment-4950034314
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 540940`
Commit: [`f03ea24eb13ee4d647def42e799ed0644e4d7ca8`](https://github.com/NixOS/nixpkgs/commit/f03ea24eb13ee4d647def42e799ed0644e4d7ca8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f03ea24eb13ee4d647def42e799ed0644e4d7ca8..pull/540940/head))
Merge: [`b26be0ba2dab03ba5473577ae1aa25dae1282197`](https://github.com/NixOS/nixpkgs/commit/b26be0ba2dab03ba5473577ae1aa25dae1282197)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/29178935882

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 11 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- python313Packages.otter-grader
- python313Packages.otter-grader.dist
- python314Packages.otter-grader
- python314Packages.otter-grader.dist
- rstudio
- rstudioWrapper
- sage
- sageWithDoc

  :white_check_mark: 46 packages built:

- R
- R.man
- R.tex
- ark
- breseq
- git-unroll
- jupyter-all
- macaulay2
- ocamlPackages.ocaml-r
- ocamlPackages_latest.ocaml-r
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresqlPackages.plr (postgresql18Packages.plr)
- postgresql19Packages.plr
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.rchitect
- python313Packages.rchitect.dist
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-rinterface.dist
- python313Packages.rpy2-robjects
- python313Packages.rpy2-robjects.dist
- python313Packages.rpy2.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist
- python314Packages.rchitect
- python314Packages.rchitect.dist
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-rinterface.dist
- python314Packages.rpy2-robjects
- python314Packages.rpy2-robjects.dist
- python314Packages.rpy2.dist
- quarto
- radian
- radian.dist
- resorter
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---

Error logs: `aarch64-darwin`

python313Packages.otter-grader
<pre>    super().__init__(trait=trait, default_value=default_value, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_utils.py::test_get_variable_type - AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
========== 1 failed, 103 passed, 35 deselected, 3 warnings in 50.25s ===========
R callback write-console: Warning messages:

R callback write-console: 1:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Library’ contains no packages

R callback write-console: 2:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Library’ contains no packages
  </pre>

python314Packages.otter-grader
<pre>    super().__init__(trait=trait, default_value=default_value, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_utils.py::test_get_variable_type - AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
========== 1 failed, 103 passed, 35 deselected, 3 warnings in 44.57s ===========
R callback write-console: Warning messages:

R callback write-console: 1:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Library’ contains no packages

R callback write-console: 2:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Library’ contains no packages
  </pre>

rstudio
<pre>node_modules/rw/test/encode-object-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/encoding-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/wc-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/encode-string-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/encode-string-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/encode-object-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/write-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/cat-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/encoding-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/wc-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/write-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/run-tests: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/5vmd3cqj6skjajg0yj9jl8dsddwp0700-bash-5.3p9/bin/bash&quot;
node_modules/tree-kill/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/clipboard/.husky/pre-commit: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/5vmd3cqj6skjajg0yj9jl8dsddwp0700-bash-5.3p9/bin/sh&quot;
node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/@esbuild/openharmony-arm64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
node_modules/@esbuild/android-x64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/a89rnfd3px0fxmjwd8km471ypxirs1am-nodejs-24.18.0/bin/node&quot;
finished yarnConfigHook
/nix/build/nix-20125-19750762/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/ru_RU.aff&#x27;: File exists</pre>
