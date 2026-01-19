From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpegdash: 0.4.0 -> 0.4.1
Date: Mon, 19 Jan 2026 19:12:46 +0000
Message-ID: <481682.c3769760354@nixpkgs.nixlore.dev>
In-Reply-To: <481682@nixpkgs.nixlore.dev>
References: <481682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481682#issuecomment-3769760354
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481682`
Commit: [`94a2d924a3875d2d194dfba666c8b35c6e8baedb`](https://github.com/NixOS/nixpkgs/commit/94a2d924a3875d2d194dfba666c8b35c6e8baedb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94a2d924a3875d2d194dfba666c8b35c6e8baedb..pull/481682/head))
Merge: [`253194be9cb073901c64d53dae905140a0a57d96`](https://github.com/NixOS/nixpkgs/commit/253194be9cb073901c64d53dae905140a0a57d96)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/21148713515

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- high-tide
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- python313Packages.mpegdash
- python313Packages.mpegdash.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- python314Packages.mpegdash
- python314Packages.mpegdash.dist
- python314Packages.tidalapi
- python314Packages.tidalapi.dist
- tauon
- tauon.dist

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- high-tide
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- python313Packages.mpegdash
- python313Packages.mpegdash.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- python314Packages.mpegdash
- python314Packages.mpegdash.dist
- python314Packages.tidalapi
- python314Packages.tidalapi.dist
- tauon
- tauon.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)

  :white_check_mark: 8 packages built:

- python313Packages.mpegdash
- python313Packages.mpegdash.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- python314Packages.mpegdash
- python314Packages.mpegdash.dist
- python314Packages.tidalapi
- python314Packages.tidalapi.dist

---

Error logs: `x86_64-darwin`

mopidy-tidal
<pre>&gt;       assert tpp.as_list() == [
            Ref(name=&quot;Playlist-101&quot;, type=&quot;playlist&quot;, uri=&quot;tidal:playlist:101&quot;),
            Ref(name=&quot;Playlist-2&quot;, type=&quot;playlist&quot;, uri=&quot;tidal:playlist:2&quot;),
            Ref(name=&quot;Playlist-222&quot;, type=&quot;playlist&quot;, uri=&quot;tidal:playlist:222&quot;),
        ]
E       AssertionError: assert [Ref(name=&#x27;Pl...laylist:101&#x27;)] == [Ref(name=&#x27;Pl...laylist:222&#x27;)]
E
E         Right contains 2 more items, first extra item: Ref(name=&#x27;Playlist-2&#x27;, type=&#x27;playlist&#x27;, uri=&#x27;tidal:playlist:2&#x27;)
E         Use -v to get more diff

tests/test_playlist.py:345: AssertionError
=============================== warnings summary ===============================
../../../store/z9yi7d37clg19136ha54li8h42d6bi3f-mopidy-3.4.2/lib/python3.13/site-packages/mopidy/__init__.py:5
  /nix/store/z9yi7d37clg19136ha54li8h42d6bi3f-mopidy-3.4.2/lib/python3.13/site-packages/mopidy/__init__.py:5: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools&lt;81.
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_playlist.py::test_playlist_sync_downtime - AssertionError: assert [Ref(name=&#x27;Pl...laylist:101&#x27;)] == [Ref(name=&#x27;Pl...la...
======= 1 failed, 177 passed, 10 xfailed, 8 xpassed, 1 warning in 1.95s ========</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- python313Packages.mpegdash
- python313Packages.mpegdash.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- python314Packages.mpegdash
- python314Packages.mpegdash.dist
- python314Packages.tidalapi
- python314Packages.tidalapi.dist
