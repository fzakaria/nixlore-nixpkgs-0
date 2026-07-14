From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] tree-sitter-grammars.tree-sitter-*: init various
Date: Tue, 14 Jul 2026 20:32:14 +0000
Message-ID: <540679.r4692575114@nixpkgs.nixlore.dev>
In-Reply-To: <540679@nixpkgs.nixlore.dev>
References: <540679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540679#pullrequestreview-4692575114
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This would lead to braking `diffsitter`, also the C3 grammar does not build.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540679`
Commit: `ba0000e7f586082b8f44626b0a1940e6e9ee90a4`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-basic
- python313Packages.tree-sitter-grammars.tree-sitter-c3
- python313Packages.tree-sitter-grammars.tree-sitter-concerto
- python313Packages.tree-sitter-grammars.tree-sitter-drools
- python313Packages.tree-sitter-grammars.tree-sitter-gnuplot
- python313Packages.tree-sitter-grammars.tree-sitter-haskell-literate
- python313Packages.tree-sitter-grammars.tree-sitter-jjrevset
- python313Packages.tree-sitter-grammars.tree-sitter-jjtemplate
- python313Packages.tree-sitter-grammars.tree-sitter-klog
- python313Packages.tree-sitter-grammars.tree-sitter-penrose
- python313Packages.tree-sitter-grammars.tree-sitter-styx
- python314Packages.tree-sitter-grammars.tree-sitter-basic
- python314Packages.tree-sitter-grammars.tree-sitter-c3
- python314Packages.tree-sitter-grammars.tree-sitter-concerto
- python314Packages.tree-sitter-grammars.tree-sitter-drools
- python314Packages.tree-sitter-grammars.tree-sitter-gnuplot
- python314Packages.tree-sitter-grammars.tree-sitter-haskell-literate
- python314Packages.tree-sitter-grammars.tree-sitter-jjrevset
- python314Packages.tree-sitter-grammars.tree-sitter-jjtemplate
- python314Packages.tree-sitter-grammars.tree-sitter-klog
- python314Packages.tree-sitter-grammars.tree-sitter-penrose
- python314Packages.tree-sitter-grammars.tree-sitter-styx
- tree-sitter-grammars.tree-sitter-c3

  :white_check_mark: 118 packages built:

- python313Packages.tree-sitter-grammars.tree-sitter-chuck
- python313Packages.tree-sitter-grammars.tree-sitter-cython
- python313Packages.tree-sitter-grammars.tree-sitter-doxyfile
- python313Packages.tree-sitter-grammars.tree-sitter-ebnf
- python313Packages.tree-sitter-grammars.tree-sitter-eiffel
- python313Packages.tree-sitter-grammars.tree-sitter-embedded-perl
- python313Packages.tree-sitter-grammars.tree-sitter-flatbuffers
- python313Packages.tree-sitter-grammars.tree-sitter-freebasic
- python313Packages.tree-sitter-grammars.tree-sitter-glimmer-javascript
- python313Packages.tree-sitter-grammars.tree-sitter-glimmer-typescript
- python313Packages.tree-sitter-grammars.tree-sitter-go-format-string
- python313Packages.tree-sitter-grammars.tree-sitter-haxe
- python313Packages.tree-sitter-grammars.tree-sitter-hdl
- python313Packages.tree-sitter-grammars.tree-sitter-kcl
- python313Packages.tree-sitter-grammars.tree-sitter-kconfig
- python313Packages.tree-sitter-grammars.tree-sitter-less
- python313Packages.tree-sitter-grammars.tree-sitter-lua-format-string
- python313Packages.tree-sitter-grammars.tree-sitter-luap
- python313Packages.tree-sitter-grammars.tree-sitter-nearley
- python313Packages.tree-sitter-grammars.tree-sitter-picat
- python313Packages.tree-sitter-grammars.tree-sitter-proverif
- python313Packages.tree-sitter-grammars.tree-sitter-ptx
- python313Packages.tree-sitter-grammars.tree-sitter-requirements
- python313Packages.tree-sitter-grammars.tree-sitter-ripple
- python313Packages.tree-sitter-grammars.tree-sitter-robots-txt
- python313Packages.tree-sitter-grammars.tree-sitter-rpmspec
- python313Packages.tree-sitter-grammars.tree-sitter-rshtml
- python313Packages.tree-sitter-grammars.tree-sitter-scfg
- python313Packages.tree-sitter-grammars.tree-sitter-shellcheckrc
- python313Packages.tree-sitter-grammars.tree-sitter-slisp
- python313Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- python313Packages.tree-sitter-grammars.tree-sitter-strictdoc
- python313Packages.tree-sitter-grammars.tree-sitter-systemverilog
- python313Packages.tree-sitter-grammars.tree-sitter-tolk
- python313Packages.tree-sitter-grammars.tree-sitter-tql
- python313Packages.tree-sitter-grammars.tree-sitter-wikitext
- python314Packages.tree-sitter-grammars.tree-sitter-chuck
- python314Packages.tree-sitter-grammars.tree-sitter-cython
- python314Packages.tree-sitter-grammars.tree-sitter-doxyfile
- python314Packages.tree-sitter-grammars.tree-sitter-ebnf
- python314Packages.tree-sitter-grammars.tree-sitter-eiffel
- python314Packages.tree-sitter-grammars.tree-sitter-embedded-perl
- python314Packages.tree-sitter-grammars.tree-sitter-flatbuffers
- python314Packages.tree-sitter-grammars.tree-sitter-freebasic
- python314Packages.tree-sitter-grammars.tree-sitter-glimmer-javascript
- python314Packages.tree-sitter-grammars.tree-sitter-glimmer-typescript
- python314Packages.tree-sitter-grammars.tree-sitter-go-format-string
- python314Packages.tree-sitter-grammars.tree-sitter-haxe
- python314Packages.tree-sitter-grammars.tree-sitter-hdl
- python314Packages.tree-sitter-grammars.tree-sitter-kcl
- python314Packages.tree-sitter-grammars.tree-sitter-kconfig
- python314Packages.tree-sitter-grammars.tree-sitter-less
- python314Packages.tree-sitter-grammars.tree-sitter-lua-format-string
- python314Packages.tree-sitter-grammars.tree-sitter-luap
- python314Packages.tree-sitter-grammars.tree-sitter-nearley
- python314Packages.tree-sitter-grammars.tree-sitter-picat
- python314Packages.tree-sitter-grammars.tree-sitter-proverif
- python314Packages.tree-sitter-grammars.tree-sitter-ptx
- python314Packages.tree-sitter-grammars.tree-sitter-requirements
- python314Packages.tree-sitter-grammars.tree-sitter-ripple
- python314Packages.tree-sitter-grammars.tree-sitter-robots-txt
- python314Packages.tree-sitter-grammars.tree-sitter-rpmspec
- python314Packages.tree-sitter-grammars.tree-sitter-rshtml
- python314Packages.tree-sitter-grammars.tree-sitter-scfg
- python314Packages.tree-sitter-grammars.tree-sitter-shellcheckrc
- python314Packages.tree-sitter-grammars.tree-sitter-slisp
- python314Packages.tree-sitter-grammars.tree-sitter-ssh-client-config
- python314Packages.tree-sitter-grammars.tree-sitter-strictdoc
- python314Packages.tree-sitter-grammars.tree-sitter-systemverilog
- python314Packages.tree-sitter-grammars.tree-sitter-tolk
- python314Packages.tree-sitter-grammars.tree-sitter-tql
- python314Packages.tree-sitter-grammars.tree-sitter-wikitext
- tree-sitter-grammars.tree-sitter-basic
- tree-sitter-grammars.tree-sitter-chuck
- tree-sitter-grammars.tree-sitter-concerto
- tree-sitter-grammars.tree-sitter-cython
- tree-sitter-grammars.tree-sitter-doxyfile
- tree-sitter-grammars.tree-sitter-drools
- tree-sitter-grammars.tree-sitter-ebnf
- tree-sitter-grammars.tree-sitter-eiffel
- tree-sitter-grammars.tree-sitter-embedded-perl
- tree-sitter-grammars.tree-sitter-flatbuffers
- tree-sitter-grammars.tree-sitter-freebasic
- tree-sitter-grammars.tree-sitter-glimmer-javascript
- tree-sitter-grammars.tree-sitter-glimmer-typescript
- tree-sitter-grammars.tree-sitter-gnuplot
- tree-sitter-grammars.tree-sitter-go-format-string
- tree-sitter-grammars.tree-sitter-haskell-literate
- tree-sitter-grammars.tree-sitter-haxe
- tree-sitter-grammars.tree-sitter-hdl
- tree-sitter-grammars.tree-sitter-jjrevset
- tree-sitter-grammars.tree-sitter-jjtemplate
- tree-sitter-grammars.tree-sitter-kcl
- tree-sitter-grammars.tree-sitter-kconfig
- tree-sitter-grammars.tree-sitter-klog
- tree-sitter-grammars.tree-sitter-less
- tree-sitter-grammars.tree-sitter-lua-format-string
- tree-sitter-grammars.tree-sitter-luap
- tree-sitter-grammars.tree-sitter-nearley
- tree-sitter-grammars.tree-sitter-penrose
- tree-sitter-grammars.tree-sitter-picat
- tree-sitter-grammars.tree-sitter-proverif
- tree-sitter-grammars.tree-sitter-ptx
- tree-sitter-grammars.tree-sitter-requirements
- tree-sitter-grammars.tree-sitter-ripple
- tree-sitter-grammars.tree-sitter-robots-txt
- tree-sitter-grammars.tree-sitter-rpmspec
- tree-sitter-grammars.tree-sitter-rshtml
- tree-sitter-grammars.tree-sitter-scfg
- tree-sitter-grammars.tree-sitter-shellcheckrc
- tree-sitter-grammars.tree-sitter-slisp
- tree-sitter-grammars.tree-sitter-ssh-client-config
- tree-sitter-grammars.tree-sitter-strictdoc
- tree-sitter-grammars.tree-sitter-styx
- tree-sitter-grammars.tree-sitter-systemverilog
- tree-sitter-grammars.tree-sitter-tolk
- tree-sitter-grammars.tree-sitter-tql
- tree-sitter-grammars.tree-sitter-wikitext

---

Error logs: `x86_64-linux`

python313Packages.tree-sitter-grammars.tree-sitter-basic
<pre>&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 2 validation errors for TreeSitterConfig
E       metadata.file-types
E         Extra inputs are not permitted [type=extra_forbidden, input_value=[&#x27;bas&#x27;], input_type=list]
E           For further information visit https://errors.pydantic.dev/2.13/v/extra_forbidden
E       metadata.links
E         Field required [type=missing, input_value={&#x27;version&#x27;: &#x27;0.1.0&#x27;, &#x27;file-types&#x27;: [&#x27;bas&#x27;]}, input_type=dict]
E           For further information visit https://errors.pydantic.dev/2.13/v/missing

/nix/store/0rlx4jj0xrhmfi58d34q83jxa954j32a-python3.13-python-tree-sitter-basic-0+unstable20251111/lib/python3.13/site-packages/tree_sitter_basic/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-basic-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 2 validation errors for TreeS...
==================== 1 failed, 1 passed, 1 warning in 0.16s ====================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-concerto
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       grammars.0.folds
E         Extra inputs are not permitted [type=extra_forbidden, input_value=&#x27;queries/folds.scm&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/extra_forbidden

/nix/store/5q18p5qn53ra2gliyln6a3wcr3idfrw3-python3.13-python-tree-sitter-concerto-0+unstable20260319/lib/python3.13/site-packages/tree_sitter_concerto/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-concerto-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.17s ====================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-drools
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing

/nix/store/487v2v82ax1z0zibffhrh8d2i5zz115k-python3.13-python-tree-sitter-drools-0.1.0/lib/python3.13/site-packages/tree_sitter_drools/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-drools-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.10s ====================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-gnuplot
<pre>&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 2 validation errors for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing
E       metadata.authors.0.url
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing

/nix/store/vs0c683zj5kz2cx2hr25m0zkk4dxx5k3-python3.13-python-tree-sitter-gnuplot-0+unstable20260129/lib/python3.13/site-packages/tree_sitter_gnuplot/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-gnuplot-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 2 validation errors for TreeS...
==================== 1 failed, 1 passed, 1 warning in 0.16s ====================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-haskell-literate
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       grammars.0.camelcase
E         String should match pattern &#x27;^\w+$&#x27; [type=string_pattern_mismatch, input_value=&#x27;Literate Haskell&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/string_pattern_mismatch

/nix/store/0h92q9n7ayvcypvjqzndr21awdmf4gak-python3.13-python-tree-sitter-haskell-literate-0+unstable20251030/lib/python3.13/site-packages/tree_sitter_haskell_literate/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-haskell-literate-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.28s ====================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-jjrevset
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       grammars.0.scope
E         String should match pattern &#x27;^(source|text)(\.[\w\-]+)+$&#x27; [type=string_pattern_mismatch, input_value=&#x27;jj.revset&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/string_pattern_mismatch

/nix/store/0mnfh704xahrnhrps4r9gbc0vpwf34cp-python3.13-python-tree-sitter-jjrevset-0+unstable20250709/lib/python3.13/site-packages/tree_sitter_jjrevset/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-jjrevset-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.26s ====================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-jjtemplate
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       grammars.0.scope
E         String should match pattern &#x27;^(source|text)(\.[\w\-]+)+$&#x27; [type=string_pattern_mismatch, input_value=&#x27;jj.template&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/string_pattern_mismatch

/nix/store/arwdhqkfn66d2v6w05wvaixh7m3fniyj-python3.13-python-tree-sitter-jjtemplate-0+unstable20250709/lib/python3.13/site-packages/tree_sitter_jjtemplate/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-jjtemplate-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.10s ====================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-klog
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing

/nix/store/8bwr7d6s61vvr580si7k5k728vi4lkm4-python3.13-python-tree-sitter-klog-0+unstable20260110/lib/python3.13/site-packages/tree_sitter_klog/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-klog-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.17s ====================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-penrose
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing

/nix/store/gqvh5zvw03i8s60k31nzx5zll8jsf5pa-python3.13-python-tree-sitter-penrose-0+unstable20260125/lib/python3.13/site-packages/tree_sitter_penrose/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-penrose-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.19s ====================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-styx
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.authors
E         List should have at least 1 item after validation, not 0 [type=too_short, input_value=[], input_type=list]
E           For further information visit https://errors.pydantic.dev/2.13/v/too_short

/nix/store/48ka316k7m4bs5svcqfimjy374giv4z5-python3.13-python-tree-sitter-styx-5.0.0+rc.0/lib/python3.13/site-packages/tree_sitter_styx/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-styx-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.16s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-basic
<pre>&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 2 validation errors for TreeSitterConfig
E       metadata.file-types
E         Extra inputs are not permitted [type=extra_forbidden, input_value=[&#x27;bas&#x27;], input_type=list]
E           For further information visit https://errors.pydantic.dev/2.13/v/extra_forbidden
E       metadata.links
E         Field required [type=missing, input_value={&#x27;version&#x27;: &#x27;0.1.0&#x27;, &#x27;file-types&#x27;: [&#x27;bas&#x27;]}, input_type=dict]
E           For further information visit https://errors.pydantic.dev/2.13/v/missing

/nix/store/fr2rj5zc66qf362n51zyw9dzaphxwikx-python3.14-python-tree-sitter-basic-0+unstable20251111/lib/python3.14/site-packages/tree_sitter_basic/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-basic-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 2 validation errors for TreeS...
==================== 1 failed, 1 passed, 1 warning in 0.10s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-concerto
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       grammars.0.folds
E         Extra inputs are not permitted [type=extra_forbidden, input_value=&#x27;queries/folds.scm&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/extra_forbidden

/nix/store/4a2833b2hn0pj85x8qd2wq70q5jiq2y2-python3.14-python-tree-sitter-concerto-0+unstable20260319/lib/python3.14/site-packages/tree_sitter_concerto/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-concerto-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.10s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-drools
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing

/nix/store/9j1jlx3r8pyj23czvzsqbwa5x4nyv4rp-python3.14-python-tree-sitter-drools-0.1.0/lib/python3.14/site-packages/tree_sitter_drools/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-drools-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.11s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-gnuplot
<pre>&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 2 validation errors for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing
E       metadata.authors.0.url
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing

/nix/store/l9fgchl26pbav50pa6nib3z85zv4hnwg-python3.14-python-tree-sitter-gnuplot-0+unstable20260129/lib/python3.14/site-packages/tree_sitter_gnuplot/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-gnuplot-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 2 validation errors for TreeS...
==================== 1 failed, 1 passed, 1 warning in 0.10s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-haskell-literate
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       grammars.0.camelcase
E         String should match pattern &#x27;^\w+$&#x27; [type=string_pattern_mismatch, input_value=&#x27;Literate Haskell&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/string_pattern_mismatch

/nix/store/3mscv7hmw2037f7s04nh5fn5mn7y1pia-python3.14-python-tree-sitter-haskell-literate-0+unstable20251030/lib/python3.14/site-packages/tree_sitter_haskell_literate/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-haskell-literate-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.16s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-jjrevset
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       grammars.0.scope
E         String should match pattern &#x27;^(source|text)(\.[\w\-]+)+$&#x27; [type=string_pattern_mismatch, input_value=&#x27;jj.revset&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/string_pattern_mismatch

/nix/store/w00qpkxcgydn2zawr7pssrs343ci524c-python3.14-python-tree-sitter-jjrevset-0+unstable20250709/lib/python3.14/site-packages/tree_sitter_jjrevset/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-jjrevset-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.10s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-jjtemplate
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       grammars.0.scope
E         String should match pattern &#x27;^(source|text)(\.[\w\-]+)+$&#x27; [type=string_pattern_mismatch, input_value=&#x27;jj.template&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/string_pattern_mismatch

/nix/store/9c1hzf204cqimjw6dfpv7cmhvmv17ksz-python3.14-python-tree-sitter-jjtemplate-0+unstable20250709/lib/python3.14/site-packages/tree_sitter_jjtemplate/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-jjtemplate-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.10s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-klog
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing

/nix/store/w66fd3il6s5qbiz64c274hi36rsa82y5-python3.14-python-tree-sitter-klog-0+unstable20260110/lib/python3.14/site-packages/tree_sitter_klog/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-klog-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.17s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-penrose
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.links.funding
E         Input should be a valid URL, input is empty [type=url_parsing, input_value=&#x27;&#x27;, input_type=str]
E           For further information visit https://errors.pydantic.dev/2.13/v/url_parsing

/nix/store/mk98gxmsjcwpp7ng14yff255qj4js859-python3.14-python-tree-sitter-penrose-0+unstable20260125/lib/python3.14/site-packages/tree_sitter_penrose/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-penrose-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.16s ====================</pre>

python314Packages.tree-sitter-grammars.tree-sitter-styx
<pre>
        # Massage each grammar&#x27;s path into an absolute path so later code
        # can find queries, etc.
&gt;       conf = TreeSitterConfig.model_validate_json(json_path.read_text())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSitterConfig
E       metadata.authors
E         List should have at least 1 item after validation, not 0 [type=too_short, input_value=[], input_type=list]
E           For further information visit https://errors.pydantic.dev/2.13/v/too_short

/nix/store/aaqgwficwm8cazw15gvdms51zjgwpgnc-python3.14-python-tree-sitter-styx-5.0.0+rc.0/lib/python3.14/site-packages/tree_sitter_styx/__init__.py:24: ValidationError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-styx-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_config - pydantic_core._pydantic_core.ValidationError: 1 validation error for TreeSi...
==================== 1 failed, 1 passed, 1 warning in 0.16s ====================</pre>
