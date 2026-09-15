From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graph-tool: 3.6 -> 3.7
Date: Tue, 15 Sep 2026 15:33:50 +0000
Message-ID: <557952.c5683127987@nixpkgs.nixlore.dev>
In-Reply-To: <557952@nixpkgs.nixlore.dev>
References: <557952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557952#issuecomment-5683127987
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557952`
Commit: `1fa37338f2e52dca29e7862ad6a5790c018973b5`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.graph-tool
- python314Packages.graph-tool

---

python313Packages.graph-tool
<pre>  CXX      src/graph/inference/blockmodel/libgraph_tool_inference_la-mcmc.lo
  CXX      src/graph/inference/blockmodel/libgraph_tool_inference_la-multiflip_mcmc.lo
  CXX      src/graph/inference/blockmodel/libgraph_tool_inference_la-multilevel_mcmc.lo
  CXX      src/graph/inference/blockmodel/layered/libgraph_tool_inference_la-spec.lo
  CXX      src/graph/inference/blockmodel/layered/libgraph_tool_inference_la-exhaustive.lo
  CXX      src/graph/inference/blockmodel/layered/libgraph_tool_inference_la-gibbs.lo
  CXX      src/graph/inference/blockmodel/layered/libgraph_tool_inference_la-mcmc.lo
  CXX      src/graph/inference/blockmodel/layered/libgraph_tool_inference_la-multiflip_mcmc.lo
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[1]: *** [Makefile:4797: src/graph/generation/libgraph_tool_generation_la-graph_merge.lo] Error 1
make[1]: *** Waiting for unfinished jobs....
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[1]: *** [Makefile:4804: src/graph/generation/libgraph_tool_generation_la-graph_merge_imp.lo] Error 1
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[1]: *** [Makefile:4811: src/graph/generation/libgraph_tool_generation_la-graph_merge_eprop.lo] Error 1
make[1]: Leaving directory &#x27;/build/graph-tool-3.7&#x27;
make: *** [Makefile:2235: all] Error 2</pre>
