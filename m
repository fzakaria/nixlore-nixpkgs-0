From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: 0.31.1 -> 0.32.0
Date: Thu, 09 Jul 2026 19:15:45 +0000
Message-ID: <540067.c4928686983@nixpkgs.nixlore.dev>
In-Reply-To: <540067@nixpkgs.nixlore.dev>
References: <540067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540067#issuecomment-4928686983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540067`
Commit: `8cdacbe386ebd5c6d95fc05d4a7f8096a15aadf5`

---
### `x86_64-linux`

  :x: 59 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- alpaca
- blink-qt
- calibre-web
- crewai (python314Packages.crewai)
- devpi-client
- gam
- open-webui
- phonemizer (python314Packages.phonemizer)
- py-wacz (python314Packages.wacz)
- python313Packages.apache-beam
- python313Packages.bentoml
- python313Packages.clu
- python313Packages.crawl4ai
- python313Packages.crewai
- python313Packages.csvw
- python313Packages.daft
- python313Packages.dm-sonnet
- python313Packages.flyingsquid
- python313Packages.frictionless
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.mlcroissant
- python313Packages.otter-grader
- python313Packages.pandera
- python313Packages.pgmpy
- python313Packages.phonemizer
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.svgdigitizer
- python313Packages.tensorflow-datasets
- python313Packages.txtai
- python313Packages.wacz
- python314Packages.apache-beam
- python314Packages.crawl4ai
- python314Packages.csvw
- python314Packages.daft
- python314Packages.flyingsquid
- python314Packages.frictionless
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.otter-grader
- python314Packages.pandera
- python314Packages.pgmpy
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- python314Packages.txtai
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 98 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright
- authentik
- beancount_2 (python314Packages.beancount_2)
- breezy (python314Packages.breezy)
- cabal2nix
- calcurse
- certbot-full
- flatpak-builder
- gcalcli
- gcp-scanner
- git-annex-remote-googledrive
- goobook
- gpt-cli
- gyb
- hydra
- lbdb
- lieer
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- openshot-qt
- parsedmarc (python314Packages.parsedmarc)
- pgadmin4
- pgadmin4-desktopmode
- pixelflasher
- prowler
- python313Packages.beancount_2
- python313Packages.breezy
- python313Packages.bugwarrior
- python313Packages.certbot-dns-google
- python313Packages.check-manifest
- python313Packages.drivelib
- python313Packages.firebase-admin
- python313Packages.gcsa
- python313Packages.google-api-python-client
- python313Packages.google-auth-httplib2
- python313Packages.google-generativeai
- python313Packages.great-tables
- python313Packages.home-assistant-datasets
- python313Packages.httplib2
- python313Packages.httplib2shim
- python313Packages.instructor
- python313Packages.launchpadlib
- python313Packages.lazr-restfulclient
- python313Packages.llama-index-vector-stores-google
- python313Packages.mkdocs-build-plantuml
- python313Packages.oauth2client
- python313Packages.oauthenticator
- python313Packages.parsedmarc
- python313Packages.plantuml
- python313Packages.python-pipedrive
- troveclient (python313Packages.python-troveclient)
- python313Packages.pytm
- python313Packages.rtmapi
- python313Packages.shiny
- python313Packages.silver-platter
- python313Packages.wsgi-intercept
- python314Packages.bugwarrior
- python314Packages.certbot-dns-google
- python314Packages.check-manifest
- python314Packages.drivelib
- python314Packages.firebase-admin
- python314Packages.gcsa
- python314Packages.google-api-python-client
- python314Packages.google-auth-httplib2
- python314Packages.google-generativeai
- python314Packages.great-tables
- python314Packages.home-assistant-datasets
- python314Packages.httplib2
- python314Packages.httplib2shim
- python314Packages.instructor
- python314Packages.launchpadlib
- python314Packages.lazr-restfulclient
- python314Packages.llama-index-vector-stores-google
- python314Packages.mkdocs-build-plantuml
- python314Packages.oauth2client
- python314Packages.oauthenticator
- python314Packages.plantuml
- python314Packages.python-pipedrive
- python314Packages.python-troveclient
- python314Packages.pytm
- python314Packages.rtmapi
- python314Packages.shiny
- python314Packages.silver-platter
- python314Packages.wsgi-intercept
- scoutsuite
- silver-platter
- sonota
- tests.home-assistant-components.google
- tests.home-assistant-components.google_mail
- tests.home-assistant-components.google_tasks
- tests.home-assistant-components.remember_the_milk
- variety
- vcs2l

---

Error logs: `x86_64-linux`

gam
<pre>unpacking source archive /nix/store/lrl1s2fr1qwbafzp7vnaq5d60zdpb745-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/wiki/legacy/l-_Footer.md&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gam7-7.43.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gam7-7.43.4-py3-none-any.whl
  - chardet==5.2.0 not satisfied by version 6.0.0.post1</pre>

