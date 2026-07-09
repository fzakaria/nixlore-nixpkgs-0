From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typesense: 29.0 -> 30.2
Date: Thu, 09 Jul 2026 14:56:05 +0000
Message-ID: <516097.c4926419882@nixpkgs.nixlore.dev>
In-Reply-To: <516097@nixpkgs.nixlore.dev>
References: <516097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516097#issuecomment-4926419882
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516097`
Commit: `0c6786a5777a13ab503a013929795b21cf050522`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.typesense
- python314Packages.typesense

  :white_check_mark: 1 package built:

- typesense

---

python313Packages.typesense
<pre>=========================== short test summary info ============================
FAILED tests/collection_test.py::test_actual_retrieve - AssertionError: assert {&#x27;curation_se...&#x27;, ...}], ...} == {&#x27;default_sor...mp...
FAILED tests/collections_test.py::test_actual_create - AssertionError: assert {&#x27;curation_se...&#x27;, ...}], ...} == {&#x27;default_sor...mp...
FAILED tests/collections_test.py::test_actual_retrieve - AssertionError: assert [{&#x27;curation_s..., ...}], ...}] == [{&#x27;default_so...pa...
FAILED tests/overrides_test.py::test_actual_create - typesense.exceptions.ObjectNotFound: [Errno 404] Not Found
FAILED tests/overrides_test.py::test_actual_update - typesense.exceptions.ObjectNotFound: [Errno 404] Not Found
FAILED tests/synonyms_test.py::test_actual_create - typesense.exceptions.ObjectNotFound: [Errno 404] Not Found
FAILED tests/synonyms_test.py::test_actual_update - typesense.exceptions.ObjectNotFound: [Errno 404] Not Found
ERROR tests/analytics_rule_test.py::test_actual_retrieve - TypeError: list indices must be integers or slices, not str
ERROR tests/analytics_rule_test.py::test_actual_delete - TypeError: list indices must be integers or slices, not str
ERROR tests/analytics_rules_test.py::test_actual_create - TypeError: list indices must be integers or slices, not str
ERROR tests/analytics_rules_test.py::test_actual_update - TypeError: list indices must be integers or slices, not str
ERROR tests/analytics_rules_test.py::test_actual_retrieve - TypeError: list indices must be integers or slices, not str
ERROR tests/override_test.py::test_actual_retrieve - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/override_test.py::test_actual_delete - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/overrides_test.py::test_actual_retrieve - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/synonym_test.py::test_actual_retrieve - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/synonym_test.py::test_actual_delete - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/synonyms_test.py::test_actual_retrieve - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
====== 7 failed, 208 passed, 6 deselected, 4 warnings, 11 errors in 1.78s ======</pre>

python314Packages.typesense
<pre>=========================== short test summary info ============================
FAILED tests/collection_test.py::test_actual_retrieve - AssertionError: assert {&#x27;curation_se...&#x27;, ...}], ...} == {&#x27;default_sor...mp...
FAILED tests/collections_test.py::test_actual_create - AssertionError: assert {&#x27;curation_se...&#x27;, ...}], ...} == {&#x27;default_sor...mp...
FAILED tests/collections_test.py::test_actual_retrieve - AssertionError: assert [{&#x27;curation_s..., ...}], ...}] == [{&#x27;default_so...pa...
FAILED tests/overrides_test.py::test_actual_create - typesense.exceptions.ObjectNotFound: [Errno 404] Not Found
FAILED tests/overrides_test.py::test_actual_update - typesense.exceptions.ObjectNotFound: [Errno 404] Not Found
FAILED tests/synonyms_test.py::test_actual_create - typesense.exceptions.ObjectNotFound: [Errno 404] Not Found
FAILED tests/synonyms_test.py::test_actual_update - typesense.exceptions.ObjectNotFound: [Errno 404] Not Found
ERROR tests/analytics_rule_test.py::test_actual_retrieve - TypeError: list indices must be integers or slices, not str
ERROR tests/analytics_rule_test.py::test_actual_delete - TypeError: list indices must be integers or slices, not str
ERROR tests/analytics_rules_test.py::test_actual_create - TypeError: list indices must be integers or slices, not str
ERROR tests/analytics_rules_test.py::test_actual_update - TypeError: list indices must be integers or slices, not str
ERROR tests/analytics_rules_test.py::test_actual_retrieve - TypeError: list indices must be integers or slices, not str
ERROR tests/override_test.py::test_actual_retrieve - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/override_test.py::test_actual_delete - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/overrides_test.py::test_actual_retrieve - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/synonym_test.py::test_actual_retrieve - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/synonym_test.py::test_actual_delete - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
ERROR tests/synonyms_test.py::test_actual_retrieve - requests.exceptions.HTTPError: 404 Client Error: Not Found for url: http://...
====== 7 failed, 208 passed, 6 deselected, 4 warnings, 11 errors in 1.79s ======</pre>
