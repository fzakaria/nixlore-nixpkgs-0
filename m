From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marisa: 0.3.0 -> 0.3.1
Date: Thu, 21 May 2026 17:31:01 +0000
Message-ID: <458247.c4510866731@nixpkgs.nixlore.dev>
In-Reply-To: <458247@nixpkgs.nixlore.dev>
References: <458247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458247#issuecomment-4510866731
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458247`
Commit: `5792087ba6ea61836e7c74bce2d76309b3fbb55b`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- angr-management
- python313Packages.binsync
- python314Packages.binsync

  :white_check_mark: 84 packages built:

- alpaca
- ark-pixel-font
- brise
- fcitx5-rime
- ibus-engines.rime
- libosmscout
- libretranslate (python313Packages.libretranslate)
- librime
- marisa
- newelle
- osmscout-server
- python313Packages.aioamazondevices
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.courlan
- python313Packages.epitran
- python313Packages.fastai
- python313Packages.kokoro
- python313Packages.langcodes
- python313Packages.language-data
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.marisa
- python313Packages.marisa-trie
- python313Packages.pixel-font-knife
- python313Packages.sectxt
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.trafilatura
- python313Packages.translatehtml
- python313Packages.unidata-blocks
- python313Packages.wikipedia2vec
- python313Packages.wordfreq
- python314Packages.aioamazondevices
- python314Packages.courlan
- python314Packages.epitran
- python314Packages.langcodes
- python314Packages.language-data
- python314Packages.marisa
- python314Packages.marisa-trie
- python314Packages.pixel-font-knife
- python314Packages.sectxt
- python314Packages.trafilatura
- python314Packages.unidata-blocks
- python314Packages.wikipedia2vec
- python314Packages.wordfreq
- rime-data
- rime-ls
- slobdict
- tests.home-assistant-components.alexa_devices
- tts
- upsies

---

aider-chat-full
<pre>adding &#x27;aider/website/docs/usage/voice.md&#x27;
adding &#x27;aider/website/docs/usage/watch.md&#x27;
adding &#x27;aider/website/share/index.md&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl</pre>

aider-chat-with-help
<pre>adding &#x27;aider/website/docs/usage/watch.md&#x27;
adding &#x27;aider/website/share/index.md&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - rsa not installed</pre>
