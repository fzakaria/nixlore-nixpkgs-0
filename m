From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robot-descriptions: 2.0.0 -> 3.0.0
Date: Wed, 15 Jul 2026 13:25:53 +0000
Message-ID: <542045.c4981092214@nixpkgs.nixlore.dev>
In-Reply-To: <542045@nixpkgs.nixlore.dev>
References: <542045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542045#issuecomment-4981092214
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542045`
Commit: `221afe9df1306643f5a5202e00194d2ff5f133f1`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.viser
- python314Packages.viser.dist

  :white_check_mark: 4 packages built:

- python313Packages.robot-descriptions
- python313Packages.robot-descriptions.dist
- python314Packages.robot-descriptions
- python314Packages.robot-descriptions.dist

---

Error logs: `x86_64-linux`

python313Packages.viser
<pre>
[plugin vite:singlefile] Inlining: index-D1sHY9ME.js
[plugin vite:singlefile] Inlining: style-C4pysC46.css
[compress-html] Using zstd with 26.7 KiB gzipped WASM decoder
[compress-html] index.html: 5876.4 KiB -&gt; 2820.4 KiB
computing gzip size...
build/index.html  2,888.09 kB │ gzip: 2,186.14 kB
✓ built in 12.94s
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built viser-1.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for viser-1.0.30-py3-none-any.whl
  - rich&lt;15.0.0,&gt;=13.3.3 not satisfied by version 15.0.0</pre>

python314Packages.viser
<pre>
[plugin vite:singlefile] Inlining: index-D1sHY9ME.js
[plugin vite:singlefile] Inlining: style-C4pysC46.css
[compress-html] Using zstd with 26.7 KiB gzipped WASM decoder
[compress-html] index.html: 5876.4 KiB -&gt; 2820.4 KiB
computing gzip size...
build/index.html  2,888.09 kB │ gzip: 2,186.14 kB
✓ built in 12.84s
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built viser-1.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for viser-1.0.30-py3-none-any.whl
  - rich&lt;15.0.0,&gt;=13.3.3 not satisfied by version 15.0.0</pre>
