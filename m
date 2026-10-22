From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmh3: 5.2.1 -> 5.3.1
Date: Thu, 22 Oct 2026 20:07:43 +0000
Message-ID: <575790.c6350187714@nixpkgs.nixlore.dev>
In-Reply-To: <575790@nixpkgs.nixlore.dev>
References: <575790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575790#issuecomment-6350187714
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575790`
Commit: `b472a6bf767472b57182d602e1a56e976db2d6b3`

---
### `x86_64-linux`

  ⏩ 14 packages marked as broken and skipped:

- crewai
- open-webui
- adscan
- python313Packages.chromadb
- python313Packages.crewai
- python313Packages.langchain-chroma
- python313Packages.llama-index-vector-stores-chroma
- python314Packages.chromadb
- python314Packages.crewai
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.langchain-chroma
- seagoat
- vimPlugins.vectorcode-nvim
- vectorcode

  ❌ 7 packages failed to build:

- bbot
- docling-serve
- convertx
- python313Packages.google-cloud-spanner
- python313Packages.docling-serve
- python314Packages.docling-serve
- tocpdf

  ✅ 56 packages built:

- exegol
- contact
- aclpubcheck
- meshtastic
- markitdown
- markitdown-mcp
- pandera
- alpaca
- python313Packages.docling-jobkit
- python313Packages.ipfshttpclient
- python313Packages.fastembed
- python313Packages.layoutparser
- python313Packages.mlcroissant
- python313Packages.mmh3
- python313Packages.multiaddr
- python313Packages.markitdown
- python313Packages.pandas-stubs
- python313Packages.pandantic
- python313Packages.pdfplumber
- python313Packages.py-cid
- python313Packages.py-multihash
- python313Packages.pyiceberg
- python313Packages.pytest-cid
- python313Packages.storage3
- python313Packages.dm-sonnet
- python313Packages.tensorflow-datasets
- python313Packages.supabase
- python313Packages.unstructured-inference
- python313Packages.pandera
- python313Packages.daft
- python314Packages.fastembed
- python314Packages.google-cloud-spanner
- python314Packages.docling-jobkit
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.mmh3
- python314Packages.multiaddr
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.ipfshttpclient
- python314Packages.pandera
- python314Packages.py-cid
- python314Packages.py-multihash
- python314Packages.pyiceberg
- python314Packages.pytest-cid
- python314Packages.storage3
- python314Packages.supabase
- python313Packages.clu
- python314Packages.unstructured-inference
- python313Packages.meshtastic
- python314Packages.pdfplumber
- python314Packages.mlcroissant
- python314Packages.daft
- unstructured-api
- python313Packages.kserve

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

python313Packages.google-cloud-spanner
<pre>        ^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/acqgl41ww53gilwzyp5dksm56l37vsz4-python3.13-google-cloud-monitoring-2.31.0/lib/python3.13/site-packages/google/cloud/monitoring_v3/services/metric_service/client.py&quot;, line 1937, in create_service_time_series
    rpc(
    ~~~^
        request,
        ^^^^^^^^
    ...&lt;2 lines&gt;...
        metadata=metadata,
        ^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/y7md37mmqqd9pa2byaz4ly3q7pgdsqzk-python3.13-google-api-core-2.29.0/lib/python3.13/site-packages/google/api_core/gapic_v1/method.py&quot;, line 131, in __call__
    return wrapped_func(*args, **kwargs)
  File &quot;/nix/store/y7md37mmqqd9pa2byaz4ly3q7pgdsqzk-python3.13-google-api-core-2.29.0/lib/python3.13/site-packages/google/api_core/timeout.py&quot;, line 130, in func_with_timeout
    return func(*args, **kwargs)
  File &quot;/nix/store/y7md37mmqqd9pa2byaz4ly3q7pgdsqzk-python3.13-google-api-core-2.29.0/lib/python3.13/site-packages/google/api_core/grpc_helpers.py&quot;, line 77, in error_remapped_callable
    raise exceptions.from_grpc_error(exc) from exc
google.api_core.exceptions.ServiceUnavailable: 503 errors resolving monitoring.googleapis.com: [field:hostname lookup error:address lookup failed for monitoring.googleapis.com: Could not contact DNS servers]</pre>
