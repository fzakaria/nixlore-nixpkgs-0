From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentence-transformers: 5.2.3 -> 5.3.0
Date: Sat, 14 Mar 2026 21:05:04 +0000
Message-ID: <499803.c4061392647@nixpkgs.nixlore.dev>
In-Reply-To: <499803@nixpkgs.nixlore.dev>
References: <499803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499803#issuecomment-4061392647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499803`
Commit: `6553a155e4835f62871d5e1cd118ce7540d0b015`

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- open-webui
- open-webui.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- open-webui
- open-webui.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.txtai
- python314Packages.txtai.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist

  :white_check_mark: 21 packages built:

- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- aider-chat-with-help
- aider-chat-with-help.dist

  :white_check_mark: 23 packages built:

- aider-chat-full
- aider-chat-full.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

aider-chat-with-help
<pre>        model = Model(&quot;gpt-3.5-turbo-16k&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-3.5-turbo-1106&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 16385)

        model = Model(&quot;gpt-4&quot;)
        self.assertEqual(model.info[&quot;max_input_tokens&quot;], 8 * 1024)

        model = Model(&quot;gpt-4-32k&quot;)
&gt;       self.assertEqual(model.info[&quot;max_input_tokens&quot;], 32 * 1024)
                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;max_input_tokens&#x27;

tests/basic/test_models.py:47: KeyError
=========================== short test summary info ============================
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_read_only_with_image_file - AssertionError: 0 != 1
FAILED tests/basic/test_commands.py::TestCommands::test_cmd_tokens_output - AssertionError: False is not true
FAILED tests/basic/test_models.py::TestModels::test_max_context_tokens - KeyError: &#x27;max_input_tokens&#x27;
===== 3 failed, 456 passed, 1 skipped, 15 deselected in 120.88s (0:02:00) ======</pre>
