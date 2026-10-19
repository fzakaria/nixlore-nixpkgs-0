From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmh3: 5.2.1 -> 5.3.1
Date: Mon, 19 Oct 2026 17:25:27 +0000
Message-ID: <575790.c6273111464@nixpkgs.nixlore.dev>
In-Reply-To: <575790@nixpkgs.nixlore.dev>
References: <575790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575790#issuecomment-6273111464
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575790`
Commit: `5d554f9cb35774fa24c21ee66c6c8f7a10a8a7ac`

---
### `x86_64-linux`

  ❌ 13 packages failed to build:

- bbot
- crewai
- docling-serve
- python313Packages.google-cloud-spanner
- open-webui
- python313Packages.crewai
- python313Packages.docling-serve
- convertx
- alpaca
- python314Packages.google-cloud-spanner
- python314Packages.crewai
- python314Packages.docling-serve
- tocpdf

  ✅ 64 packages built:

- aclpubcheck
- exegol
- pandera
- contact
- meshtastic
- markitdown
- markitdown-mcp
- python313Packages.chromadb
- python313Packages.ipfshttpclient
- adscan
- python313Packages.fastembed
- python313Packages.kserve
- python313Packages.mmh3
- python313Packages.multiaddr
- python313Packages.layoutparser
- python313Packages.clu
- python313Packages.pdfplumber
- python313Packages.pandera
- python313Packages.py-multihash
- python313Packages.pyiceberg
- python313Packages.pytest-cid
- python313Packages.storage3
- python313Packages.py-cid
- python313Packages.tensorflow-datasets
- python313Packages.supabase
- python314Packages.chromadb
- python313Packages.unstructured-inference
- python313Packages.meshtastic
- python313Packages.langchain-chroma
- python313Packages.pandantic
- python313Packages.mlcroissant
- python313Packages.daft
- python314Packages.ipfshttpclient
- python313Packages.dm-sonnet
- python314Packages.meshtastic
- python314Packages.fastembed
- python314Packages.mmh3
- python313Packages.docling-jobkit
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.multiaddr
- python314Packages.layoutparser
- python314Packages.mlcroissant
- python314Packages.py-cid
- python314Packages.pyiceberg
- python314Packages.pytest-cid
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.pandera
- python314Packages.langchain-chroma
- python314Packages.py-multihash
- seagoat
- python314Packages.markitdown
- python313Packages.llama-index-vector-stores-chroma
- python314Packages.unstructured-inference
- python314Packages.daft
- python314Packages.docling-jobkit
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.pdfplumber
- unstructured-api
- python313Packages.markitdown
- python313Packages.pandas-stubs
- vectorcode
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

bbot
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-3.0.2-py3-none-any.whl
Finished creating a wheel...
/build/bbot-3.0.2/dist /build/bbot-3.0.2
Unpacking to: unpacked/bbot-3.0.2...OK
Repacking wheel as ./bbot-3.0.2-py3-none-any.whl...OK
/build/bbot-3.0.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-3.0.2-py3-none-any.whl
  - puremagic&lt;2,&gt;=1.28 not satisfied by version 2.2.0</pre>

crewai
<pre>lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_with_nonexistent_attr
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:60: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;nonexistent_attr&quot;)

lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

../../../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-zgnvmvzl&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-_jkgbxya&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
========== 1 failed, 3114 passed, 28 skipped, 6554 warnings in 17.52s ==========</pre>

docling-serve
<pre>adding &#x27;docling_serve/tools/debug_ray_state.py&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/METADATA&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/WHEEL&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/top_level.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.29.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.29.0...OK
Repacking wheel as ./docling_serve-1.29.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.29.0-py3-none-any.whl
  - websockets&lt;17.0,&gt;=14.0 not satisfied by version 17.0.1</pre>

open-webui
<pre>stripping (with command strip and flags -S -p) in /nix/store/4111z81pj55nvh18qdwv6ag7r2zx9r76-open-webui-0.12.3/lib /nix/store/4111z81pj55nvh18qdwv6ag7r2zx9r76-open-webui-0.12.3/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/4111z81pj55nvh18qdwv6ag7r2zx9r76-open-webui-0.12.3/bin/open-webui&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --set FRONTEND_BUILD_DIR /nix/store/88raxqhjdyfh85kdkl4970mgaggs7scq-open-webui-frontend-0.12.3/share/open-webui
Backtrace:
197 makeShellWrapper /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
281 _eval /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
220 runHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1666 fixupPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1771 runPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1826 genericBuild /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

python313Packages.crewai
<pre>lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_with_nonexistent_attr
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:60: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;json&quot;, purpose=&quot;testing&quot;, attr=&quot;nonexistent_attr&quot;)

lib/crewai/tests/utilities/test_import_utils.py::TestRequire::test_require_extracts_package_name
  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

../../../../nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469
  /nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-3u3ctm78&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423
  /nix/store/wgqd388m45gyv06jbf9r6ia2diqc5pzw-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-_iq3ooi6&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
========== 1 failed, 3114 passed, 28 skipped, 3292 warnings in 17.04s ==========</pre>

alpaca
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/432bfpk0vcxcgq0ampx7sbgn13zsc1rz-alpaca-9.2.5/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/432bfpk0vcxcgq0ampx7sbgn13zsc1rz-alpaca-9.2.5
checking for references to /build/ in /nix/store/432bfpk0vcxcgq0ampx7sbgn13zsc1rz-alpaca-9.2.5...
patching script interpreter paths in /nix/store/432bfpk0vcxcgq0ampx7sbgn13zsc1rz-alpaca-9.2.5
/nix/store/432bfpk0vcxcgq0ampx7sbgn13zsc1rz-alpaca-9.2.5/bin/alpaca_search_provider: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/432bfpk0vcxcgq0ampx7sbgn13zsc1rz-alpaca-9.2.5/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/432bfpk0vcxcgq0ampx7sbgn13zsc1rz-alpaca-9.2.5/bin/alpaca&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/zn3r9nllhmi06dv2nsmnm5g63ha43i8d-xdg-utils-1.2.1/bin:/nix/store/md39cbfcxl0p8mzm2hi91bkv53fkjs2s-ollama-0.40.4/bin</pre>

python314Packages.crewai
<pre>  /build/source/lib/crewai/tests/utilities/test_import_utils.py:69: DeprecationWarning: Use `crewai.utilities.import_utils.import_and_validate_definition` instead.
    require(&quot;some.nested.module.path&quot;, purpose=&quot;testing&quot;)

lib/crewai/tests/tools/test_tool_failure.py::TestEndToEndPolicies::test_task_policy_overrides_agent_end_to_end
  &lt;string&gt;:0: RuntimeWarning: coroutine &#x27;AsyncTool._run&#x27; was never awaited
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

../../../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-htfu66su&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-uojd04hx&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_agent.py::test_litellm_auth_error_handling - vcr.errors.CannotOverwriteExistingCassetteException: Can&#x27;t overwrite existi...
========== 1 failed, 3114 passed, 28 skipped, 6562 warnings in 20.70s ==========</pre>
