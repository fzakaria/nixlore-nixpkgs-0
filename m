From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nextdns: 5.2.0 -> 5.3.0
Date: Thu, 03 Dec 2026 09:02:08 +0000
Message-ID: <596994.c7373081770@nixpkgs.nixlore.dev>
In-Reply-To: <596994@nixpkgs.nixlore.dev>
References: <596994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596994#issuecomment-7373081770
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596994`
Commit: `51c658bf603166660c31aa7a0f7549deef62d84f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.nextdns

  ✅ 2 packages built:

- python314Packages.nextdns
- python313Packages.nextdns

---

tests.home-assistant-components.nextdns
<pre>Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: pytestcachePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestcachePhase&quot; }
Running phase: pytestRemoveBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestRemoveBytecodePhase&quot; }
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest tests/components/nextdns --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/nextdns/conftest.py&#x27;.
tests/components/nextdns/conftest.py:41: in &lt;module&gt;
    SETTINGS = Settings(**load_json_object_fixture(&quot;settings.json&quot;, DOMAIN))
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   TypeError: Settings.__init__() missing 2 required positional arguments: &#x27;block_rotating_ad_domains&#x27; and &#x27;block_algorithmically_generated_domains&#x27;</pre>
