From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spacy: 3.8.16 -> 3.8.19
Date: Fri, 30 Oct 2026 18:31:06 +0000
Message-ID: <580811.c6530532168@nixpkgs.nixlore.dev>
In-Reply-To: <580811@nixpkgs.nixlore.dev>
References: <580811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580811#issuecomment-6530532168
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580811 --checkout commit`
Commit: `ddefc0b3e6c9e1f66d05d135e3e7d6e38a61664d`

---
### `aarch64-darwin`

  ❌ 87 packages failed to build:

- libretranslate
- python313Packages.cltk
- python313Packages.fastai
- python313Packages.argostranslate
- python313Packages.argos-translate-files
- python313Packages.kokoro
- python313Packages.llama-cloud
- paperless-ngx
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-cli
- python313Packages.llama-index
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.pysbd
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.llama-index-readers-txtai
- python313Packages.textnets
- python313Packages.translatehtml
- python313Packages.llama-index-readers-docling
- python313Packages.textacy
- python314Packages.cltk
- python313Packages.llama-index-core
- python314Packages.fastai
- python314Packages.libretranslate
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python314Packages.argos-translate-files
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-json
- python314Packages.kokoro
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.pysbd
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.argostranslate
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- python314Packages.llama-index-readers-file
- python314Packages.translatehtml
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.llama-index-readers-s3

---

python313Packages.spacy
<pre>lib/python3.13/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.13/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.13/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.13/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.13/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.13/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.13/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
  /nix/store/p2khm6wdkjzs90wbz0y3cm5rvjag2ym7-python3.13-spacy-3.8.19/lib/python3.13/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13: PytestUnknownMarkWarning: Unknown pytest.mark.issue - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.issue(1868)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lib/python3.13/site-packages/spacy/tests/test_language.py::test_language_pipe[2] - AttributeError: Can&#x27;t get local object &#x27;test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt;&#x27;
FAILED lib/python3.13/site-packages/spacy/tests/test_language.py::test_language_pipe_stream[2] - AttributeError: Can&#x27;t get local object &#x27;test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt;&#x27;
FAILED lib/python3.13/site-packages/spacy/tests/test_language.py::test_language_pipe_error_handler[2] - AttributeError: Can&#x27;t get local object &#x27;test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt;&#x27;
FAILED lib/python3.13/site-packages/spacy/tests/test_language.py::test_language_pipe_error_handler_custom[2] - AttributeError: Can&#x27;t get local object &#x27;test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt;&#x27;
FAILED lib/python3.13/site-packages/spacy/tests/test_language.py::test_language_pipe_error_handler_input_as_tuples[2] - AttributeError: Can&#x27;t get local object &#x27;test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt;&#x27;
FAILED lib/python3.13/site-packages/spacy/tests/test_language.py::test_language_pipe_error_handler_pipe[2] - AttributeError: Can&#x27;t get local object &#x27;test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt;&#x27;
FAILED lib/python3.13/site-packages/spacy/tests/test_language.py::test_language_pipe_error_handler_make_doc_actual[2] - AttributeError: Can&#x27;t get local object &#x27;test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt;&#x27;
= 7 failed, 3581 passed, 565 skipped, 25 xfailed, 6 xpassed, 2112 warnings in 36.42s =</pre>

python314Packages.spacy
<pre>lib/python3.14/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.14/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.14/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.14/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.14/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
lib/python3.14/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13
  /nix/store/b9n1x2hq0gwasdn70kci882aw9vayny9-python3.14-spacy-3.8.19/lib/python3.14/site-packages/spacy/tests/vocab_vectors/test_vocab_api.py:13: PytestUnknownMarkWarning: Unknown pytest.mark.issue - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.issue(1868)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lib/python3.14/site-packages/spacy/tests/pipeline/test_span_ruler.py::test_span_ruler_multiprocessing[1] - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function test_doc_retokenize_merge_extension_attrs_invalid.&lt;locals&gt;.&lt;lambda&gt; at 0x10f2bbc10&gt;
when serializing tuple item 2
when serializing dict item &#x27;a&#x27;
when serializing tuple item 0
when serializing tuple item 4
when serializing dict item &#x27;_args&#x27;
when serializing multiprocessing.context.Process state
when serializing multiprocessing.context.Process object
= 1 failed, 3586 passed, 565 skipped, 23 xfailed, 8 xpassed, 2112 warnings in 53.27s =</pre>
