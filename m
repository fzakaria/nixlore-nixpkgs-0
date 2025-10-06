From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-core: 2.48.2 -> 2.48.4
Date: Mon, 06 Oct 2025 00:07:14 +0000
Message-ID: <448942.c3369537044@nixpkgs.nixlore.dev>
In-Reply-To: <448942@nixpkgs.nixlore.dev>
References: <448942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448942#issuecomment-3369537044
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448942`
Commit: `6d47969fa560b6ed00fc9b1168f4e4018884b497`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist

  :white_check_mark: 16 packages built:

- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist

---

Error logs: `x86_64-linux`

python312Packages.docling-parse
<pre>Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
running egg_info
creating docling_parse.egg-info
writing docling_parse.egg-info/PKG-INFO
writing dependency_links to docling_parse.egg-info/dependency_links.txt
writing requirements to docling_parse.egg-info/requires.txt
writing top-level names to docling_parse.egg-info/top_level.txt
writing manifest file &#x27;docling_parse.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;docling_parse.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no files found matching &#x27;*.so&#x27; under directory &#x27;docling_parse&#x27;
warning: no files found matching &#x27;*.pyd&#x27; under directory &#x27;docling_parse&#x27;
warning: no files found matching &#x27;*.dll&#x27; under directory &#x27;docling_parse&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;docling_parse.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	cmake&lt;4.0.0,&gt;=3.27.0</pre>
