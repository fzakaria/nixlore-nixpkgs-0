From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.m2crypto : 0.45.1 -> 0.46.2 (python 3.14 support)
Date: Wed, 14 Jan 2026 22:05:31 +0000
Message-ID: <478186.c3751923059@nixpkgs.nixlore.dev>
In-Reply-To: <478186@nixpkgs.nixlore.dev>
References: <478186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478186#issuecomment-3751923059
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478186`
Commit: `7a56d3e42b1e16cf86325bf2a0a8a660d22540ea`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist

  :white_check_mark: 17 packages built:

- dnsviz
- dnsviz.dist
- hash-slinger
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.debianbts
- python313Packages.debianbts.dist
- python313Packages.m2crypto
- python313Packages.m2crypto.dist
- python313Packages.pysimplesoap
- python313Packages.pysimplesoap.dist
- python314Packages.debianbts
- python314Packages.debianbts.dist
- python314Packages.m2crypto
- python314Packages.m2crypto.dist
- python314Packages.pysimplesoap
- python314Packages.pysimplesoap.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist

  :white_check_mark: 17 packages built:

- dnsviz
- dnsviz.dist
- hash-slinger
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.debianbts
- python313Packages.debianbts.dist
- python313Packages.m2crypto
- python313Packages.m2crypto.dist
- python313Packages.pysimplesoap
- python313Packages.pysimplesoap.dist
- python314Packages.debianbts
- python314Packages.debianbts.dist
- python314Packages.m2crypto
- python314Packages.m2crypto.dist
- python314Packages.pysimplesoap
- python314Packages.pysimplesoap.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist

  :white_check_mark: 14 packages built:

- dnsviz
- dnsviz.dist
- python313Packages.debianbts
- python313Packages.debianbts.dist
- python313Packages.m2crypto
- python313Packages.m2crypto.dist
- python313Packages.pysimplesoap
- python313Packages.pysimplesoap.dist
- python314Packages.debianbts
- python314Packages.debianbts.dist
- python314Packages.m2crypto
- python314Packages.m2crypto.dist
- python314Packages.pysimplesoap
- python314Packages.pysimplesoap.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist

  :white_check_mark: 14 packages built:

- dnsviz
- dnsviz.dist
- python313Packages.debianbts
- python313Packages.debianbts.dist
- python313Packages.m2crypto
- python313Packages.m2crypto.dist
- python313Packages.pysimplesoap
- python313Packages.pysimplesoap.dist
- python314Packages.debianbts
- python314Packages.debianbts.dist
- python314Packages.m2crypto
- python314Packages.m2crypto.dist
- python314Packages.pysimplesoap
- python314Packages.pysimplesoap.dist

---

Error logs: `x86_64-linux`

python314Packages.bugwarrior
<pre>    inferred = ModelField.infer(
        name=var_name,
    ...&lt;3 lines&gt;...
        config=config,
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 504, in infer
    return cls(
        name=name,
    ...&lt;7 lines&gt;...
        field_info=field_info,
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 434, in __init__
    self.prepare()
    ~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 544, in prepare
    self._set_default_and_type()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 576, in _set_default_and_type
    raise errors_.ConfigError(f&#x27;unable to infer type for attribute &quot;{self.name}&quot;&#x27;)
pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;data&quot;</pre>

---

Error logs: `aarch64-linux`

python314Packages.bugwarrior
<pre>    inferred = ModelField.infer(
        name=var_name,
    ...&lt;3 lines&gt;...
        config=config,
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 504, in infer
    return cls(
        name=name,
    ...&lt;7 lines&gt;...
        field_info=field_info,
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 434, in __init__
    self.prepare()
    ~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 544, in prepare
    self._set_default_and_type()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 576, in _set_default_and_type
    raise errors_.ConfigError(f&#x27;unable to infer type for attribute &quot;{self.name}&quot;&#x27;)
pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;data&quot;</pre>

---

Error logs: `x86_64-darwin`

python313Packages.bugwarrior
<pre>tests/test_db.py: 1 warning
  /nix/store/9xfnw9qnk793kk9zr1nmy5dnwa3q8m7q-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:685: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &lt; LooseVersion(&#x27;2.4&#x27;):

tests/test_command.py: 42 warnings
tests/test_db.py: 1 warning
  /nix/store/9xfnw9qnk793kk9zr1nmy5dnwa3q8m7q-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:700: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &gt;= LooseVersion(&#x27;2.4&#x27;):

tests/test_docs.py::ReadmeTest::test_service_list
  /nix/var/nix/builds/nix-33454-3612997748/source/tests/test_docs.py:36: PendingDeprecationWarning: nodes.Node.traverse() is obsoleted by Node.findall().
    service_list_search = readme_document.traverse(condition=is_services)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_command.py::TestPull::test_partial_failure_database_integrity - AssertionError: &#x27;Adding 2 tasks&#x27; not found in [&#x27;Deprecation Warning: `cli p...
