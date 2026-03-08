From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmh3: 5.2.0 -> 5.2.1
Date: Sun, 08 Mar 2026 17:59:36 +0000
Message-ID: <497865.c4019678934@nixpkgs.nixlore.dev>
In-Reply-To: <497865@nixpkgs.nixlore.dev>
References: <497865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497865#issuecomment-4019678934
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497865`
Commit: `2e5812b9b881a14006c8642bebbfa2c63cf4ae42`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- bbot
- bbot.dist
- exegol
- exegol.dist

  :white_check_mark: 61 packages built:

- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.google-cloud-spanner
- python313Packages.google-cloud-spanner.dist
- python313Packages.ipfshttpclient
- python313Packages.ipfshttpclient.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.mmh3
- python313Packages.mmh3.dist
- python313Packages.py-cid
- python313Packages.py-cid.dist
- python313Packages.py-multiaddr
- python313Packages.py-multiaddr.dist
- python313Packages.py-multihash
- python313Packages.py-multihash.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pytest-cid
- python313Packages.pytest-cid.dist
- python313Packages.storage3
- python313Packages.storage3.dist
- python313Packages.supabase
- python313Packages.supabase.dist
- python314Packages.fastembed
- python314Packages.fastembed.dist
- python314Packages.fireworks-ai
- python314Packages.fireworks-ai.dist
- python314Packages.google-cloud-spanner
- python314Packages.google-cloud-spanner.dist
- python314Packages.ipfshttpclient
- python314Packages.ipfshttpclient.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.mmh3
- python314Packages.mmh3.dist
- python314Packages.py-cid
- python314Packages.py-cid.dist
- python314Packages.py-multiaddr
- python314Packages.py-multiaddr.dist
- python314Packages.py-multihash
- python314Packages.py-multihash.dist
- python314Packages.pytest-cid
- python314Packages.pytest-cid.dist
- seagoat
- seagoat.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

bbot
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.7.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.7.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/4s1mazqx4kpv9nv1yvw4mdg2rw/bbot-2.7.2/dist /nix/var/nix/b/4s1mazqx4kpv9nv1yvw4mdg2rw/bbot-2.7.2
Unpacking to: unpacked/bbot-2.7.2...OK
Repacking wheel as ./bbot-2.7.2-py3-none-any.whl...OK
/nix/var/nix/b/4s1mazqx4kpv9nv1yvw4mdg2rw/bbot-2.7.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.7.2-py3-none-any.whl
  - websockets&lt;16.0.0,&gt;=14.0.0 not satisfied by version 16.0</pre>

exegol
<pre> - Adding exegol/utils/__init__.py -&gt; exegol/utils/__init__.py
 - Adding exegol/utils/argParse.py -&gt; exegol/utils/argParse.py
 - Adding exegol/utils/docs/eula.md -&gt; exegol/utils/docs/eula.md
 - Adding exegol/utils/imgsync/ImageScriptSync.py -&gt; exegol/utils/imgsync/ImageScriptSync.py
 - Adding exegol/utils/imgsync/__init__.py -&gt; exegol/utils/imgsync/__init__.py
 - Adding exegol/utils/imgsync/entrypoint.sh -&gt; exegol/utils/imgsync/entrypoint.sh
 - Adding exegol/utils/imgsync/spawn.sh -&gt; exegol/utils/imgsync/spawn.sh
 - Adding exegol-5.1.2.dist-info/RECORD -&gt; exegol-5.1.2.dist-info/RECORD
Successfully built exegol-5.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/1y2l8ay2z8fs58fss3l4df39rl/source/dist /nix/var/nix/b/1y2l8ay2z8fs58fss3l4df39rl/source
Unpacking to: unpacked/exegol-5.1.2...OK
Repacking wheel as ./exegol-5.1.2-py3-none-any.whl...OK
/nix/var/nix/b/1y2l8ay2z8fs58fss3l4df39rl/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for exegol-5.1.2-py3-none-any.whl
  - pydantic~=2.11.1 not satisfied by version 2.12.5</pre>
