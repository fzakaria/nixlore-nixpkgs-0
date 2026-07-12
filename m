From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.seaborn: disable flaky test on Darwin
Date: Sun, 12 Jul 2026 18:34:46 +0000
Message-ID: <541124.c4952301534@nixpkgs.nixlore.dev>
In-Reply-To: <541124@nixpkgs.nixlore.dev>
References: <541124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541124#issuecomment-4952301534
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541124 --checkout commit`
Commit: `23c12980be11e7e08746b7bdb44b371d2d9e4e3c`

---
### `x86_64-linux`

  :x: 32 packages failed to build:

- alpaca
- optiland
- py-wacz (python314Packages.wacz)
- python313Packages.bambi
- python313Packages.daft
- python313Packages.fuzzytm
- python313Packages.inequality
- python313Packages.lida
- python313Packages.momepy
- python313Packages.niworkflows
- python313Packages.optiland
- python313Packages.pandera
- python313Packages.pyseries
- python313Packages.scanpy
- python313Packages.svgdigitizer
- python313Packages.swcgeom
- python313Packages.txtai
- python313Packages.wacz
- python313Packages.ydata-profiling
- python314Packages.daft
- python314Packages.fuzzytm
- python314Packages.inequality
- python314Packages.lida
- python314Packages.momepy
- python314Packages.niworkflows
- python314Packages.optiland
- python314Packages.pandera
- python314Packages.pyseries
- python314Packages.scanpy
- python314Packages.svgdigitizer
- python314Packages.swcgeom
- python314Packages.txtai

  :white_check_mark: 53 packages built:

- aider-chat-full
- aider-chat-with-help
- amd-debug-tools
- obliteratus
- open-webui
- phonemizer (python314Packages.phonemizer)
- phylophlan
- python313Packages.aerosandbox
- python313Packages.crawl4ai
- python313Packages.csvw
- python313Packages.frictionless
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.neuralfoil
- python313Packages.phonemizer
- python313Packages.pingouin
- python313Packages.pycm
- python313Packages.pyfume
- python313Packages.scikit-posthocs
- python313Packages.seaborn
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.simpful
- python313Packages.sphinx-gallery
- python313Packages.ultralytics
- python314Packages.aerosandbox
- python314Packages.crawl4ai
- python314Packages.csvw
- python314Packages.frictionless
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.neuralfoil
- python314Packages.pingouin
- python314Packages.pycm
- python314Packages.pyfume
- python314Packages.scikit-posthocs
- python314Packages.seaborn
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.simpful
- sphinx-gallery (python314Packages.sphinx-gallery)
- ultralytics (python314Packages.ultralytics)
- vectorcode
- vimPlugins.vectorcode-nvim
- visidata

---

Error logs: `x86_64-linux`

python313Packages.svgdigitizer
<pre>adding &#x27;svgdigitizer/assets/template_basic.svg&#x27;
adding &#x27;svgdigitizer/electrochemistry/__init__.py&#x27;
adding &#x27;svgdigitizer/electrochemistry/cv.py&#x27;
adding &#x27;svgdigitizer/test/__init__.py&#x27;
adding &#x27;svgdigitizer/test/cli.py&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/METADATA&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/WHEEL&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/entry_points.txt&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/top_level.txt&#x27;
adding &#x27;svgdigitizer-0.14.4.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built svgdigitizer-0.14.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for svgdigitizer-0.14.4-py3-none-any.whl
  - astropy&lt;8,&gt;=5 not satisfied by version 8.0.0</pre>

python313Packages.swcgeom
<pre>adding &#x27;swcgeom/utils/plotter_3d.py&#x27;
adding &#x27;swcgeom/utils/renderer.py&#x27;
adding &#x27;swcgeom/utils/sdf.py&#x27;
adding &#x27;swcgeom/utils/solid_geometry.py&#x27;
adding &#x27;swcgeom/utils/transforms.py&#x27;
adding &#x27;swcgeom/utils/volumetric_object.py&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/METADATA&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/WHEEL&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/top_level.txt&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built swcgeom-0.21.5-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for swcgeom-0.21.5-cp313-cp313-linux_x86_64.whl
  - imagecodecs==2026.3.6 not satisfied by version 2026.6.26</pre>

python314Packages.swcgeom
<pre>adding &#x27;swcgeom/utils/plotter_3d.py&#x27;
adding &#x27;swcgeom/utils/renderer.py&#x27;
adding &#x27;swcgeom/utils/sdf.py&#x27;
adding &#x27;swcgeom/utils/solid_geometry.py&#x27;
adding &#x27;swcgeom/utils/transforms.py&#x27;
adding &#x27;swcgeom/utils/volumetric_object.py&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/METADATA&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/WHEEL&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/top_level.txt&#x27;
adding &#x27;swcgeom-0.21.5.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built swcgeom-0.21.5-cp314-cp314-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for swcgeom-0.21.5-cp314-cp314-linux_x86_64.whl
  - imagecodecs==2026.3.6 not satisfied by version 2026.6.26</pre>
