From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.llama-index-core: bundle punkt_tab and tiktoken encodings
Date: Tue, 27 Oct 2026 20:31:05 +0000
Message-ID: <579724.c6452836437@nixpkgs.nixlore.dev>
In-Reply-To: <579724@nixpkgs.nixlore.dev>
References: <579724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579724#issuecomment-6452836437
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579724`
Commit: `163c44838f34ac1ea153b1bc5331f2d6e828977a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- newelle

  ✅ 58 packages built:

- python313Packages.llama-index-core
- python313Packages.llama-cloud
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-cli
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-cli
- python314Packages.llama-index
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-node-parser-docling
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-legacy
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- paperless-ngx
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.llama-index-readers-docling

---

newelle
<pre>Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/rxlissm3dh6jvsyyhi1qkmbvv8xbykxl-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/rxlissm3dh6jvsyyhi1qkmbvv8xbykxl-newelle-1.5.0
checking for references to /build/ in /nix/store/rxlissm3dh6jvsyyhi1qkmbvv8xbykxl-newelle-1.5.0...
patching script interpreter paths in /nix/store/rxlissm3dh6jvsyyhi1qkmbvv8xbykxl-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/rxlissm3dh6jvsyyhi1qkmbvv8xbykxl-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/rxlissm3dh6jvsyyhi1qkmbvv8xbykxl-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/8280gf6l76z9gqb1hwk3c29ivskspjl2-ffmpeg-9.0.2-bin/bin</pre>
