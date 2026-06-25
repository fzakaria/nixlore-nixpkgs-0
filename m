From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nltk: 3.9.2 -> 3.9.4
Date: Thu, 25 Jun 2026 00:27:14 +0000
Message-ID: <534599.c4794760185@nixpkgs.nixlore.dev>
In-Reply-To: <534599@nixpkgs.nixlore.dev>
References: <534599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534599#issuecomment-4794760185
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534599`
Commit: `d4a9bb41f0923790cc10672b1cd8a6418ecdc363`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :x: 7 packages failed to build:

- paperless-ngx
- python313Packages.dataprep-ml
- python313Packages.mindsdb-evaluator
- python313Packages.type-infer
- python314Packages.dataprep-ml
- python314Packages.mindsdb-evaluator
- python314Packages.type-infer

  :white_check_mark: 78 packages built:

- aider-chat-full
- aider-chat-with-help
- datatrove
- devtoolbox
- exo
- mealie
- newelle
- open-webui
- poetryPlugins.poetry-audit-plugin
- python313Packages.cltk
- python313Packages.clu
- python313Packages.dm-sonnet
- python313Packages.g2pkk
- python313Packages.hakuin
- python313Packages.ingredient-parser-nlp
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
- python313Packages.lm-eval
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.niaarm
- python313Packages.nltk
- python313Packages.rouge-score
- safety-cli (python313Packages.safety)
- python313Packages.tensorflow-datasets
- python313Packages.textblob
- python313Packages.textstat
- python313Packages.ttstokenizer
- python313Packages.unstructured
- whisperx (python313Packages.whisperx)
- python313Packages.wiktextract
- python314Packages.g2pkk
- python314Packages.hakuin
- python314Packages.ingredient-parser-nlp
- python314Packages.lm-eval
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.niaarm
- python314Packages.nltk
- python314Packages.rouge-score
- python314Packages.safety
- python314Packages.textblob
- python314Packages.textstat
- python314Packages.ttstokenizer
- python314Packages.unstructured
- python314Packages.whisperx
- python314Packages.wiktextract
- ramalama
- streamcontroller
- tts
- unstructured-api

---

Error logs: `x86_64-linux`

paperless-ngx
<pre>12.10s call     src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status_container_detection
9.83s setup    src/documents/tests/test_api_filter_by_custom_fields.py::TestCustomFieldsSearch::test_gte
9.78s setup    src/documents/tests/test_api_documents.py::TestDocumentApi::test_create_wrong_endpoint
9.78s setup    src/documents/tests/test_admin.py::TestDocumentAdmin::test_created
9.58s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_rotate
8.97s call     src/documents/tests/test_migration_document_pages_count.py::TestMigrateDocumentPageCount::testDocumentPageCountMigrated
8.77s call     src/documents/tests/test_migration_document_pages_count.py::TestMigrateDocumentPageCountBackwards::test_remove_number_of_pages_to_page_count
8.59s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_force
8.56s call     src/documents/tests/test_management_consumer.py::TestConsumerPolling::test_slow_write_pdf
8.55s call     src/documents/tests/test_management_consumer.py::TestConsumerRecursivePolling::test_slow_write_incomplete
8.55s call     src/documents/tests/test_management_consumer.py::TestConsumerPolling::test_slow_write_and_move
8.55s call     src/documents/tests/test_management_consumer.py::TestConsumerPolling::test_slow_write_incomplete
8.55s call     src/documents/tests/test_management_consumer.py::TestConsumerRecursivePolling::test_slow_write_and_move
8.55s call     src/documents/tests/test_management_consumer.py::TestConsumerRecursivePolling::test_slow_write_pdf
7.94s call     src/documents/tests/test_migration_storage_path_template.py::TestMigrateStoragePathToTemplate::test_migrate_old_to_new_storage_path
7.55s call     src/documents/tests/test_management_consumer.py::TestConsumerPolling::test_mac_write
7.07s call     src/documents/tests/test_management_consumer.py::TestConsumer::test_mac_write
=========================== short test summary info ============================
FAILED src/documents/tests/test_classifier.py::test_preprocess_content - ValueError: Security Violation [CorpusReader]: Path /nix/store/09a17pbfwmr9...
1 failed, 1447 passed, 15 skipped, 39 warnings, 64 subtests passed in 531.71s (0:08:51)</pre>

python313Packages.type-infer
<pre>    from type_infer.rule_based.core import RuleBasedEngine
  File &quot;/nix/store/ynjf9xifnryq10hmi4zsqi7p4x575sq5-python3.13-type-infer-0.0.26/lib/python3.13/site-packages/type_infer/rule_based/core.py&quot;, line 14, in &lt;module&gt;
    from type_infer.rule_based.helpers import get_language_dist, analyze_sentences, get_identifier_description_mp
  File &quot;/nix/store/ynjf9xifnryq10hmi4zsqi7p4x575sq5-python3.13-type-infer-0.0.26/lib/python3.13/site-packages/type_infer/rule_based/helpers.py&quot;, line 22, in &lt;module&gt;
    stopwords.words(&#x27;english&#x27;)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^
  File &quot;/nix/store/88k3h26y9z7qdcrzjzj6kq9rf6w007p4-python3.13-nltk-3.9.4/lib/python3.13/site-packages/nltk/corpus/reader/wordlist.py&quot;, line 21, in words
    for line in line_tokenize(self.raw(fileids))
                              ~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/88k3h26y9z7qdcrzjzj6kq9rf6w007p4-python3.13-nltk-3.9.4/lib/python3.13/site-packages/nltk/corpus/reader/api.py&quot;, line 218, in raw
    with self.open(f) as fp:
         ~~~~~~~~~^^^
  File &quot;/nix/store/88k3h26y9z7qdcrzjzj6kq9rf6w007p4-python3.13-nltk-3.9.4/lib/python3.13/site-packages/nltk/corpus/reader/api.py&quot;, line 236, in open
    validate_path(path, context=&quot;CorpusReader&quot;, required_root=self._root)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/88k3h26y9z7qdcrzjzj6kq9rf6w007p4-python3.13-nltk-3.9.4/lib/python3.13/site-packages/nltk/pathsec.py&quot;, line 114, in validate_path
    raise ValueError(
        f&quot;Security Violation [{context}]: Path {target} escapes root {scoped_root}&quot;
    )
ValueError: Security Violation [CorpusReader]: Path /nix/store/09a17pbfwmr98jk25r7660xyay202hq2-stopwords-0-unstable-2024-07-29/corpora/stopwords/english escapes root /nix/store/lm49al8k8hyw8a5ksgakcq17c4x27h95-nltk-data-dir/corpora/stopwords</pre>

python314Packages.type-infer
<pre>    from type_infer.rule_based.core import RuleBasedEngine
  File &quot;/nix/store/l4hxv13l3zsmc23lfk329jhkjc375jx4-python3.14-type-infer-0.0.26/lib/python3.14/site-packages/type_infer/rule_based/core.py&quot;, line 14, in &lt;module&gt;
    from type_infer.rule_based.helpers import get_language_dist, analyze_sentences, get_identifier_description_mp
  File &quot;/nix/store/l4hxv13l3zsmc23lfk329jhkjc375jx4-python3.14-type-infer-0.0.26/lib/python3.14/site-packages/type_infer/rule_based/helpers.py&quot;, line 22, in &lt;module&gt;
    stopwords.words(&#x27;english&#x27;)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^
  File &quot;/nix/store/0s3fgkddsf1l5425k4sk3pfmk5pw25r5-python3.14-nltk-3.9.4/lib/python3.14/site-packages/nltk/corpus/reader/wordlist.py&quot;, line 21, in words
    for line in line_tokenize(self.raw(fileids))
                              ~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/0s3fgkddsf1l5425k4sk3pfmk5pw25r5-python3.14-nltk-3.9.4/lib/python3.14/site-packages/nltk/corpus/reader/api.py&quot;, line 218, in raw
    with self.open(f) as fp:
         ~~~~~~~~~^^^
  File &quot;/nix/store/0s3fgkddsf1l5425k4sk3pfmk5pw25r5-python3.14-nltk-3.9.4/lib/python3.14/site-packages/nltk/corpus/reader/api.py&quot;, line 236, in open
    validate_path(path, context=&quot;CorpusReader&quot;, required_root=self._root)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/0s3fgkddsf1l5425k4sk3pfmk5pw25r5-python3.14-nltk-3.9.4/lib/python3.14/site-packages/nltk/pathsec.py&quot;, line 114, in validate_path
    raise ValueError(
        f&quot;Security Violation [{context}]: Path {target} escapes root {scoped_root}&quot;
    )
ValueError: Security Violation [CorpusReader]: Path /nix/store/09a17pbfwmr98jk25r7660xyay202hq2-stopwords-0-unstable-2024-07-29/corpora/stopwords/english escapes root /nix/store/lm49al8k8hyw8a5ksgakcq17c4x27h95-nltk-data-dir/corpora/stopwords</pre>