python313Packages.apache-beam
<pre>        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating apache_beam.egg-info
writing apache_beam.egg-info/PKG-INFO
writing dependency_links to apache_beam.egg-info/dependency_links.txt
writing requirements to apache_beam.egg-info/requires.txt
writing top-level names to apache_beam.egg-info/top_level.txt
writing manifest file &#x27;apache_beam.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;apache_beam.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;NOTICE&#x27;
warning: no files found matching &#x27;LICENSE&#x27;
warning: no files found matching &#x27;LICENSE.python&#x27;
writing manifest file &#x27;apache_beam.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
        numpy&lt;2.5.0,&gt;=1.14.3</pre>

python313Packages.bentoml
<pre>Rewriting #!/nix/store/pbdy5h9sjs92a37gq9sspg2797q4j4fa-python3-3.13.14/bin/python3.13 to #!/nix/store/pbdy5h9sjs92a37gq9sspg2797q4j4fa-python3-3.13.14
wrapping `/nix/store/9chj6yphbvakk5sgmcr4i9iq5s08zn51-python3.13-bentoml-1.4.33/bin/bentoml&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency &#x27;setuptools&#x27;:
  setuptools 80.10.2 (/nix/store/fy543xk5w95xhn7yrs4nwcrin3l0bk6s-python3.13-setuptools-80.10.2)
    dependency chain:
      this derivation: /nix/store/9chj6yphbvakk5sgmcr4i9iq5s08zn51-python3.13-bentoml-1.4.33
      ...depending on: /nix/store/w51badm0pm3nhr4nm4ggw987vwqkrwhv-python3.13-fs-2.4.16
      ...depending on: /nix/store/fy543xk5w95xhn7yrs4nwcrin3l0bk6s-python3.13-setuptools-80.10.2
  setuptools 82.0.1 (/nix/store/18ryzdj45pmkjz9s63m1sv175dcbs69v-python3.13-setuptools-82.0.1)
    dependency chain:
      this derivation: /nix/store/9chj6yphbvakk5sgmcr4i9iq5s08zn51-python3.13-bentoml-1.4.33
      ...depending on: /nix/store/4lvcqfgmxpz3v10lg8ibnvjq13ykah5s-python3.13-opentelemetry-instrumentation-0.64b0
      ...depending on: /nix/store/18ryzdj45pmkjz9s63m1sv175dcbs69v-python3.13-setuptools-82.0.1

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.</pre>

python313Packages.frictionless
<pre>frictionless/package/__spec__/test_profile.py::test_package_profiles_invalid_local_from_descriptor
frictionless/package/__spec__/test_profile.py::test_package_profiles_from_descriptor_standards_v1
frictionless/package/__spec__/test_security.py::test_package_external_profile_invalid_local_from_descriptor_unsafe_trusted
  /build/source/frictionless/metadata/metadata.py:375: DeprecationWarning: Automatically retrieving remote references can be a security vulnerability and is discouraged by the JSON Schema specifications. Relying on this behavior is deprecated and will shortly become an error. If you are sure you want to remotely retrieve your reference and that it is safe to do so, you can find instructions for doing so via referencing.Registry in the referencing documentation (https://referencing.readthedocs.org).
    for error in validator.iter_errors(descriptor):  # type: ignore

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frictionless/formats/csv/__spec__/test_parser.py::test_csv_parser_remote_non_ascii_url - frictionless.exception.FrictionlessException: [encoding-error] The data sou...
FAILED frictionless/formats/markdown/__spec__/test_mapper.py::test_schema_to_markdown_table - AssertionError: assert &#x27;## `schema`\...} | Age     |&#x27; == &#x27;## `schema`\...} ...
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_in_integer_resource_column - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_in_integer_csv_column - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_with_field_type_information_1143 - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_without_field_type_information_1143 - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_preserve_datetime_field_type_1138 - AssertionError: assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_test_issue_sample_data_1138 - AssertionError: assert False
FAILED frictionless/package/__spec__/test_infer.py::test_package_infer_non_utf8_file - AssertionError: assert &#x27;cp1252&#x27; == &#x27;iso8859-1&#x27;
FAILED frictionless/resources/__spec__/table/test_general.py::test_resource_wrong_encoding_detection_issue_265 - AssertionError: assert &#x27;cp1258&#x27; == &#x27;mac-roman&#x27;
FAILED frictionless/schemes/remote/__spec__/test_loader.py::test_remote_loader_latin1 - frictionless.exception.FrictionlessException: [encoding-error] The data sou...
=== 11 failed, 1646 passed, 272 skipped, 30 deselected, 8 warnings in 31.12s ===</pre>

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
===== 1 failed, 130 passed, 8 deselected, 3 warnings in 166.72s (0:02:46) ======</pre>

python313Packages.pgmpy
<pre>pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFReaderMethods::test_make_valid_state_name
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_comma_state_name_warning
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_write_xmlbif_statefull
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_write_xmlbif_stateless
  /build/source/pgmpy/readwrite/XMLBIF.py:415: PyparsingDeprecationWarning: &#x27;setParseAction&#x27; deprecated - use &#x27;set_parse_action&#x27;
    .setParseAction(pp.replaceWith(&quot;_&quot;))

pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFReaderMethods::test_make_valid_state_name
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_comma_state_name_warning
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_write_xmlbif_statefull
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_write_xmlbif_stateless
  /build/source/pgmpy/readwrite/XMLBIF.py:416: PyparsingDeprecationWarning: &#x27;transformString&#x27; deprecated - use &#x27;transform_string&#x27;
    .transformString(s)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pgmpy/tests/test_causal_discovery/test_PC.py::test_search_space - ValueError: Couldn&#x27;t infer datatype of column: Age from data. Try specifyin...
FAILED pgmpy/tests/test_causal_discovery/test_PC.py::test_pc_alarm - ValueError: Couldn&#x27;t infer datatype of column: HISTORY from data. Try speci...
FAILED pgmpy/tests/test_utils/test_utils.py::TestPreprocessData::test_preprocess_data - ValueError: Couldn&#x27;t infer datatype of column: A_cat from data. Try specify...
= 3 failed, 1148 passed, 16 skipped, 1 deselected, 1731 warnings in 1518.96s (0:25:18) =</pre>

python314Packages.frictionless
<pre>frictionless/package/__spec__/test_profile.py::test_package_profiles_invalid_local_from_descriptor
frictionless/package/__spec__/test_profile.py::test_package_profiles_from_descriptor_standards_v1
frictionless/package/__spec__/test_security.py::test_package_external_profile_invalid_local_from_descriptor_unsafe_trusted
  /build/source/frictionless/metadata/metadata.py:375: DeprecationWarning: Automatically retrieving remote references can be a security vulnerability and is discouraged by the JSON Schema specifications. Relying on this behavior is deprecated and will shortly become an error. If you are sure you want to remotely retrieve your reference and that it is safe to do so, you can find instructions for doing so via referencing.Registry in the referencing documentation (https://referencing.readthedocs.org).
    for error in validator.iter_errors(descriptor):  # type: ignore

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frictionless/formats/csv/__spec__/test_parser.py::test_csv_parser_remote_non_ascii_url - frictionless.exception.FrictionlessException: [encoding-error] The data sou...
FAILED frictionless/formats/markdown/__spec__/test_mapper.py::test_schema_to_markdown_table - AssertionError: assert &#x27;## `schema`\...} | Age     |&#x27; == &#x27;## `schema`\...} ...
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_in_integer_resource_column - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_in_integer_csv_column - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_with_field_type_information_1143 - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_nan_without_field_type_information_1143 - assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_preserve_datetime_field_type_1138 - AssertionError: assert False
FAILED frictionless/formats/pandas/__spec__/test_parser.py::test_pandas_parser_test_issue_sample_data_1138 - AssertionError: assert False
FAILED frictionless/package/__spec__/test_infer.py::test_package_infer_non_utf8_file - AssertionError: assert &#x27;cp1252&#x27; == &#x27;iso8859-1&#x27;
FAILED frictionless/resources/__spec__/table/test_general.py::test_resource_wrong_encoding_detection_issue_265 - AssertionError: assert &#x27;cp1258&#x27; == &#x27;mac-roman&#x27;
FAILED frictionless/schemes/remote/__spec__/test_loader.py::test_remote_loader_latin1 - frictionless.exception.FrictionlessException: [encoding-error] The data sou...
=== 11 failed, 1646 passed, 272 skipped, 30 deselected, 8 warnings in 39.26s ===</pre>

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
===== 1 failed, 130 passed, 8 deselected, 3 warnings in 234.09s (0:03:54) ======</pre>

python314Packages.pgmpy
<pre>pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFReaderMethods::test_make_valid_state_name
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_comma_state_name_warning
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_write_xmlbif_statefull
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_write_xmlbif_stateless
  /build/source/pgmpy/readwrite/XMLBIF.py:415: PyparsingDeprecationWarning: &#x27;setParseAction&#x27; deprecated - use &#x27;set_parse_action&#x27;
    .setParseAction(pp.replaceWith(&quot;_&quot;))

pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFReaderMethods::test_make_valid_state_name
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_comma_state_name_warning
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_write_xmlbif_statefull
pgmpy/tests/test_readwrite/test_XMLBIF.py::TestXMLBIFWriterMethodsString::test_write_xmlbif_stateless
  /build/source/pgmpy/readwrite/XMLBIF.py:416: PyparsingDeprecationWarning: &#x27;transformString&#x27; deprecated - use &#x27;transform_string&#x27;
    .transformString(s)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pgmpy/tests/test_causal_discovery/test_PC.py::test_search_space - ValueError: Couldn&#x27;t infer datatype of column: Age from data. Try specifyin...
FAILED pgmpy/tests/test_causal_discovery/test_PC.py::test_pc_alarm - ValueError: Couldn&#x27;t infer datatype of column: HISTORY from data. Try speci...
FAILED pgmpy/tests/test_utils/test_utils.py::TestPreprocessData::test_preprocess_data - ValueError: Couldn&#x27;t infer datatype of column: A_cat from data. Try specify...
= 3 failed, 1148 passed, 16 skipped, 1 deselected, 1731 warnings in 1279.44s (0:21:19) =</pre>
