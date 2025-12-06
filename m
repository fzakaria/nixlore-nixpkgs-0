From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.peewee-migrate: 1.13.0 -> 1.14.0
Date: Sat, 06 Dec 2025 20:19:19 +0000
Message-ID: <459065.c3621078417@nixpkgs.nixlore.dev>
In-Reply-To: <459065@nixpkgs.nixlore.dev>
References: <459065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459065#issuecomment-3621078417
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459065 --package frigate`
Commit: `9c540b37bda0a59e08754d65ef010f73ddee1aac`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- frigate

---

Error logs: `x86_64-linux`

frigate
<pre>FAILED frigate/test/http_api/test_http_review.py::TestHttpReview::test_review_activity_motion - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/http_api/test_http_review.py::TestHttpReview::test_review_activity_motion_no_data_for_time_range - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/http_api/test_http_review.py::TestHttpReview::test_review_event_not_found - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/http_api/test_http_review.py::TestHttpReview::test_review_event_not_found_in_data - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/http_api/test_http_review.py::TestHttpReview::test_review_get_specific_event - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/http_api/test_http_review.py::TestHttpReview::test_review_not_found - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_http.py::TestHttp::test_config - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_http.py::TestHttp::test_delete_event - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_http.py::TestHttp::test_event_retention - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_http.py::TestHttp::test_event_time_filtering - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_http.py::TestHttp::test_get_bad_event - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_http.py::TestHttp::test_get_good_event - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_http.py::TestHttp::test_recordings - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_http.py::TestHttp::test_set_delete_sub_label - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_http.py::TestHttp::test_sub_label_list - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_storage.py::TestHttp::test_segment_calculations - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_storage.py::TestHttp::test_segment_calculations_with_zero_segments - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_storage.py::TestHttp::test_storage_cleanup - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
FAILED frigate/test/test_storage.py::TestHttp::test_storage_cleanup_keeps_retained - AttributeError: &#x27;Migrator&#x27; object has no attribute &#x27;change_columns&#x27;
========== 56 failed, 109 passed, 1 deselected, 29 warnings in 10.44s ==========</pre>
