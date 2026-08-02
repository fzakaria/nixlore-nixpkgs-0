From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.gradio-client: 2.5.0 -> 2.6.0
Date: Sun, 02 Aug 2026 12:20:25 +0000
Message-ID: <548391.c5157811826@nixpkgs.nixlore.dev>
In-Reply-To: <548391@nixpkgs.nixlore.dev>
References: <548391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548391#issuecomment-5157811826
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548391`
Commit: `5f56f5cc9b34ed73fbd5106196cad20636d3c46f`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- rembg
- rembg.dist

  :white_check_mark: 12 packages built:

- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.hf-gradio
- python313Packages.hf-gradio.dist
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.hf-gradio
- python314Packages.hf-gradio.dist

---

Error logs: `x86_64-linux`

python313Packages.gradio
<pre>js/audio -&gt; dist
js/dataframe -&gt; dist
js/uploadbutton -&gt; dist
js/multimodaltextbox -&gt; dist
js/chatbot -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.22.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 2 minutes 12 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.22.0-py3-none-any.whl
  - huggingface-hub&lt;2.0,&gt;=1.16.0 not satisfied by version 1.10.2</pre>

python314Packages.gradio
<pre>js/audio -&gt; dist
js/dataframe -&gt; dist
js/uploadbutton -&gt; dist
js/multimodaltextbox -&gt; dist
js/chatbot -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.22.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 2 minutes 11 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.22.0-py3-none-any.whl
  - huggingface-hub&lt;2.0,&gt;=1.16.0 not satisfied by version 1.10.2</pre>
