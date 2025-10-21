From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.1.1 -> 1.2.1
Date: Tue, 21 Oct 2025 18:41:50 +0000
Message-ID: <454279.c3428777564@nixpkgs.nixlore.dev>
In-Reply-To: <454279@nixpkgs.nixlore.dev>
References: <454279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454279#issuecomment-3428777564
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454279`
Commit: `17da68deb35e247a7a37664a13f33ccc08edd5f6`

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- python312Packages.llama-index
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- seagoat
- seagoat.dist

  :white_check_mark: 8 packages built:

- python312Packages.chromadb
- python312Packages.chromadb.dist
- python312Packages.langchain-chroma
- python312Packages.langchain-chroma.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist

---

Error logs: `aarch64-darwin`

seagoat
<pre>
tests/conftest.py:457: TypeError
=============================== warnings summary ===============================
../../../../../../store/l4nqxl0wz8dpkxzqnjswq596kpf37wvh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474
  /nix/store/l4nqxl0wz8dpkxzqnjswq596kpf37wvh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: timeout

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_cli.py::test_seagoat_warns_on_incomplete_accuracy[50] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
ERROR tests/test_cli.py::test_seagoat_warns_on_incomplete_accuracy[75] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
ERROR tests/test_cli.py::test_seagoat_warns_on_incomplete_accuracy[99] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
ERROR tests/test_cli.py::test_seagoat_warns_on_incomplete_accuracy[100] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
ERROR tests/test_cli.py::test_server_error_handling[File Not Found on Server-500] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
ERROR tests/test_cli.py::test_server_error_handling[Database Connection Failed-503] - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
ERROR tests/test_cli.py::test_server_does_not_exist_error - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
ERROR tests/test_cli.py::test_no_network_to_update - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
ERROR tests/test_server.py::test_server_shows_error_when_folder_is_not_a_git_repo - TypeError: CliRunner.__init__() got an unexpected keyword argument &#x27;mix_std...
=========== 116 passed, 62 deselected, 1 warning, 9 errors in 23.07s ===========</pre>
