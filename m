From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nextdns: 5.0.1 -> 5.1.0
Date: Wed, 30 Sep 2026 19:57:42 +0000
Message-ID: <568757.c5918626956@nixpkgs.nixlore.dev>
In-Reply-To: <568757@nixpkgs.nixlore.dev>
References: <568757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568757#issuecomment-5918626956
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568757`
Commit: `18498ec0d05bc638dca16258d7bf626ed2c959f6`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.nextdns

  ✅ 2 packages built:

- python313Packages.nextdns
- python314Packages.nextdns

---

tests.home-assistant-components.nextdns
<pre> OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest tests/components/nextdns --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/nextdns/conftest.py&#x27;.
tests/components/nextdns/conftest.py:42: in &lt;module&gt;
    SETTINGS = Settings(**load_json_object_fixture(&quot;settings.json&quot;, DOMAIN))
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   TypeError: Settings.__init__() missing 5 required positional arguments: &#x27;block_data_drop_services&#x27;, &#x27;block_decentralized_web_gateways&#x27;, &#x27;block_free_hosting_domains&#x27;, &#x27;block_residential_hosting&#x27;, and &#x27;block_tunneling_endpoints&#x27;</pre>