FAILED tests/test_command.py::TestPull::test_partial_failure_survival - AssertionError: &#x27;Aborted [my_broken_service] due to critical error.&#x27; not fo...
FAILED tests/test_docs.py::DocsTest::test_docs_build_without_warning - subprocess.CalledProcessError: Command &#x27;[&#x27;sphinx-build&#x27;, &#x27;-n&#x27;, &#x27;-W&#x27;, &#x27;-v&#x27;, ...
FAILED tests/test_docs.py::DocsTest::test_manpage_build_without_warning - subprocess.CalledProcessError: Command &#x27;[&#x27;sphinx-build&#x27;, &#x27;-b&#x27;, &#x27;man&#x27;, &#x27;-n&#x27;,...
= 4 failed, 213 passed, 18 deselected, 385 warnings, 6 subtests passed in 65.94s (0:01:05) =</pre>

python314Packages.bugwarrior
<pre>    inferred = ModelField.infer(
        name=var_name,
    ...&lt;3 lines&gt;...
        config=config,
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 504, in infer
    return cls(
        name=name,
    ...&lt;7 lines&gt;...
        field_info=field_info,
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 434, in __init__
    self.prepare()
    ~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 544, in prepare
    self._set_default_and_type()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 576, in _set_default_and_type
    raise errors_.ConfigError(f&#x27;unable to infer type for attribute &quot;{self.name}&quot;&#x27;)
pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;data&quot;</pre>

---

Error logs: `aarch64-darwin`

python313Packages.bugwarrior
<pre>tests/test_command.py::TestPull::test_legacy_cli
tests/test_command.py::TestPull::test_success
tests/test_db.py::TestSynchronize::test_synchronize
  /nix/store/l802r6ah5837hs17bgk7kanfbkgq5ji7-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:685: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &lt; LooseVersion(&#x27;2.4&#x27;):

tests/test_command.py::TestPull::test_legacy_cli
tests/test_command.py::TestPull::test_success
tests/test_db.py::TestSynchronize::test_synchronize
  /nix/store/l802r6ah5837hs17bgk7kanfbkgq5ji7-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:700: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &gt;= LooseVersion(&#x27;2.4&#x27;):

tests/test_docs.py::ReadmeTest::test_service_list
  /nix/var/nix/builds/nix-38614-275538897/source/tests/test_docs.py:36: PendingDeprecationWarning: nodes.Node.traverse() is obsoleted by Node.findall().
    service_list_search = readme_document.traverse(condition=is_services)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_command.py::TestPull::test_partial_failure_database_integrity - AssertionError: &#x27;Adding 2 tasks&#x27; not found in [&#x27;Deprecation Warning: `cli p...
= 1 failed, 214 passed, 2 skipped, 18 deselected, 143 warnings, 6 subtests passed in 9.65s =</pre>

python314Packages.bugwarrior
<pre>    inferred = ModelField.infer(
        name=var_name,
    ...&lt;3 lines&gt;...
        config=config,
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 504, in infer
    return cls(
        name=name,
    ...&lt;7 lines&gt;...
        field_info=field_info,
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 434, in __init__
    self.prepare()
    ~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 544, in prepare
    self._set_default_and_type()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/pydantic/v1/fields.py&quot;, line 576, in _set_default_and_type
    raise errors_.ConfigError(f&#x27;unable to infer type for attribute &quot;{self.name}&quot;&#x27;)
pydantic.v1.errors.ConfigError: unable to infer type for attribute &quot;data&quot;</pre>
