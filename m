From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.graph-tool: 3.8 -> 3.9
Date: Wed, 07 Oct 2026 21:33:30 +0000
Message-ID: <570634.c6047287860@nixpkgs.nixlore.dev>
In-Reply-To: <570634@nixpkgs.nixlore.dev>
References: <570634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570634#issuecomment-6047287860
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570634`
Commit: `7a16f2e1157874d0805806cb78601cf27fec247d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.graph-tool

  ✅ 1 package built:

- python314Packages.graph-tool

---

python313Packages.graph-tool
<pre>  CXX      src/graph/generation/libgraph_tool_generation_la-graph_triangulation.lo
  CXX      src/graph/inference/blockmodel/libgraph_tool_inference_la-em.lo
  CXX      src/graph/inference/blockmodel/libgraph_tool_inference_la-exhaustive.lo
  CXX      src/graph/inference/blockmodel/libgraph_tool_inference_la-gibbs.lo
  CXX      src/graph/inference/blockmodel/libgraph_tool_inference_la-imp.lo
  CXX      src/graph/inference/blockmodel/libgraph_tool_inference_la-marginals.lo
  CXX      src/graph/inference/blockmodel/libgraph_tool_inference_la-mcmc.lo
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
make[1]: Leaving directory &#x27;/build/graph-tool-3.9&#x27;
make: *** [Makefile:2235: all] Error 2</pre>
