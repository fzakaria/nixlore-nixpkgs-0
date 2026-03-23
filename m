From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.disnake: fix build
Date: Mon, 23 Mar 2026 20:18:34 +0000
Message-ID: <502421.c4113439805@nixpkgs.nixlore.dev>
In-Reply-To: <502421@nixpkgs.nixlore.dev>
References: <502421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502421#issuecomment-4113439805
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502421`
Commit: [`7403eb739fd09d9b7c1a5a7aac66a4cb08d1337e`](https://github.com/NixOS/nixpkgs/commit/7403eb739fd09d9b7c1a5a7aac66a4cb08d1337e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7403eb739fd09d9b7c1a5a7aac66a4cb08d1337e..pull/502421/head))
Merge: [`983bb4b5d87b9815100f99987bc871009bec4d2d`](https://github.com/NixOS/nixpkgs/commit/983bb4b5d87b9815100f99987bc871009bec4d2d)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/23457873356

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.disnake
- python313Packages.disnake.dist

  :white_check_mark: 2 packages built:

- python314Packages.disnake
- python314Packages.disnake.dist

---

Error logs: `x86_64-linux`

python313Packages.disnake
<pre>            import warnings
&gt;           warnings.warn(&#x27;There is no current event loop&#x27;,
                          DeprecationWarning, stacklevel=stacklevel)
E           DeprecationWarning: There is no current event loop

/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/asyncio/events.py:711: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator[slash] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator[user] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator[message] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator_overwrite[slash] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator_overwrite[user] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator_overwrite[message] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_attrs[slash] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_attrs[user] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_attrs[message] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::test_contexts_guildcommandinteraction[slash] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::test_contexts_guildcommandinteraction[user] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::test_contexts_guildcommandinteraction[message] - DeprecationWarning: There is no current event loop
======================== 12 failed, 604 passed in 2.89s ========================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.disnake
- python313Packages.disnake.dist

  :white_check_mark: 2 packages built:

- python314Packages.disnake
- python314Packages.disnake.dist

---

Error logs: `aarch64-linux`

python313Packages.disnake
<pre>            import warnings
&gt;           warnings.warn(&#x27;There is no current event loop&#x27;,
                          DeprecationWarning, stacklevel=stacklevel)
E           DeprecationWarning: There is no current event loop

/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python3.13/asyncio/events.py:711: DeprecationWarning
=========================== short test summary info ============================
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator[slash] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator[user] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator[message] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator_overwrite[slash] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator_overwrite[user] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_decorator_overwrite[message] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_attrs[slash] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_attrs[user] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::TestDefaultPermissions::test_attrs[message] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::test_contexts_guildcommandinteraction[slash] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::test_contexts_guildcommandinteraction[user] - DeprecationWarning: There is no current event loop
FAILED tests/ext/commands/test_base_core.py::test_contexts_guildcommandinteraction[message] - DeprecationWarning: There is no current event loop
======================== 12 failed, 604 passed in 1.79s ========================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.disnake
- python313Packages.disnake.dist
- python314Packages.disnake
- python314Packages.disnake.dist
