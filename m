From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] R updates
Date: Tue, 14 Jul 2026 23:18:07 +0000
Message-ID: <539315.c4974942672@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315#issuecomment-4974942672
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539315`
Commit: `5670f37295da230dcb9c47adfd90170cb180c92d`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 11 packages failed to build:

- jasp-desktop
- pyspread
- python313Packages.otter-grader
- python314Packages.otter-grader
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc
- yap

  :white_check_mark: 36 packages built:

- R
- ark
- breseq
- diffoscope
- git-unroll
- golden-cheetah-bin
- jetbrains.dataspell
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
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 10 packages failed to build:

- jasp-desktop
- pyspread
- python313Packages.otter-grader
- python314Packages.otter-grader
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sage
- sageWithDoc

  :white_check_mark: 35 packages built:

- R
- ark
- breseq
- diffoscope
- git-unroll
- jetbrains.dataspell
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
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---
### `aarch64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 6 packages failed to build:

- python313Packages.otter-grader
- python314Packages.otter-grader
- rstudio
- rstudioWrapper
- sage
- sageWithDoc

  :white_check_mark: 34 packages built:

- R
- ark
- breseq
- diffoscope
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
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---

Error logs: `x86_64-linux`

python313Packages.otter-grader
<pre>        &quot;&quot;&quot;
        assert get_variable_type(Foo()) == &quot;test.test_utils.Foo&quot;
&gt;       assert get_variable_type(pd.DataFrame()) == &quot;pandas.core.frame.DataFrame&quot;
E       AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
E
E         - pandas.core.frame.DataFrame
E         + pandas.DataFrame

