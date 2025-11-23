From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-sqlalchemy-lite: 0.2.0 -> 0.2.1
Date: Sun, 23 Nov 2025 03:04:36 +0000
Message-ID: <463902.c3567414878@nixpkgs.nixlore.dev>
In-Reply-To: <463902@nixpkgs.nixlore.dev>
References: <463902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463902#issuecomment-3567414878
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463902`
Commit: `86405da0fc87822de3f99dd0b8ace7bd4ff0589d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.flask-alembic
- python312Packages.flask-alembic.dist

  :white_check_mark: 12 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python312Packages.flask-security
- python312Packages.flask-security.dist
- python312Packages.flask-sqlalchemy-lite
- python312Packages.flask-sqlalchemy-lite.dist
- python313Packages.flask-security
- python313Packages.flask-security.dist
- python313Packages.flask-sqlalchemy-lite
- python313Packages.flask-sqlalchemy-lite.dist

---

Error logs: `x86_64-linux`

python312Packages.flask-alembic
<pre>
/nix/store/nzd6chp4yyhnmxfmh8na9diys0cs61la-python3.12-alembic-1.16.4/lib/python3.12/site-packages/alembic/util/messaging.py:85: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/test_extension.py::test_no_cli - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_fsa.py::test_uses_binds - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_fsa.py::test_missing_engine - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_fsa.py::test_override_engines - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_fsa_lite.py::test_metadata_required - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_fsa_lite.py::test_uses_engines - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_fsa_lite.py::test_engine_required - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_fsa_lite.py::test_missing_engine - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_fsa_lite.py::test_override_engines - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_plain_sa.py::test_metadata_required - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_plain_sa.py::test_engine_required - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_plain_sa.py::test_valid_config - DeprecationWarning: No path_separator found in configuration; falling back ...
FAILED tests/test_plain_sa.py::test_missing_engine - DeprecationWarning: No path_separator found in configuration; falling back ...
ERROR tests/test_extension.py::test_default_config - DeprecationWarning: No path_separator found in configuration; falling back ...
ERROR tests/test_extension.py::test_run_mkdir - DeprecationWarning: No path_separator found in configuration; falling back ...
ERROR tests/test_extension.py::test_cli - DeprecationWarning: No path_separator found in configuration; falling back ...
==================== 13 failed, 1 passed, 3 errors in 1.46s ====================</pre>
