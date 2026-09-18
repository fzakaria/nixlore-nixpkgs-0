From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beets: 2.13.1 -> 2.14.1
Date: Fri, 18 Sep 2026 09:12:50 +0000
Message-ID: <561639.c5727859899@nixpkgs.nixlore.dev>
In-Reply-To: <561639@nixpkgs.nixlore.dev>
References: <561639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561639#issuecomment-5727859899
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561639`
Commit: `ee614ba525c8e6cdcad89b31ed90a171547d59c6`

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- beets
- beets-minimal
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- redlist
- supergee

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.beets-alternatives

  :white_check_mark: 17 packages built:

- beets
- beets-minimal
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- redlist
- supergee

---
### `aarch64-darwin`

  :white_check_mark: 17 packages built:

- beets
- beets-minimal
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- redlist

---

python313Packages.beets-alternatives
<pre>DEBUG    beets:__init__.py:46 YamlSource /build/pytest-of-nixbld/pytest-0/test_embed_art0/beets_lib/config.yaml
DEBUG    beets:__init__.py:46 YamlSource /nix/store/nld5vhzri39b3z8ii94cqn8jpiwh9rwi-python3.13-beets-2.14.1/lib/python3.13/site-packages/beets/config_default.yaml
DEBUG    beets:__init__.py:1026 data directory: /build/pytest-of-nixbld/pytest-0/test_embed_art0/beets_lib
DEBUG    beets:__init__.py:865 library database: /build/pytest-of-nixbld/pytest-0/test_embed_art0/db.sqlite3
library directory: /build/pytest-of-nixbld/pytest-0/test_embed_art0/beets_lib
DEBUG    beets:plugins.py:822 Sending event: library_opened
DEBUG    beets:queries.py:50 Parsed query: AndQuery([SubstringQuery(&#x27;myexternal&#x27;, &#x27;true&#x27;, fast=False)])
DEBUG    beets:queries.py:51 Parsed sort: NullSort()
DEBUG    beets:queries.py:50 Parsed query: AndQuery([NoneQuery(&#x27;album_id&#x27;, True)])
DEBUG    beets:queries.py:51 Parsed sort: NullSort()
DEBUG    beets:queries.py:50 Parsed query: AndQuery([BooleanQuery(&#x27;comp&#x27;, 1, fast=True)])
DEBUG    beets:queries.py:51 Parsed sort: NullSort()
DEBUG    beets:queries.py:50 Parsed query: AndQuery([NoneQuery(&#x27;album_id&#x27;, True)])
DEBUG    beets:queries.py:51 Parsed sort: NullSort()
DEBUG    beets:queries.py:50 Parsed query: AndQuery([BooleanQuery(&#x27;comp&#x27;, 1, fast=True)])
DEBUG    beets:queries.py:51 Parsed sort: NullSort()
DEBUG    beets:plugins.py:822 Sending event: cli_exit
=========================== short test summary info ============================
FAILED test/cli_test.py::TestExternalArt::test_embed_art - AssertionError: MediaFile has no embedded artwork
=================== 1 failed, 35 passed, 3 skipped in 4.01s ====================</pre>