test/test_utils.py:31: AssertionError
=============================== warnings summary ===============================
../../nix/store/vhpja1awn7ybb9qpba8iqj061z2lglin-python3.13-traitlets-5.14.3/lib/python3.13/site-packages/traitlets/traitlets.py:3615
../../nix/store/vhpja1awn7ybb9qpba8iqj061z2lglin-python3.13-traitlets-5.14.3/lib/python3.13/site-packages/traitlets/traitlets.py:3615
../../nix/store/vhpja1awn7ybb9qpba8iqj061z2lglin-python3.13-traitlets-5.14.3/lib/python3.13/site-packages/traitlets/traitlets.py:3615
  /nix/store/vhpja1awn7ybb9qpba8iqj061z2lglin-python3.13-traitlets-5.14.3/lib/python3.13/site-packages/traitlets/traitlets.py:3615: DeprecationWarning: Traits should be given as instances, not types (for example, `Int()`, not `Int`). Passing types is deprecated in traitlets 4.1.
    super().__init__(trait=trait, default_value=default_value, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_utils.py::test_get_variable_type - AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
===== 1 failed, 130 passed, 8 deselected, 3 warnings in 104.37s (0:01:44) ======</pre>

python314Packages.otter-grader
<pre>        &quot;&quot;&quot;
        assert get_variable_type(Foo()) == &quot;test.test_utils.Foo&quot;
&gt;       assert get_variable_type(pd.DataFrame()) == &quot;pandas.core.frame.DataFrame&quot;
E       AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
E
E         - pandas.core.frame.DataFrame
E         + pandas.DataFrame

test/test_utils.py:31: AssertionError
=============================== warnings summary ===============================
../../nix/store/6jh0shylgq5lhfm85pf0xz1grpccdl5x-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/traitlets.py:3615
../../nix/store/6jh0shylgq5lhfm85pf0xz1grpccdl5x-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/traitlets.py:3615
../../nix/store/6jh0shylgq5lhfm85pf0xz1grpccdl5x-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/traitlets.py:3615
  /nix/store/6jh0shylgq5lhfm85pf0xz1grpccdl5x-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/traitlets.py:3615: DeprecationWarning: Traits should be given as instances, not types (for example, `Int()`, not `Int`). Passing types is deprecated in traitlets 4.1.
    super().__init__(trait=trait, default_value=default_value, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_utils.py::test_get_variable_type - AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
===== 1 failed, 130 passed, 8 deselected, 3 warnings in 108.85s (0:01:48) ======</pre>

rstudio
<pre>node_modules/rw/test/encode-string-async: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/cat-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/encode-string-sync: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/rw/test/run-tests: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash&quot;
node_modules/tree-kill/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/rc/cli.js: interpreter directive changed from &quot;#! /usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/vscode-languageclient/lib/node/terminateProcess.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash&quot;
node_modules/dotignore/bin/ignored: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/pinyin/bin/pinyin: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/clipboard/.husky/pre-commit: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh&quot;
node_modules/touch/bin/nodetouch.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/vscode-languageserver/bin/installServerIntoExtension: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/@esbuild-kit/core-utils/node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/@esbuild-kit/core-utils/node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/vite-plugin-top-level-await/node_modules/uuid/dist/bin/uuid: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/esprima/bin/esvalidate.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/esprima/bin/esparse.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/ru_RU.aff&#x27;: File exists</pre>

rstudio-server
<pre>node_modules/ts-node/dist/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/ts-node/dist/bin-script-deprecated.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/ts-node/dist/bin-esm.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/which/bin/node-which: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/eslint/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/eslint/bin/eslint.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/transliteration/dist/bin/slugify: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/transliteration/dist/bin/transliterate: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/tsup/node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/tsup/node_modules/@esbuild/android-x64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/tsup/node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/tsup/dist/cli-default.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/tsup/dist/cli-node.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/esbuild-windows-32/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/vscode-languageclient/lib/node/terminateProcess.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash&quot;
node_modules/espree/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/ru_RU.aff&#x27;: File exists</pre>

yap
<pre>make[2]: *** [packages/real/CMakeFiles/YAPR.dir/build.make:79: packages/real/CMakeFiles/YAPR.dir/real.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1464: packages/real/CMakeFiles/YAPR.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
/build/source/CXX/yapi.cpp: In member function &#x27;Term YAPEngine::fun(Term)&#x27;:
/build/source/CXX/yapi.cpp:796:17: warning: array subscript 0 is outside array bounds of &#x27;Term [0]&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Warray-bounds-Warray-bounds=8;;]
  796 |     HR[2] = ts[1];
      |             ~~~~^
cc1plus: note: source object is likely at address zero
[ 95%] Building C object packages/myddas/CMakeFiles/YAPmyddas.dir/myddas_statistics.c.o
[ 95%] Built target YAPMatrix
[ 96%] Building C object packages/myddas/CMakeFiles/YAPmyddas.dir/myddas_top_level.c.o
[ 96%] Building C object packages/myddas/CMakeFiles/YAPmyddas.dir/myddas_util.c.o
[ 96%] Built target RAPTOR2
[ 97%] Linking CXX shared library libYAP++.so
[ 98%] Linking C shared library libYAPmyddas.so
[ 98%] Built target YAPmyddas
[ 98%] Built target YAP++
[ 98%] Linking C shared library itries.so
[ 98%] Built target itries
make: *** [Makefile:156: all] Error 2</pre>

---

Error logs: `aarch64-linux`

python313Packages.otter-grader
<pre>        &quot;&quot;&quot;
        assert get_variable_type(Foo()) == &quot;test.test_utils.Foo&quot;
&gt;       assert get_variable_type(pd.DataFrame()) == &quot;pandas.core.frame.DataFrame&quot;
E       AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
E
E         - pandas.core.frame.DataFrame
E         + pandas.DataFrame

test/test_utils.py:31: AssertionError
=============================== warnings summary ===============================
../../nix/store/gvqk5gf9mzh5imdy5b659j4saw12kdqy-python3.13-traitlets-5.14.3/lib/python3.13/site-packages/traitlets/traitlets.py:3615
../../nix/store/gvqk5gf9mzh5imdy5b659j4saw12kdqy-python3.13-traitlets-5.14.3/lib/python3.13/site-packages/traitlets/traitlets.py:3615
../../nix/store/gvqk5gf9mzh5imdy5b659j4saw12kdqy-python3.13-traitlets-5.14.3/lib/python3.13/site-packages/traitlets/traitlets.py:3615
  /nix/store/gvqk5gf9mzh5imdy5b659j4saw12kdqy-python3.13-traitlets-5.14.3/lib/python3.13/site-packages/traitlets/traitlets.py:3615: DeprecationWarning: Traits should be given as instances, not types (for example, `Int()`, not `Int`). Passing types is deprecated in traitlets 4.1.
    super().__init__(trait=trait, default_value=default_value, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_utils.py::test_get_variable_type - AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
===== 1 failed, 130 passed, 8 deselected, 3 warnings in 134.30s (0:02:14) ======</pre>

python314Packages.otter-grader
<pre>        &quot;&quot;&quot;
        assert get_variable_type(Foo()) == &quot;test.test_utils.Foo&quot;
&gt;       assert get_variable_type(pd.DataFrame()) == &quot;pandas.core.frame.DataFrame&quot;
E       AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
E
E         - pandas.core.frame.DataFrame
E         + pandas.DataFrame

test/test_utils.py:31: AssertionError
=============================== warnings summary ===============================
../../nix/store/91hy7xciw6c0abkxmwz7wzkkl4j3gdw5-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/traitlets.py:3615
../../nix/store/91hy7xciw6c0abkxmwz7wzkkl4j3gdw5-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/traitlets.py:3615
../../nix/store/91hy7xciw6c0abkxmwz7wzkkl4j3gdw5-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/traitlets.py:3615
  /nix/store/91hy7xciw6c0abkxmwz7wzkkl4j3gdw5-python3.14-traitlets-5.14.3/lib/python3.14/site-packages/traitlets/traitlets.py:3615: DeprecationWarning: Traits should be given as instances, not types (for example, `Int()`, not `Int`). Passing types is deprecated in traitlets 4.1.
    super().__init__(trait=trait, default_value=default_value, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_utils.py::test_get_variable_type - AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
===== 1 failed, 130 passed, 8 deselected, 3 warnings in 140.50s (0:02:20) ======</pre>

rstudio
<pre>node_modules/vscode-languageclient/lib/node/terminateProcess.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/4qcjnnczmmavc5sx4fci6299bg8iiz85-bash-5.3p9/bin/bash&quot;
node_modules/@esbuild-kit/core-utils/node_modules/esbuild/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/@esbuild-kit/core-utils/node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/c8/bin/c8.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/espree/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/eslint/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/eslint/bin/eslint.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/@esbuild/android-x64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/@esbuild/openharmony-arm64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/tape/example/static/build.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/4qcjnnczmmavc5sx4fci6299bg8iiz85-bash-5.3p9/bin/bash&quot;
node_modules/tape/bin/tape: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/tape/node_modules/resolve/bin/resolve: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/optimist/test/_/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/postcss/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/JSONStream/bin.js: interpreter directive changed from &quot;#! /usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/ru_RU.aff&#x27;: File exists</pre>

rstudio-server
<pre>node_modules/vite/node_modules/@esbuild/android-arm/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/vscode-languageclient/lib/node/terminateProcess.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/4qcjnnczmmavc5sx4fci6299bg8iiz85-bash-5.3p9/bin/bash&quot;
node_modules/eslint/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/eslint/bin/eslint.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/acorn-jsx/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from &quot;#! /usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/esbuild-android-64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/espree/node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/postcss/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/eslint-config-prettier/bin/cli.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/simple-update-notifier/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/concurrently/dist/bin/concurrently.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/markdown-it/bin/markdown-it.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
node_modules/@swc/helpers/scripts/generator.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/4qcjnnczmmavc5sx4fci6299bg8iiz85-bash-5.3p9/bin/bash&quot;
node_modules/@swc/helpers/scripts/gen.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/4qcjnnczmmavc5sx4fci6299bg8iiz85-bash-5.3p9/bin/bash&quot;
node_modules/nopt/bin/nopt.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/hm4961d6ch378n458i7iph6d4mbfsm7w-nodejs-24.18.0/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/ru_RU.aff&#x27;: File exists</pre>

---

Error logs: `aarch64-darwin`

python313Packages.otter-grader
<pre>    super().__init__(trait=trait, default_value=default_value, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_utils.py::test_get_variable_type - AssertionError: assert &#x27;pandas.DataFrame&#x27; == &#x27;pandas.core.frame.DataFrame&#x27;
========== 1 failed, 103 passed, 35 deselected, 3 warnings in 14.44s ===========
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
========== 1 failed, 103 passed, 35 deselected, 3 warnings in 13.14s ===========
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
/nix/var/nix/builds/nix-88998-3134951752/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/ru_RU.aff&#x27;: File exists</pre>
