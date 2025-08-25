From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.5.0 -> 24.6.0
Date: Mon, 25 Aug 2025 09:55:05 +0000
Message-ID: <433787.c3219603836@nixpkgs.nixlore.dev>
In-Reply-To: <433787@nixpkgs.nixlore.dev>
References: <433787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433787#issuecomment-3219603836
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433787`
Commit: `1587a343c9bb07ac94dd3d331b6a97422379a47e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mealie
- mealie.dist

  :white_check_mark: 8 packages built:

- corepack_24 (corepack_latest)
- nodejs-slim_24 (nodejs-slim_latest)
- nodejs-slim_24.dev (nodejs-slim_latest.dev)
- nodejs-slim_24.libv8 (nodejs-slim_latest.libv8)
- nodejs_24 (nodejs_latest)
- nodejs_24.dev (nodejs_latest.dev)
- nodejs_24.libv8 (nodejs_latest.libv8)
- zipline

---

Error logs: `x86_64-linux`

mealie
<pre>SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:71: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:92: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:100: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:121: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:129: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:155: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:182: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:208: requires ldap service in github actions
SKIPPED [1] tests/integration_tests/user_tests/test_user_login.py:234: requires ldap service in github actions
SKIPPED [6] tests/unit_tests/test_recipe_parser.py:18: Long Running API Test - manually run when updating the parser
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta[True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta[False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta_invalid_data[True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_serve_recipe_with_meta_invalid_data[False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[True-True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[True-False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[False-True] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta[False-False] - Failed: async def functions are not natively supported.
FAILED tests/integration_tests/test_spa.py::test_spa_service_shared_recipe_with_meta_invalid_data - Failed: async def functions are not natively supported.
9 failed, 1170 passed, 18 skipped, 146 warnings in 148.33s (0:02:28)</pre>
