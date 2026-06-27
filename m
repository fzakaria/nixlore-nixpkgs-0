From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awscli2: 2.34.24 -> 2.35.11
Date: Sat, 27 Jun 2026 14:04:23 +0000
Message-ID: <536046.c4818238063@nixpkgs.nixlore.dev>
In-Reply-To: <536046@nixpkgs.nixlore.dev>
References: <536046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536046#issuecomment-4818238063
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536046`
Commit: `1639f596fd48c9330c47704faccf2a696ad73493`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.kserve

  :x: 2 packages failed to build:

- git-remote-codecommit
- liquidsoap

  :white_check_mark: 64 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- awscli2
- bash-my-aws
- libretranslate (python313Packages.libretranslate)
- newelle
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.bpemb
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.fuzzytm
- python313Packages.gensim
- python313Packages.kokoro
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
- python313Packages.natasha
- python313Packages.navec
- python313Packages.slovnet
- python313Packages.smart-open
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.weasel
- tts

---

git-remote-codecommit
<pre>&gt;   from botocore.hooks import HierarchicalEmitter, PrefixTrie
E   ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/store/kndhmq561dzm0favf6v5q701jqvg6xdp-python3.13-botocore-1.42.31/lib/python3.13/site-packages/botocore/hooks.py)

/nix/store/mv6cwdvivvqif6rhmfd0jn0rf2iryaa4-awscli2-2.35.11/lib/python3.13/site-packages/awscli/lazy_emitter.py:26: ImportError
=========================== short test summary info ============================
FAILED test/context_test.py::test_without_profile - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_invalid_region - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_profile - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_multiple_profiles - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_region - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_bad_region - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_github - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_gov_region - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_different_partition - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_profile_and_region - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_nonexistant_profile - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_unset_region - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_without_credentials - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
FAILED test/context_test.py::test_with_assume_role_provider - ImportError: cannot import name &#x27;PrefixTrie&#x27; from &#x27;botocore.hooks&#x27; (/nix/st...
========================= 14 failed, 9 passed in 0.91s =========================</pre>
