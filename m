From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.extract-msg: 0.56.1 -> 0.57.0
Date: Sun, 25 Oct 2026 13:12:08 +0000
Message-ID: <578777.c6398077010@nixpkgs.nixlore.dev>
In-Reply-To: <578777@nixpkgs.nixlore.dev>
References: <578777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578777#issuecomment-6398077010
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578777`
Commit: `5bc665a86544c9c774086fb9f514d59272c947af`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- docling-serve
- python314Packages.docling-serve
- python313Packages.docling-serve

  ✅ 22 packages built:

- python313Packages.extract-msg
- python313Packages.mail-parser
- python313Packages.pymisp
- python313Packages.mailsuite
- python313Packages.parsedmarc
- python314Packages.extract-msg
- parsedmarc
- python314Packages.mail-parser
- python314Packages.mailsuite
- python314Packages.parsedmarc
- python314Packages.pymisp
- python314Packages.docling-slim
- python314Packages.docling-jobkit
- python314Packages.docling
- docling
- python314Packages.docling-mcp
- python314Packages.llama-index-readers-docling
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling
- python313Packages.docling-mcp
- python313Packages.llama-index-readers-docling

---

docling-serve
<pre>adding &#x27;docling_serve/tools/debug_ray_state.py&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/METADATA&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/WHEEL&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/top_level.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.29.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.29.0...OK
Repacking wheel as ./docling_serve-1.29.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.29.0-py3-none-any.whl
  - websockets&lt;17.0,&gt;=14.0 not satisfied by version 17.0.1</pre>
