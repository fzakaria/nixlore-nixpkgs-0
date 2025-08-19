From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinygrad: 0.10.3 -> 0.11.0
Date: Tue, 19 Aug 2025 21:55:42 +0000
Message-ID: <435102.c3202365511@nixpkgs.nixlore.dev>
In-Reply-To: <435102@nixpkgs.nixlore.dev>
References: <435102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435102#issuecomment-3202365511
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so fast!
>
> need some test skips on `test_llm_tokenizer` and maybe a few other places for internet access?
>
> ```
> tinygrad> FAILED test/unit/test_llm_tokenizer.py::TestLLMTokenizer::test_llama_basic - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
> tinygrad> FAILED test/unit/test_llm_tokenizer.py::TestLLMTokenizer::test_llama_bytes - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
> tinygrad> FAILED test/unit/test_llm_tokenizer.py::TestLLMTokenizer::test_llama_control_char - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
> tinygrad> FAILED test/unit/test_llm_tokenizer.py::TestLLMTokenizer::test_llama_early_tokenize - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
> tinygrad> FAILED test/unit/test_llm_tokenizer.py::TestLLMTokenizer::test_llama_pat - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
> tinygrad> FAILED test/unit/test_llm_tokenizer.py::TestLLMTokenizer::test_llama_repeat - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
> tinygrad> FAILED test/unit/test_llm_tokenizer.py::TestLLMTokenizer::test_llama_special1 - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
> tinygrad> FAILED test/unit/test_mnist_dataset.py::TestDataset::test_dataset_is_realized - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
> tinygrad> FAILED test/unit/test_llm_tokenizer.py::TestLLMTokenizer::test_llama_special2 - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
> ```
Done!
