From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typepy: 1.3.4 -> 2.0.0
Date: Sun, 17 May 2026 05:54:38 +0000
Message-ID: <518591.c4469527396@nixpkgs.nixlore.dev>
In-Reply-To: <518591@nixpkgs.nixlore.dev>
References: <518591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518591#issuecomment-4469527396
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518591`
Commit: `b59e7692096f5a2b19a0fd141ef9c5df99e77626`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :x: 50 packages failed to build:

- exo
- exo.dist
- python313Packages.dfdiskcache
- python313Packages.dfdiskcache.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mlx-vlm
- python313Packages.mlx-vlm.dist
- python313Packages.pytablewriter
- python313Packages.pytablewriter.dist
- python313Packages.pytest-md-report
- python313Packages.pytest-md-report.dist
- python313Packages.riscof
- python313Packages.riscof.dist
- python313Packages.riscv-isac
- python313Packages.riscv-isac.dist
- python313Packages.simplesqlite
- python313Packages.simplesqlite.dist
- python313Packages.sqliteschema
- python313Packages.sqliteschema.dist
- python313Packages.tabledata
- python313Packages.tabledata.dist
- python314Packages.dfdiskcache
- python314Packages.dfdiskcache.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.mlx-vlm
- python314Packages.mlx-vlm.dist
- python314Packages.pytablewriter
- python314Packages.pytablewriter.dist
- python314Packages.pytest-md-report
- python314Packages.pytest-md-report.dist
- python314Packages.riscof
- python314Packages.riscof.dist
- python314Packages.riscv-isac
- python314Packages.riscv-isac.dist
- python314Packages.simplesqlite
- python314Packages.simplesqlite.dist
- python314Packages.sqliteschema
- python314Packages.sqliteschema.dist
- python314Packages.tabledata
- python314Packages.tabledata.dist
- ramalama
- ramalama.dist
- sbomnix
- sbomnix.dist

  :white_check_mark: 8 packages built:

- python313Packages.dataproperty
- python313Packages.dataproperty.dist
- python313Packages.typepy
- python313Packages.typepy.dist
- python314Packages.dataproperty
- python314Packages.dataproperty.dist
- python314Packages.typepy
- python314Packages.typepy.dist

---

Error logs: `x86_64-linux`

python313Packages.tabledata
<pre>adding &#x27;tabledata/error.py&#x27;
adding &#x27;tabledata/normalizer.py&#x27;
adding &#x27;tabledata/py.typed&#x27;
adding &#x27;tabledata/_logger/__init__.py&#x27;
adding &#x27;tabledata/_logger/_logger.py&#x27;
adding &#x27;tabledata/_logger/_null_logger.py&#x27;
adding &#x27;tabledata-1.3.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;tabledata-1.3.4.dist-info/METADATA&#x27;
adding &#x27;tabledata-1.3.4.dist-info/WHEEL&#x27;
adding &#x27;tabledata-1.3.4.dist-info/top_level.txt&#x27;
adding &#x27;tabledata-1.3.4.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built tabledata-1.3.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tabledata-1.3.4-py3-none-any.whl
  - typepy&lt;2,&gt;=1.2.0 not satisfied by version 2.0.0</pre>
