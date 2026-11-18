From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 08:25:02 +0000
Message-ID: <589544.c6973146921@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#issuecomment-6973146921
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#589544](https://github.com/NixOS/nixpkgs/pull/589544)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 589544`
Commit: [`a5d77710071ad7e10097643e19ea3bc9f2d14023`](https://github.com/NixOS/nixpkgs/commit/a5d77710071ad7e10097643e19ea3bc9f2d14023) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5d77710071ad7e10097643e19ea3bc9f2d14023..pull/589544/head))
Merge: [`38e676f7224f49dd2c3bb02fd46d8df02df56fa9`](https://github.com/NixOS/nixpkgs/commit/38e676f7224f49dd2c3bb02fd46d8df02df56fa9)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/44264499081

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- calendar-cli
- calendar-cli.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python314Packages.caldav
- python314Packages.caldav.dist

  :white_check_mark: 22 packages built:

- ical2orgpy
- ical2orgpy.dist
- mergecal
- mergecal.dist
- python313Packages.icalendar-searcher
- python313Packages.icalendar-searcher.dist
- python313Packages.mergecal
- python313Packages.mergecal.dist
- python313Packages.recurring-ical-events
- python313Packages.recurring-ical-events.dist
- python313Packages.x-wr-timezone
- python313Packages.x-wr-timezone.dist
- python314Packages.icalendar-searcher
- python314Packages.icalendar-searcher.dist
- python314Packages.mergecal
- python314Packages.mergecal.dist
- python314Packages.recurring-ical-events
- python314Packages.recurring-ical-events.dist
- python314Packages.x-wr-timezone
- python314Packages.x-wr-timezone.dist
- x-wr-timezone
- x-wr-timezone.dist

---

Error logs: `aarch64-darwin`

python313Packages.caldav
<pre>=========================== short test summary info ============================
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_lookup_event - caldav.lib.error.NotFoundError: NotFoundError at &#x27;20010712T182145Z-123401@e...
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_create_overwrite_delete_event - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_copy_event - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_object_by_sync_token - caldav.lib.error.ScheduleTagMismatchError: ScheduleTagMismatchError at &#x27;412...
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_sync - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_search_should_yield_data - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_search_event - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_search_without_comp_type - assert 1 &gt;= 2
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_date_search_and_freebusy - assert 0 == 1
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_cancel_single_recurrence - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_recurring_date_with_exception_search - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_todo_recurring_complete_safe - caldav.lib.error.ScheduleTagMismatchError: ScheduleTagMismatchError at &#x27;412...
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_todo_recurring_complete_thisandfuture - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_todo_datesearch - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_create_child_parent - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_create_event_from_ical[Calendar] - AssertionError: Event with uid ctuid1 not found after adding Calendar
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_create_event_from_ical[Event] - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_async_integration.py::TestAsyncForRadicale::test_load_event - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
= 18 failed, 1816 passed, 31 skipped, 1 xpassed, 2 warnings in 240.38s (0:04:00) =</pre>

python314Packages.caldav
<pre>FAILED tests/test_caldav.py::TestGetDAVClient::testConfigfile - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-16...
FAILED tests/test_caldav.py::TestGetDAVClient::testAutoEmbeddedServer - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-16...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_principal_calendars - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-24...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_edit_single_recurrence - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_create_child_parent - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_offset_url - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_create_calendar_and_event_from_vobject - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_create_event_from_ical[Calendar] - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_create_event_from_ical[Event] - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_set_due - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForXandikos::test_create_task_list_and_todo - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_add_orphaned_recurrence - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_edit_single_recurrence - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_child_parent - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_offset_url - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_calendar_and_event_from_vobject - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_event_from_ical[Event] - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_set_due - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_task_list_and_todo - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
= 20 failed, 1797 passed, 31 skipped, 1 xpassed, 2 warnings, 17 errors in 379.79s (0:06:19) =</pre>
