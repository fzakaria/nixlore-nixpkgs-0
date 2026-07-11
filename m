From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.frictionless: 5.18.1 -> 5.19.0
Date: Sat, 11 Jul 2026 00:55:27 +0000
Message-ID: <540518.c4940912519@nixpkgs.nixlore.dev>
In-Reply-To: <540518@nixpkgs.nixlore.dev>
References: <540518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540518#issuecomment-4940912519
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540518`
Commit: `510e7f041f1239b8026d103380137f2e6e5b87f7`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- alpaca
- py-wacz (python314Packages.wacz)
- python313Packages.daft
- python313Packages.pandera
- python313Packages.svgdigitizer
- python313Packages.txtai
- python313Packages.wacz
- python314Packages.daft
- python314Packages.pandera
- python314Packages.svgdigitizer
- python314Packages.txtai

  :white_check_mark: 29 packages built:

- aider-chat-full
- aider-chat-with-help
- open-webui
- phonemizer (python314Packages.phonemizer)
- python313Packages.crawl4ai
- python313Packages.csvw
- python313Packages.frictionless
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.phonemizer
- python313Packages.segments
- python313Packages.sentence-transformers
- python314Packages.crawl4ai
- python314Packages.csvw
- python314Packages.frictionless
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.segments
- python314Packages.sentence-transformers
- vectorcode
- vimPlugins.vectorcode-nvim

---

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
