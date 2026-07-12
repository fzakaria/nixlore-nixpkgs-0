From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: 0.31.1 -> 0.32.0
Date: Sun, 12 Jul 2026 20:31:30 +0000
Message-ID: <540067.c4952664173@nixpkgs.nixlore.dev>
In-Reply-To: <540067@nixpkgs.nixlore.dev>
References: <540067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540067#issuecomment-4952664173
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

  :x: 26 packages failed to build:

- alpaca
- blink-qt
- calibre-web
- crewai (python314Packages.crewai)
- devpi-client
- gam
- py-wacz (python314Packages.wacz)
- python313Packages.apache-beam
- python313Packages.bentoml
- python313Packages.clu
- python313Packages.crewai
- python313Packages.daft
- python313Packages.dm-sonnet
- python313Packages.mlcroissant
- python313Packages.otter-grader
- python313Packages.pandera
- python313Packages.svgdigitizer
- python313Packages.tensorflow-datasets
- python313Packages.txtai
- python313Packages.wacz
- python314Packages.apache-beam
- python314Packages.daft
- python314Packages.otter-grader
- python314Packages.pandera
- python314Packages.svgdigitizer
- python314Packages.txtai

  :white_check_mark: 131 packages built:

- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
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
- open-webui
- openshot-qt
- parsedmarc (python314Packages.parsedmarc)
- pgadmin4
- pgadmin4-desktopmode
- phonemizer (python314Packages.phonemizer)
- pixelflasher
- prowler
- python313Packages.beancount_2
- python313Packages.breezy
- python313Packages.bugwarrior
- python313Packages.certbot-dns-google
- python313Packages.check-manifest
- python313Packages.crawl4ai
- python313Packages.csvw
- python313Packages.drivelib
- python313Packages.firebase-admin
- python313Packages.flyingsquid
- python313Packages.frictionless
- python313Packages.gcsa
- python313Packages.google-api-python-client
- python313Packages.google-auth-httplib2
- python313Packages.google-generativeai
- python313Packages.great-tables
- python313Packages.home-assistant-datasets
- python313Packages.httplib2
- python313Packages.httplib2shim
- python313Packages.instructor
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.launchpadlib
- python313Packages.lazr-restfulclient
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-vector-stores-google
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.mkdocs-build-plantuml
- python313Packages.oauth2client
- python313Packages.oauthenticator
- python313Packages.parsedmarc
- python313Packages.pgmpy
- python313Packages.phonemizer
- python313Packages.plantuml
- python313Packages.python-pipedrive
- troveclient (python313Packages.python-troveclient)
- python313Packages.pytm
- python313Packages.rtmapi
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.shiny
- python313Packages.silver-platter
- python313Packages.wsgi-intercept
- python314Packages.bugwarrior
- python314Packages.certbot-dns-google
- python314Packages.check-manifest
- python314Packages.crawl4ai
- python314Packages.csvw
- python314Packages.drivelib
- python314Packages.firebase-admin
- python314Packages.flyingsquid
- python314Packages.frictionless
- python314Packages.gcsa
- python314Packages.google-api-python-client
- python314Packages.google-auth-httplib2
- python314Packages.google-generativeai
- python314Packages.great-tables
- python314Packages.home-assistant-datasets
- python314Packages.httplib2
- python314Packages.httplib2shim
- python314Packages.instructor
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.launchpadlib
- python314Packages.lazr-restfulclient
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-vector-stores-google
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.mkdocs-build-plantuml
- python314Packages.oauth2client
- python314Packages.oauthenticator
- python314Packages.pgmpy
- python314Packages.plantuml
- python314Packages.python-pipedrive
- python314Packages.python-troveclient
- python314Packages.pytm
- python314Packages.rtmapi
- python314Packages.segments
- python314Packages.sentence-transformers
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
- vectorcode
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

gam
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gam7-7.43.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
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
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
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
===== 1 failed, 130 passed, 8 deselected, 3 warnings in 120.42s (0:02:00) ======</pre>

python313Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/assets/template_basic.svg&#x27;
adding &#x27;svgdigitizer/electrochemistry/__init__.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/cv.py&#x27;
adding &#x27;svgdigitizer/test/__init__.py&#x27;
adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built svgdigitizer-0.14.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.14.4-py3-none-any.whl
  - astropy&lt;8,&gt;=5 not satisfied by version 8.0.0</pre>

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
===== 1 failed, 130 passed, 8 deselected, 3 warnings in 159.89s (0:02:39) ======</pre>
