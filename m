From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.14.7 -> 2.15.2
Date: Sat, 26 Sep 2026 20:24:38 +0000
Message-ID: <567130.c5849593035@nixpkgs.nixlore.dev>
In-Reply-To: <567130@nixpkgs.nixlore.dev>
References: <567130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567130#issuecomment-5849593035
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin:
```
       > FAILED tests/test_js.py::AccountLimitsTest::test_account_limits - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_fetch_pull_subscribe_bind - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_stream_allow_atomic - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_stream_allow_msg_schedules - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_stream_compression - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_stream_consumer_limits - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_stream_consumer_metadata - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_stream_first_seq - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_stream_mirror_removal - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_stream_persist_mode - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_stream_source_opt_start_time - TimeoutError
       > FAILED tests/test_js.py::V210FeaturesTest::test_subject_transforms - TimeoutError
       > FAILED tests/test_js.py::BadStreamNamesTest::test_add_stream_invalid_names - TimeoutError
       > FAILED tests/test_js.py::BadStreamNamesTest::test_consumer_methods_reject_invalid_names - TimeoutError
       > FAILED tests/test_js.py::BadStreamNamesTest::test_object_watch_updates_only - TimeoutError
       > FAILED tests/test_js.py::BadStreamNamesTest::test_stream_methods_reject_invalid_names - TimeoutError
       > FAILED tests/test_micro_service.py::MicroServiceTest::test_add_service - TimeoutError
       > FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group - TimeoutError
       > FAILED tests/test_micro_service.py::MicroServiceTest::test_custom_queue_group_multiple_responses - TimeoutError
       > FAILED tests/test_micro_service.py::MicroServiceTest::test_groups - TimeoutError
       > FAILED tests/test_micro_service.py::MicroServiceTest::test_monitoring_handlers - TimeoutError
       > FAILED tests/test_micro_service.py::MicroServiceTest::test_request_respond - TimeoutError
       > FAILED tests/test_micro_service.py::MicroServiceTest::test_service_basics - TimeoutError
       > FAILED tests/test_micro_service.py::MicroServiceTest::test_service_stats - TimeoutError
       > = 197 failed, 67 passed, 23 skipped, 22 deselected, 2 warnings in 4060.32s (1:07:40) =
```
