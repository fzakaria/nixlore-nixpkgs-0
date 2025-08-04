From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyyaml-include: 1.3.1 -> 2.2
Date: Mon, 04 Aug 2025 20:38:42 +0000
Message-ID: <431015.c3152344887@nixpkgs.nixlore.dev>
In-Reply-To: <431015@nixpkgs.nixlore.dev>
References: <431015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431015#issuecomment-3152344887
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431015`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/16733634743

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.pyyaml-include
- python312Packages.pyyaml-include.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.pyyaml-include
- python313Packages.pyyaml-include.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.pyyaml-include
- python312Packages.pyyaml-include.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.pyyaml-include
- python313Packages.pyyaml-include.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.pyyaml-include
- python312Packages.pyyaml-include.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.pyyaml-include
- python313Packages.pyyaml-include.dist

---

Error logs: `x86_64-darwin`

python312Packages.pyyaml-include
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_continuous_including - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_flatten_false_or_default - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_flatten_true - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_full_url - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_file_not_exists - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_one_in_mapping - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_one_in_sequence - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_two_in_mapping - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_two_in_sequence - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_1 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_2 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_3 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_3_1 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_4 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_5 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_wildcards_full_url - NameError: name 'httpd' is not defined
============= 53 passed, 15 skipped, 1 warning, 17 errors in 2.29s =============</pre>

python313Packages.pyyaml-include
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_continuous_including - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_flatten_false_or_default - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_flatten_true - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_full_url - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_file_not_exists - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_one_in_mapping - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_one_in_sequence - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_two_in_mapping - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_two_in_sequence - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_1 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_2 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_3 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_3_1 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_4 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_5 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_wildcards_full_url - NameError: name 'httpd' is not defined
============= 53 passed, 15 skipped, 1 warning, 17 errors in 2.24s =============</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 12 packages failed to build:

- copier (python313Packages.copier)
- copier.dist (python313Packages.copier.dist)
- python312Packages.copier
- python312Packages.copier-template-tester
- python312Packages.copier-template-tester.dist
- python312Packages.copier.dist
- python312Packages.pyyaml-include
- python312Packages.pyyaml-include.dist
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.pyyaml-include
- python313Packages.pyyaml-include.dist

---

Error logs: `aarch64-darwin`

python312Packages.pyyaml-include
<pre>-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_continuous_including - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_flatten_false_or_default - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_flatten_true - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_full_url - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_file_not_exists - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_one_in_mapping - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_one_in_sequence - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_two_in_mapping - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_two_in_sequence - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_1 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_2 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_3 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_3_1 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_4 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_include_wildcards_5 - NameError: name 'httpd' is not defined
ERROR tests/test_basic.py::SimpleHttpBasicTestCase::test_wildcards_full_url - NameError: name 'httpd' is not defined
============= 53 passed, 15 skipped, 1 warning, 17 errors in 1.62s =============</pre>
