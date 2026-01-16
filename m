From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.aiomealie: 1.1.1 -> 1.2.0
Date: Fri, 16 Jan 2026 20:12:50 +0000
Message-ID: <480796.c3761634919@nixpkgs.nixlore.dev>
In-Reply-To: <480796@nixpkgs.nixlore.dev>
References: <480796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480796#issuecomment-3761634919
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480796`
Commit: `ae699577d6fab92148861c001e7ec60cf50d4d59`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.mealie

  :white_check_mark: 4 packages built:

- python313Packages.aiomealie
- python313Packages.aiomealie.dist
- python314Packages.aiomealie
- python314Packages.aiomealie.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.mealie
<pre>2026-01-16 20:12:29.962 INFO     MainThread homeassistant.setup:setup.py:393 Setting up calendar
2026-01-16 20:12:29.964 INFO     MainThread homeassistant.components.calendar:entity_platform.py:444 Setting up mealie.calendar
2026-01-16 20:12:29.965 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new calendar.mealie entity: calendar.mealie_dinner
2026-01-16 20:12:29.965 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new calendar.mealie entity: calendar.mealie_lunch
2026-01-16 20:12:29.965 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new calendar.mealie entity: calendar.mealie_breakfast
2026-01-16 20:12:29.966 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new calendar.mealie entity: calendar.mealie_side
2026-01-16 20:12:29.966 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new calendar.mealie entity: calendar.mealie_snack
2026-01-16 20:12:29.967 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new calendar.mealie entity: calendar.mealie_drink
2026-01-16 20:12:29.967 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new calendar.mealie entity: calendar.mealie_dessert
2026-01-16 20:12:29.968 INFO     MainThread homeassistant.setup:setup.py:393 Setting up todo
2026-01-16 20:12:29.969 INFO     MainThread homeassistant.components.todo:entity_platform.py:444 Setting up mealie.todo
2026-01-16 20:12:29.970 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new todo.mealie entity: todo.mealie_special_groceries
2026-01-16 20:12:29.970 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new todo.mealie entity: todo.mealie_freezer
2026-01-16 20:12:29.970 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new todo.mealie entity: todo.mealie_supermarket
--------------------------- snapshot report summary ----------------------------
2 snapshots failed. 41 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/mealie/test_services.py::test_service_recipe - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/mealie/test_services.py::test_service_import_recipe - AssertionError: assert [+ received] == [- snapshot]
========================= 2 failed, 90 passed in 8.81s =========================</pre>
