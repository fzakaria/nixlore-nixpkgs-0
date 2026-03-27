From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-language-pack: 0.13.0 -> 1.4.1
Date: Fri, 27 Mar 2026 04:27:45 +0000
Message-ID: <503590.c4140083544@nixpkgs.nixlore.dev>
In-Reply-To: <503590@nixpkgs.nixlore.dev>
References: <503590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503590#issuecomment-4140083544
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503590`
Commit: [`c7bdc6f6bd8eb11b7eae700b771d401ea7fdf2c4`](https://github.com/NixOS/nixpkgs/commit/c7bdc6f6bd8eb11b7eae700b771d401ea7fdf2c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7bdc6f6bd8eb11b7eae700b771d401ea7fdf2c4..pull/503590/head))
Merge: [`a041a85af7342cb33029fcfca3440fa824c7da0f`](https://github.com/NixOS/nixpkgs/commit/a041a85af7342cb33029fcfca3440fa824c7da0f)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/23628134807

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist

  :white_check_mark: 11 packages built:

- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist
- python314Packages.grep-ast
- python314Packages.grep-ast.dist
- python314Packages.tree-sitter-language-pack
- python314Packages.tree-sitter-language-pack.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

aider-chat
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmp7ls_0et4/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-x86_64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 843.03s (0:14:03) ======</pre>

aider-chat-full
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmps93hvhe6/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-x86_64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 298.36s (0:04:58) ======</pre>

aider-chat-with-bedrock
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmpog1dx9cn/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-x86_64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 425.29s (0:07:05) ======</pre>

aider-chat-with-browser
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmp70isjrjz/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-x86_64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 822.67s (0:13:42) ======</pre>

aider-chat-with-help
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmponc7bhti/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-x86_64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 431.54s (0:07:11) ======</pre>

aider-chat-with-playwright
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmp74pxc29i/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-x86_64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 764.58s (0:12:44) ======</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist

  :white_check_mark: 8 packages built:

- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist
- python314Packages.grep-ast
- python314Packages.grep-ast.dist
- python314Packages.tree-sitter-language-pack
- python314Packages.tree-sitter-language-pack.dist

---

Error logs: `aarch64-linux`

aider-chat
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmpnzqe_gja/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-aarch64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 359.74s (0:05:59) ======</pre>

aider-chat-full
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmp29yoba11/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-aarch64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
====== 1 failed, 462 passed, 1 skipped, 11 deselected in 83.20s (0:01:23) ======</pre>

aider-chat-with-bedrock
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmptgaotnte/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-aarch64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 132.98s (0:02:12) ======</pre>

aider-chat-with-browser
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmpprzjnjy4/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-aarch64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 320.08s (0:05:20) ======</pre>

aider-chat-with-help
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmpsofut4xa/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-aarch64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 192.13s (0:03:12) ======</pre>

aider-chat-with-playwright
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))
Skipping file /build/tmpjiop7txk/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-linux-aarch64.tar.zst: io: failed to lookup address information: Temporary failure in name resolution
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 462 passed, 1 skipped, 11 deselected in 308.17s (0:05:08) ======</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist

  :white_check_mark: 11 packages built:

- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist
- python314Packages.grep-ast
- python314Packages.grep-ast.dist
- python314Packages.tree-sitter-language-pack
- python314Packages.tree-sitter-language-pack.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

aider-chat
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
Skipping file /nix/build/nix-6749-3525786582/tmp78wqd4eb/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-macos-arm64.tar.zst: io: failed to lookup address information: nodename nor servname provided, or not known
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 458 passed, 1 skipped, 15 deselected in 357.07s (0:05:57) ======</pre>

aider-chat-with-bedrock
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
Skipping file /nix/build/nix-6749-3525786583/tmpo5875bz3/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-macos-arm64.tar.zst: io: failed to lookup address information: nodename nor servname provided, or not known
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 458 passed, 1 skipped, 15 deselected in 108.38s (0:01:48) ======</pre>

aider-chat-with-help
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
Skipping file /nix/build/nix-6749-3525786606/tmp4ltih6we/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-macos-arm64.tar.zst: io: failed to lookup address information: nodename nor servname provided, or not known
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 458 passed, 1 skipped, 15 deselected in 178.34s (0:02:58) ======</pre>

aider-chat-with-playwright
<pre>tests/basic/test_repomap.py:338:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/basic/test_repomap.py:421: in _test_language_repo_map
    self.assertGreater(len(result.strip().splitlines()), 1)
E   AssertionError: 1 not greater than 1
----------------------------- Captured stdout call -----------------------------
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
HTTPSConnectionPool(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Max retries exceeded with url: /BerriAI/litellm/main/model_prices_and_context_window.json (Caused by NameResolutionError(&quot;HTTPSConnection(host=&#x27;raw.githubusercontent.com&#x27;, port=443): Failed to resolve &#x27;raw.githubusercontent.com&#x27; ([Errno 8] nodename nor servname provided, or not known)&quot;))
Skipping file /nix/build/nix-6749-3525786584/tmpoi0t1vv0/test.cs: Download error: Failed to download https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.2/parsers-macos-arm64.tar.zst: io: failed to lookup address information: nodename nor servname provided, or not known
lang: csharp
result:

test.cs

test.cs

=========================== short test summary info ============================
FAILED tests/basic/test_repomap.py::TestRepoMapAllLanguages::test_language_csharp - AssertionError: 1 not greater than 1
===== 1 failed, 458 passed, 1 skipped, 15 deselected in 254.56s (0:04:14) ======</pre>
