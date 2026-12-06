From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.beets: 2.14.1 -> 2.15.0
Date: Sun, 06 Dec 2026 23:36:58 +0000
Message-ID: <598499.c7467162532@nixpkgs.nixlore.dev>
In-Reply-To: <598499@nixpkgs.nixlore.dev>
References: <598499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598499#issuecomment-7467162532
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598499`
Commit: `28f628158434846cbd6503dadba2414c9e2bb79c`

---
### `x86_64-linux`

  ✅ 21 packages built:

- beets-minimal
- beets
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beetcamp
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-audible
- python313Packages.discogs-client
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python313Packages.beets-ytimport
- python314Packages.discogs-client
- python314Packages.beets-ytimport
- supergee
- redlist
- tests.home-assistant-components.discogs

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.beets-alternatives
- python314Packages.beets-alternatives

  ✅ 19 packages built:

- beets
- beets-minimal
- python313Packages.beetcamp
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets
- python313Packages.discogs-client
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python313Packages.beets-ytimport
- python314Packages.discogs-client
- redlist
- supergee
- python314Packages.beets-ytimport
- tests.home-assistant-components.discogs

---
### `aarch64-darwin`

  ✅ 19 packages built:

- beets
- beets-minimal
- python313Packages.beetcamp
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets
- python313Packages.discogs-client
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python313Packages.beets-ytimport
- python314Packages.discogs-client
- redlist
- python314Packages.beets-ytimport

---

python313Packages.beets-alternatives
<pre>DEBUG    beets:__init__.py:46 YamlSource /build/pytest-of-nixbld/pytest-0/test_embed_art0/beets_lib/config.yaml
DEBUG    beets:__init__.py:46 YamlSource /nix/store/5gii4kcf35q2kxbsrnni47hkafgr0lch-python3.13-beets-2.15.0/lib/python3.13/site-packages/beets/config_default.yaml
DEBUG    beets:__init__.py:1053 data directory: /build/pytest-of-nixbld/pytest-0/test_embed_art0/beets_lib
DEBUG    beets:__init__.py:889 library database: /build/pytest-of-nixbld/pytest-0/test_embed_art0/db.sqlite3
library directory: /build/pytest-of-nixbld/pytest-0/test_embed_art0/beets_lib
DEBUG    beets:plugins.py:841 Sending event: library_opened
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
DEBUG    beets:plugins.py:841 Sending event: cli_exit
=========================== short test summary info ============================
FAILED test/cli_test.py::TestExternalArt::test_embed_art - AssertionError: MediaFile has embedded artwork, but content (CRC32: 6072333...
========================= 1 failed, 38 passed in 4.47s =========================</pre>

python314Packages.beets-alternatives
<pre>DEBUG    beets:__init__.py:46 YamlSource /build/pytest-of-nixbld/pytest-0/test_embed_art0/beets_lib/config.yaml
DEBUG    beets:__init__.py:46 YamlSource /nix/store/vcac8ril86qxyynyh9ccvsshl6zdrn97-python3.14-beets-2.15.0/lib/python3.14/site-packages/beets/config_default.yaml
DEBUG    beets:__init__.py:1053 data directory: /build/pytest-of-nixbld/pytest-0/test_embed_art0/beets_lib
DEBUG    beets:__init__.py:889 library database: /build/pytest-of-nixbld/pytest-0/test_embed_art0/db.sqlite3
library directory: /build/pytest-of-nixbld/pytest-0/test_embed_art0/beets_lib
DEBUG    beets:plugins.py:841 Sending event: library_opened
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
DEBUG    beets:plugins.py:841 Sending event: cli_exit
=========================== short test summary info ============================
FAILED test/cli_test.py::TestExternalArt::test_embed_art - AssertionError: MediaFile has embedded artwork, but content (CRC32: 6072333...
========================= 1 failed, 38 passed in 4.76s =========================</pre>
