From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] python3Packages.nltk: 3.9.4 -> 3.10.3
Date: Sun, 06 Sep 2026 22:13:07 +0000
Message-ID: <560686.r5126779561@nixpkgs.nixlore.dev>
In-Reply-To: <560686@nixpkgs.nixlore.dev>
References: <560686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560686#pullrequestreview-5126779561
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like `paperless-ngx` will need a bump (or to be convinced this is fine)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560686`
Commit: `5db625a9b2ca5715f71164e9547ba8f6eda489e0`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- exo
- python313Packages.torchrl

  :x: 1 package failed to build:

- paperless-ngx

  :white_check_mark: 202 packages built:

- aider-chat-full
- aider-chat-with-help
- datatrove
- devtoolbox
- mealie
- newelle
- nltk-data.abc
- nltk-data.alpino
- nltk-data.averaged-perceptron-tagger
- nltk-data.averaged-perceptron-tagger-eng
- nltk-data.averaged-perceptron-tagger-ru
- nltk-data.averaged-perceptron-tagger-rus
- nltk-data.basque-grammars
- nltk-data.bcp47
- nltk-data.biocreative-ppi
- nltk-data.bllip-wsj-no-aux
- nltk-data.book-grammars
- nltk-data.brown
- nltk-data.brown-tei
- nltk-data.cess-cat
- nltk-data.cess-esp
- nltk-data.chat80
- nltk-data.city-database
- nltk-data.cmudict
- nltk-data.comparative-sentences
- nltk-data.comtrans
- nltk-data.conll2000
- nltk-data.conll2002
- nltk-data.conll2007
- nltk-data.crubadan
- nltk-data.dependency-treebank
- nltk-data.dolch
- nltk-data.english_wordnet
- nltk-data.europarl-raw
- nltk-data.extended-omw
- nltk-data.floresta
- nltk-data.framenet-v15
- nltk-data.framenet-v17
- nltk-data.gazetteers
- nltk-data.genesis
- nltk-data.gutenberg
- nltk-data.ieer
- nltk-data.inaugural
- nltk-data.indian
- nltk-data.jeita
- nltk-data.kimmo
- nltk-data.knbc
- nltk-data.large-grammars
- nltk-data.lin-thesaurus
- nltk-data.mac-morpho
- nltk-data.machado
- nltk-data.masc-tagged
- nltk-data.maxent-ne-chunker
- nltk-data.maxent-ne-chunker-tab
- nltk-data.maxent-treebank-pos-tagger
- nltk-data.maxent-treebank-pos-tagger-tab
- nltk-data.mock_corpus
- nltk-data.moses-sample
- nltk-data.movie-reviews
- nltk-data.mte-teip5
- nltk-data.mwa-ppdb
- nltk-data.names
- nltk-data.nombank-1-0
- nltk-data.nonbreaking-prefixes
- nltk-data.nps-chat
- nltk-data.omw
- nltk-data.omw-1-4
- nltk-data.omw-2-0
- nltk-data.opinion-lexicon
- nltk-data.panlex-swadesh
- nltk-data.paradigms
- nltk-data.pe08
- nltk-data.perluniprops
- nltk-data.pil
- nltk-data.pl196x
- nltk-data.porter-test
- nltk-data.ppattach
- nltk-data.problem-reports
- nltk-data.product-reviews-1
- nltk-data.product-reviews-2
- nltk-data.propbank
- nltk-data.pros-cons
- nltk-data.ptb
- nltk-data.punkt
- nltk-data.punkt-tab
- nltk-data.qc
- nltk-data.reuters
- nltk-data.rslp
- nltk-data.rte
- nltk-data.sample-grammars
- nltk-data.semcor
- nltk-data.senseval
- nltk-data.sentence-polarity
- nltk-data.sentiwordnet
- nltk-data.shakespeare
- nltk-data.sinica-treebank
- nltk-data.smultron
- nltk-data.snowball-data
- nltk-data.spanish-grammars
- nltk-data.state-union
- nltk-data.stopwords
- nltk-data.subjectivity
- nltk-data.swadesh
- nltk-data.switchboard
- nltk-data.tagsets-json
- nltk-data.timit
- nltk-data.toolbox
- nltk-data.treebank
- nltk-data.twitter-samples
- nltk-data.udhr
- nltk-data.udhr2
- nltk-data.unicode-samples
- nltk-data.universal-tagset
- nltk-data.universal-treebanks-v20
- nltk-data.verbnet
- nltk-data.verbnet3
- nltk-data.webtext
- nltk-data.wmt15-eval
- nltk-data.word2vec-sample
- nltk-data.wordnet
- nltk-data.wordnet-ic
- nltk-data.wordnet2021
- nltk-data.wordnet2022
- nltk-data.wordnet31
- nltk-data.words
- nltk-data.ycoe
- open-webui
- poetryPlugins.poetry-audit-plugin
- python313Packages.cltk
- python313Packages.clu
- python313Packages.dataprep-ml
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
- python313Packages.mindsdb-evaluator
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
- python313Packages.type-infer
- python313Packages.unstructured
- whisperx (python313Packages.whisperx)
- python313Packages.wiktextract
- python314Packages.dataprep-ml
- python314Packages.g2pkk
- python314Packages.hakuin
- python314Packages.ingredient-parser-nlp
- python314Packages.lm-eval
- python314Packages.mindsdb-evaluator
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.niaarm
- python314Packages.nltk
- python314Packages.rouge-score
- python314Packages.safety
- python314Packages.textblob
- python314Packages.textstat
- python314Packages.ttstokenizer
- python314Packages.type-infer
- python314Packages.unstructured
- python314Packages.whisperx
- python314Packages.wiktextract
- streamcontroller
- tts
- unstructured-api

---

paperless-ngx
<pre>processing file django.po in /build/source/src/locale/xh_ZA/LC_MESSAGES
processing file django.po in /build/source/src/locale/el_GR/LC_MESSAGES
processing file django.po in /build/source/src/locale/vi_VN/LC_MESSAGES
processing file django.po in /build/source/src/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/src/locale/hr_HR/LC_MESSAGES
processing file django.po in /build/source/src/locale/la_LA/LC_MESSAGES
processing file django.po in /build/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /build/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/src/locale/pt_BR/LC_MESSAGES
processing file django.po in /build/source/src/locale/mk_MK/LC_MESSAGES
/build/source/dist /build/source
Unpacking to: unpacked/paperless_ngx-2.20.15...OK
Repacking wheel as ./paperless_ngx-2.20.15-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.20.15-py3-none-any.whl
  - nltk~=3.9.1 not satisfied by version 3.10.3</pre>
