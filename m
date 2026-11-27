From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] python3Packages.gql: skip broken tests
Date: Fri, 27 Nov 2026 13:04:55 +0000
Message-ID: <593836.c7219033317@nixpkgs.nixlore.dev>
In-Reply-To: <593836@nixpkgs.nixlore.dev>
References: <593836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593836#issuecomment-7219033317
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593836`
Commit: `84f650cfbb386f69b0d18b47b5ccce555b9b1d5d`

---
### `x86_64-linux`

  ❌ 8 packages failed to build:

- music-assistant
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.skytemple-ssb-debugger
- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python314Packages.skytemple-ssb-debugger
- skytemple

  ✅ 26 packages built:

- audiness
- faraday-agent-dispatcher
- gitlabform
- python313Packages.aioaseko
- python313Packages.caido-sdk-client
- python313Packages.caido-server-auth
- python313Packages.gql
- python313Packages.monarchmoneycommunity
- python313Packages.pydrawise
- python313Packages.pytenable
- python313Packages.pytibber
- python313Packages.reptor
- python314Packages.aioaseko
- python314Packages.caido-sdk-client
- python314Packages.caido-server-auth
- python314Packages.gql
- python314Packages.monarchmoneycommunity
- python314Packages.pydrawise
- python314Packages.pytenable
- python314Packages.pytibber
- python314Packages.reptor
- reptor
- tests.home-assistant-components.aseko_pool_live
- tests.home-assistant-components.hydrawise
- tests.home-assistant-components.monarch_money
- tests.home-assistant-components.tibber

---

Error logs: `x86_64-linux`

music-assistant
<pre>tests/providers/musicbrainz/test_recommendations.py::test_refresh_caches_artist_dicts
  /nix/store/2y6gy0q0gqr2yjkl7ax4rm7s6hfg4rm6-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while finalizing coroutine &lt;coroutine object MusicBrainzRecommendationManager._refresh at 0x7fff2981a240&gt;: None

  Traceback (most recent call last):
    File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  KeyError: &#x27;__import__&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

tests/providers/msx_bridge/test_party_qr_cover.py::test_stamp_qr_on_cover_composites
  /build/source/tests/providers/msx_bridge/test_party_qr_cover.py:125: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert any(px == (255, 255, 255) for px in list(quadrant.getdata()))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
43 snapshots passed.
=========================== short test summary info ============================
ERROR tests/controllers/music/test_track_reconciliation.py::test_ignores_tracks_with_an_unreported_album_position - Failed: Timeout (&gt;120.0s) from pytest-timeout.
===== 13696 passed, 10 skipped, 3 warnings, 1 error in 1021.97s (0:17:01) ======</pre>

python313Packages.skytemple-files
<pre>    datas = combinedImg.getdata()

skytemple_files_test/common/spritecollab/sc_offline_test.py: 8 warnings
skytemple_files_test/graphics/chara_wan/chara_wan_test.py: 7 warnings
  /nix/store/2p2vickhqv117i345hcc0lm9anari9nh-python3.13-skytemple-files-1.8.5/lib/python3.13/site-packages/skytemple_files/graphics/chara_wan/sheets.py:461: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    datas = reducedImg.getdata()

skytemple_files_test/common/spritecollab/sc_offline_test.py: 124 warnings
skytemple_files_test/graphics/chara_wan/chara_wan_test.py: 652 warnings
  /nix/store/2p2vickhqv117i345hcc0lm9anari9nh-python3.13-skytemple-files-1.8.5/lib/python3.13/site-packages/skytemple_files/graphics/chara_wan/sheets.py:934: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    datas = piece.getdata()

skytemple_files_test/script/ssb/export_import_explorerscript_test.py: 29 warnings
  /nix/store/3v2jcbs9pjwq070iqf1d8dxx3d405k82-python3.13-explorerscript-0.2.4/lib/python3.13/site-packages/explorerscript/ssb_converting/decompiler/graph_building/graph_utils.py:593: RuntimeWarning: Couldn&#x27;t reach some vertices. Location: src/paths/unweighted.c:526
    p = g_copy.get_shortest_paths(start, check)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skytemple_files_test/graphics/bma/bma_test.py::BmaTestCase::test_from_pil_hybrid_palettes - TypeError: memoryview: a bytes-like object is required, not &#x27;list&#x27;
=== 1 failed, 1379 passed, 409 skipped, 113444 warnings in 336.38s (0:05:36) ===</pre>

python314Packages.skytemple-files
<pre>    datas = combinedImg.getdata()

skytemple_files_test/common/spritecollab/sc_offline_test.py: 8 warnings
skytemple_files_test/graphics/chara_wan/chara_wan_test.py: 7 warnings
  /nix/store/q9hqvl1y6apkpsd8z33xl5phdmlrpabb-python3.14-skytemple-files-1.8.5/lib/python3.14/site-packages/skytemple_files/graphics/chara_wan/sheets.py:461: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    datas = reducedImg.getdata()

skytemple_files_test/common/spritecollab/sc_offline_test.py: 124 warnings
skytemple_files_test/graphics/chara_wan/chara_wan_test.py: 652 warnings
  /nix/store/q9hqvl1y6apkpsd8z33xl5phdmlrpabb-python3.14-skytemple-files-1.8.5/lib/python3.14/site-packages/skytemple_files/graphics/chara_wan/sheets.py:934: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    datas = piece.getdata()

skytemple_files_test/script/ssb/export_import_explorerscript_test.py: 29 warnings
  /nix/store/mrrqxmb0g6yvrw99qsxqn1nkf99pz0ci-python3.14-explorerscript-0.2.4/lib/python3.14/site-packages/explorerscript/ssb_converting/decompiler/graph_building/graph_utils.py:593: RuntimeWarning: Couldn&#x27;t reach some vertices. Location: src/paths/unweighted.c:526
    p = g_copy.get_shortest_paths(start, check)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skytemple_files_test/graphics/bma/bma_test.py::BmaTestCase::test_from_pil_hybrid_palettes - TypeError: memoryview: a bytes-like object is required, not &#x27;list&#x27;
=== 1 failed, 1379 passed, 409 skipped, 113444 warnings in 401.51s (0:06:41) ===</pre>
