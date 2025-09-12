From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.app-model: 0.4.0 -> 0.5.0
Date: Fri, 12 Sep 2025 19:03:20 +0000
Message-ID: <442433.c3286509653@nixpkgs.nixlore.dev>
In-Reply-To: <442433@nixpkgs.nixlore.dev>
References: <442433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442433#issuecomment-3286509653
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442433`
Commit: `6c03c29a7962002e05bc6d598d799834a75ab6d2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)

  :white_check_mark: 4 packages built:

- python312Packages.app-model
- python312Packages.app-model.dist
- python313Packages.app-model
- python313Packages.app-model.dist

---

Error logs: `x86_64-linux`

napari
<pre>adding &#x27;napari_builtins/_tests/test_ndims_balls.py&#x27;
adding &#x27;napari_builtins/_tests/test_reader.py&#x27;
adding &#x27;napari_builtins/_tests/test_writer.py&#x27;
adding &#x27;napari_builtins/io/__init__.py&#x27;
adding &#x27;napari_builtins/io/_read.py&#x27;
adding &#x27;napari_builtins/io/_write.py&#x27;
adding &#x27;napari-0.6.3.dist-info/METADATA&#x27;
adding &#x27;napari-0.6.3.dist-info/WHEEL&#x27;
adding &#x27;napari-0.6.3.dist-info/entry_points.txt&#x27;
adding &#x27;napari-0.6.3.dist-info/top_level.txt&#x27;
adding &#x27;napari-0.6.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built napari-0.6.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for napari-0.6.3-py3-none-any.whl
  - app-model&lt;0.5.0,&gt;=0.4.0 not satisfied by version 0.5.0</pre>
