From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h3, h3_3: fix build with cmake4
Date: Tue, 21 Oct 2025 13:19:15 +0000
Message-ID: <454194.c3426609235@nixpkgs.nixlore.dev>
In-Reply-To: <454194@nixpkgs.nixlore.dev>
References: <454194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454194#issuecomment-3426609235
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454194`
Commit: [`43fcec5186ca28285f480aa692b35664fd640f56`](https://github.com/NixOS/nixpkgs/commit/43fcec5186ca28285f480aa692b35664fd640f56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43fcec5186ca28285f480aa692b35664fd640f56..pull/454194/head))
Merge: [`14896706077197f5f1cde34abe2f2a632b93c1e7`](https://github.com/NixOS/nixpkgs/commit/14896706077197f5f1cde34abe2f2a632b93c1e7)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18684859919

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist

  :white_check_mark: 14 packages built:

- h3 (h3_3)
- h3.dev (h3_3.dev)
- h3_4
- h3_4.dev
- postgresql13Packages.h3-pg
- postgresql14Packages.h3-pg
- postgresql15Packages.h3-pg
- postgresql16Packages.h3-pg
- postgresqlPackages.h3-pg (postgresql17Packages.h3-pg)
- postgresql18Packages.h3-pg
- python312Packages.h3
- python312Packages.h3.dist
- python313Packages.h3
- python313Packages.h3.dist

---

Error logs: `x86_64-linux`

python312Packages.timezonefinder
<pre>adding &#x27;timezonefinder/flatbuf/shortcut_schema.fbs&#x27;
adding &#x27;timezonefinder/flatbuf/shortcut_utils.py&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.c&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.h&#x27;
adding &#x27;timezonefinder-8.0.0.data/data/DATA_LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/METADATA&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/WHEEL&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/top_level.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built timezonefinder-8.0.0-cp312-cp312-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for timezonefinder-8.0.0-cp312-cp312-linux_x86_64.whl
  - cffi&lt;2,&gt;=1.15.1 not satisfied by version 2.0.0</pre>

python313Packages.timezonefinder
<pre>adding &#x27;timezonefinder/flatbuf/shortcut_schema.fbs&#x27;
adding &#x27;timezonefinder/flatbuf/shortcut_utils.py&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.c&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.h&#x27;
adding &#x27;timezonefinder-8.0.0.data/data/DATA_LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/METADATA&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/WHEEL&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/top_level.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built timezonefinder-8.0.0-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for timezonefinder-8.0.0-cp313-cp313-linux_x86_64.whl
  - cffi&lt;2,&gt;=1.15.1 not satisfied by version 2.0.0</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist

  :white_check_mark: 14 packages built:

- h3 (h3_3)
- h3.dev (h3_3.dev)
- h3_4
- h3_4.dev
- postgresql13Packages.h3-pg
- postgresql14Packages.h3-pg
- postgresql15Packages.h3-pg
- postgresql16Packages.h3-pg
- postgresqlPackages.h3-pg (postgresql17Packages.h3-pg)
- postgresql18Packages.h3-pg
- python312Packages.h3
- python312Packages.h3.dist
- python313Packages.h3
- python313Packages.h3.dist

---

Error logs: `aarch64-linux`

python312Packages.timezonefinder
<pre>adding &#x27;timezonefinder/flatbuf/shortcut_schema.fbs&#x27;
adding &#x27;timezonefinder/flatbuf/shortcut_utils.py&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.c&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.h&#x27;
adding &#x27;timezonefinder-8.0.0.data/data/DATA_LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/METADATA&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/WHEEL&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/top_level.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built timezonefinder-8.0.0-cp312-cp312-linux_aarch64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for timezonefinder-8.0.0-cp312-cp312-linux_aarch64.whl
  - cffi&lt;2,&gt;=1.15.1 not satisfied by version 2.0.0</pre>

python313Packages.timezonefinder
<pre>adding &#x27;timezonefinder/flatbuf/shortcut_schema.fbs&#x27;
adding &#x27;timezonefinder/flatbuf/shortcut_utils.py&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.c&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.h&#x27;
adding &#x27;timezonefinder-8.0.0.data/data/DATA_LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/METADATA&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/WHEEL&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/top_level.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built timezonefinder-8.0.0-cp313-cp313-linux_aarch64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for timezonefinder-8.0.0-cp313-cp313-linux_aarch64.whl
  - cffi&lt;2,&gt;=1.15.1 not satisfied by version 2.0.0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist

  :white_check_mark: 14 packages built:

- h3 (h3_3)
- h3.dev (h3_3.dev)
- h3_4
- h3_4.dev
- postgresql13Packages.h3-pg
- postgresql14Packages.h3-pg
- postgresql15Packages.h3-pg
- postgresql16Packages.h3-pg
- postgresqlPackages.h3-pg (postgresql17Packages.h3-pg)
- postgresql18Packages.h3-pg
- python312Packages.h3
- python312Packages.h3.dist
- python313Packages.h3
- python313Packages.h3.dist

---

Error logs: `x86_64-darwin`

python312Packages.timezonefinder
<pre>adding &#x27;timezonefinder/flatbuf/shortcut_schema.fbs&#x27;
adding &#x27;timezonefinder/flatbuf/shortcut_utils.py&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.c&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.h&#x27;
adding &#x27;timezonefinder-8.0.0.data/data/DATA_LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/METADATA&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/WHEEL&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/top_level.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built timezonefinder-8.0.0-cp312-cp312-macosx_11_0_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for timezonefinder-8.0.0-cp312-cp312-macosx_11_0_x86_64.whl
  - cffi&lt;2,&gt;=1.15.1 not satisfied by version 2.0.0</pre>

python313Packages.timezonefinder
<pre>adding &#x27;timezonefinder/flatbuf/shortcut_schema.fbs&#x27;
adding &#x27;timezonefinder/flatbuf/shortcut_utils.py&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.c&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.h&#x27;
adding &#x27;timezonefinder-8.0.0.data/data/DATA_LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/METADATA&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/WHEEL&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/top_level.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built timezonefinder-8.0.0-cp313-cp313-macosx_11_0_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for timezonefinder-8.0.0-cp313-cp313-macosx_11_0_x86_64.whl
  - cffi&lt;2,&gt;=1.15.1 not satisfied by version 2.0.0</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.timezonefinder
- python312Packages.timezonefinder.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist

  :white_check_mark: 14 packages built:

- h3 (h3_3)
- h3.dev (h3_3.dev)
- h3_4
- h3_4.dev
- postgresql13Packages.h3-pg
- postgresql14Packages.h3-pg
- postgresql15Packages.h3-pg
- postgresql16Packages.h3-pg
- postgresqlPackages.h3-pg (postgresql17Packages.h3-pg)
- postgresql18Packages.h3-pg
- python312Packages.h3
- python312Packages.h3.dist
- python313Packages.h3
- python313Packages.h3.dist

---

Error logs: `aarch64-darwin`

python312Packages.timezonefinder
<pre>adding &#x27;timezonefinder/flatbuf/shortcut_schema.fbs&#x27;
adding &#x27;timezonefinder/flatbuf/shortcut_utils.py&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.c&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.h&#x27;
adding &#x27;timezonefinder-8.0.0.data/data/DATA_LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/METADATA&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/WHEEL&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/top_level.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built timezonefinder-8.0.0-cp312-cp312-macosx_11_0_arm64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for timezonefinder-8.0.0-cp312-cp312-macosx_11_0_arm64.whl
  - cffi&lt;2,&gt;=1.15.1 not satisfied by version 2.0.0</pre>

python313Packages.timezonefinder
<pre>adding &#x27;timezonefinder/flatbuf/shortcut_schema.fbs&#x27;
adding &#x27;timezonefinder/flatbuf/shortcut_utils.py&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.c&#x27;
adding &#x27;timezonefinder/inside_poly_extension/inside_polygon_int.h&#x27;
adding &#x27;timezonefinder-8.0.0.data/data/DATA_LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/METADATA&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/WHEEL&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/top_level.txt&#x27;
adding &#x27;timezonefinder-8.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built timezonefinder-8.0.0-cp313-cp313-macosx_11_0_arm64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for timezonefinder-8.0.0-cp313-cp313-macosx_11_0_arm64.whl
  - cffi&lt;2,&gt;=1.15.1 not satisfied by version 2.0.0</pre>
