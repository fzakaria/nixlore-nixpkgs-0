From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyiceberg: allow rich 15
Date: Wed, 15 Jul 2026 03:02:42 +0000
Message-ID: <542007.c4976444427@nixpkgs.nixlore.dev>
In-Reply-To: <542007@nixpkgs.nixlore.dev>
References: <542007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542007#issuecomment-4976444427
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542007 --checkout commit`
Commit: `f4a1600ddc0261c166c4cfb7ed6cfe230a38765a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  :white_check_mark: 7 packages built:

- exegol
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase

---

python313Packages.daft
<pre>   Compiling daft-functions-binary v0.7.14 (/build/source/src/daft-functions-binary)
   Compiling daft-functions-serde v0.0.0 (/build/source/src/daft-functions-serde)
   Compiling tikv-jemalloc-ctl v0.6.1
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling tikv-jemallocator v0.6.1
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 10m 19s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 10 minutes 30 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0</pre>

python314Packages.daft
<pre>   Compiling daft-functions-serde v0.0.0 (/build/source/src/daft-functions-serde)
   Compiling daft-functions-binary v0.7.14 (/build/source/src/daft-functions-binary)
   Compiling tikv-jemalloc-ctl v0.6.1
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling tikv-jemallocator v0.6.1
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 10m 24s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 10 minutes 36 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0</pre>
