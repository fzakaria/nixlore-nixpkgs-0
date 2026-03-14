From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.llama-cloud: 0.1.45 -> 1.6.0; upgrade dependents; drop deprecated packages
Date: Sat, 14 Mar 2026 15:35:34 +0000
Message-ID: <499644.c4060728674@nixpkgs.nixlore.dev>
In-Reply-To: <499644@nixpkgs.nixlore.dev>
References: <499644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499644#issuecomment-4060728674
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looks like this would break a few things.

## `nixpkgs-review` result for [#499644](https://github.com/NixOS/nixpkgs/pull/499644)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499644`
Commit: [`b912c96ea56b85807dc1f05a5cec44cf9302aa2d`](https://github.com/NixOS/nixpkgs/commit/b912c96ea56b85807dc1f05a5cec44cf9302aa2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b912c96ea56b85807dc1f05a5cec44cf9302aa2d..pull/499644/head))
Merge: [`71dc62c7acd24bf07847e4f2056606c9330e887f`](https://github.com/NixOS/nixpkgs/commit/71dc62c7acd24bf07847e4f2056606c9330e887f)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/23089852950

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist

  :white_check_mark: 4 packages built:

- python313Packages.llama-cloud
- python313Packages.llama-cloud.dist
- python314Packages.llama-cloud
- python314Packages.llama-cloud.dist

---

Error logs: `x86_64-linux`

python313Packages.llama-cloud-services
<pre>  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/id44jlfkzijy766g2a8v1xv9mfa53jsc-python3.13-llama-cloud-services-0.6.94/lib/python3.13/site-packages/llama_cloud_services/__init__.py&quot;, line 2, in &lt;module&gt;
    from llama_cloud_services.extract import LlamaExtract, ExtractionAgent
  File &quot;/nix/store/id44jlfkzijy766g2a8v1xv9mfa53jsc-python3.13-llama-cloud-services-0.6.94/lib/python3.13/site-packages/llama_cloud_services/extract/__init__.py&quot;, line 1, in &lt;module&gt;
    from llama_cloud_services.extract.extract import (
    ...&lt;5 lines&gt;...
    )
  File &quot;/nix/store/id44jlfkzijy766g2a8v1xv9mfa53jsc-python3.13-llama-cloud-services-0.6.94/lib/python3.13/site-packages/llama_cloud_services/extract/extract.py&quot;, line 17, in &lt;module&gt;
    from llama_cloud import (
    ...&lt;10 lines&gt;...
    )
ImportError: cannot import name &#x27;ExtractAgent&#x27; from &#x27;llama_cloud&#x27; (/nix/store/sd1qqkp47g7vg991qjrdbdffvijkhb9c-python3.13-llama-cloud-1.6.0/lib/python3.13/site-packages/llama_cloud/__init__.py)</pre>

python313Packages.llama-index-indices-managed-llama-cloud
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/favn1nw3vgnffz9pmhfsh5cz4m2pvcvr-python3.13-llama-index-indices-managed-llama-cloud-0.9.4/lib/python3.13/site-packages/llama_index/indices/managed/llama_cloud/__init__.py&quot;, line 1, in &lt;module&gt;
    from llama_index.indices.managed.llama_cloud.base import LlamaCloudIndex
  File &quot;/nix/store/favn1nw3vgnffz9pmhfsh5cz4m2pvcvr-python3.13-llama-index-indices-managed-llama-cloud-0.9.4/lib/python3.13/site-packages/llama_index/indices/managed/llama_cloud/base.py&quot;, line 17, in &lt;module&gt;
    from llama_cloud import (
    ...&lt;11 lines&gt;...
    )
ImportError: cannot import name &#x27;ManagedIngestionStatusResponse&#x27; from &#x27;llama_cloud&#x27; (/nix/store/sd1qqkp47g7vg991qjrdbdffvijkhb9c-python3.13-llama-cloud-1.6.0/lib/python3.13/site-packages/llama_cloud/__init__.py)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist

  :white_check_mark: 4 packages built:

- python313Packages.llama-cloud
- python313Packages.llama-cloud.dist
- python314Packages.llama-cloud
- python314Packages.llama-cloud.dist

---

Error logs: `aarch64-darwin`

python313Packages.llama-cloud-services
<pre>  File &quot;/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/2d7638g6isydkkjim9bpmcbjsz4x7bd4-python3.13-llama-cloud-services-0.6.94/lib/python3.13/site-packages/llama_cloud_services/__init__.py&quot;, line 2, in &lt;module&gt;
    from llama_cloud_services.extract import LlamaExtract, ExtractionAgent
  File &quot;/nix/store/2d7638g6isydkkjim9bpmcbjsz4x7bd4-python3.13-llama-cloud-services-0.6.94/lib/python3.13/site-packages/llama_cloud_services/extract/__init__.py&quot;, line 1, in &lt;module&gt;
    from llama_cloud_services.extract.extract import (
    ...&lt;5 lines&gt;...
    )
  File &quot;/nix/store/2d7638g6isydkkjim9bpmcbjsz4x7bd4-python3.13-llama-cloud-services-0.6.94/lib/python3.13/site-packages/llama_cloud_services/extract/extract.py&quot;, line 17, in &lt;module&gt;
    from llama_cloud import (
    ...&lt;10 lines&gt;...
    )
ImportError: cannot import name &#x27;ExtractAgent&#x27; from &#x27;llama_cloud&#x27; (/nix/store/kgrw32nqd2nzh6zx7difwf32jb0fjqd6-python3.13-llama-cloud-1.6.0/lib/python3.13/site-packages/llama_cloud/__init__.py)</pre>

python313Packages.llama-index-indices-managed-llama-cloud
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/87d5k26lcaazkvkkknszmjipz13lpp8w-python3.13-llama-index-indices-managed-llama-cloud-0.9.4/lib/python3.13/site-packages/llama_index/indices/managed/llama_cloud/__init__.py&quot;, line 1, in &lt;module&gt;
    from llama_index.indices.managed.llama_cloud.base import LlamaCloudIndex
  File &quot;/nix/store/87d5k26lcaazkvkkknszmjipz13lpp8w-python3.13-llama-index-indices-managed-llama-cloud-0.9.4/lib/python3.13/site-packages/llama_index/indices/managed/llama_cloud/base.py&quot;, line 17, in &lt;module&gt;
    from llama_cloud import (
    ...&lt;11 lines&gt;...
    )
ImportError: cannot import name &#x27;ManagedIngestionStatusResponse&#x27; from &#x27;llama_cloud&#x27; (/nix/store/kgrw32nqd2nzh6zx7difwf32jb0fjqd6-python3.13-llama-cloud-1.6.0/lib/python3.13/site-packages/llama_cloud/__init__.py)</pre>
