From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.a2a-sdk: init at 0.3.22
Date: Fri, 30 Jan 2026 20:13:59 +0000
Message-ID: <485455.c3825539185@nixpkgs.nixlore.dev>
In-Reply-To: <485455@nixpkgs.nixlore.dev>
References: <485455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485455#issuecomment-3825539185
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485455`
Commit: `58f79b816e2c0baec885e48034149d22ee1c313f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.a2a-sdk
- python314Packages.a2a-sdk.dist

  :white_check_mark: 2 packages built:

- python313Packages.a2a-sdk
- python313Packages.a2a-sdk.dist

---

Error logs: `x86_64-linux`

python314Packages.a2a-sdk
<pre>SKIPPED [1] tests/server/tasks/test_database_task_store.py:124: MYSQL_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:142: POSTGRES_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:142: MYSQL_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:159: POSTGRES_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:159: MYSQL_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:174: POSTGRES_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:174: MYSQL_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:183: POSTGRES_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:183: MYSQL_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:199: POSTGRES_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:199: MYSQL_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:207: POSTGRES_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:207: MYSQL_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:260: POSTGRES_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:260: MYSQL_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:297: POSTGRES_TEST_DSN not set
SKIPPED [1] tests/server/tasks/test_database_task_store.py:297: MYSQL_TEST_DSN not set
ERROR tests/e2e/push_notifications/test_default_push_notification_support.py::test_notification_triggering_with_in_message_config_e2e - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function FastAPI.setup.&lt;l...
ERROR tests/e2e/push_notifications/test_default_push_notification_support.py::test_notification_triggering_after_config_change_e2e - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function FastAPI.setup.&lt;l...
============ 763 passed, 54 skipped, 33 warnings, 2 errors in 5.43s ============</pre>
