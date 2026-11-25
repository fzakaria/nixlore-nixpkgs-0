From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gql: skip broken tests
Date: Wed, 25 Nov 2026 15:40:34 +0000
Message-ID: <592292.c7167208345@nixpkgs.nixlore.dev>
In-Reply-To: <592292@nixpkgs.nixlore.dev>
References: <592292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592292#issuecomment-7167208345
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592292`
Commit: `e34c5113506cc47118e0868ed7baa4b5ea327949`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python313Packages.skytemple-files
- python313Packages.skytemple-dtef
- python314Packages.skytemple-ssb-debugger
- skytemple
- python313Packages.skytemple-ssb-debugger

  ✅ 27 packages built:

- python313Packages.gql
- python313Packages.aioaseko
- python313Packages.pytibber
- python313Packages.pydrawise
- python313Packages.caido-server-auth
- python313Packages.caido-sdk-client
- python313Packages.monarchmoneycommunity
- python314Packages.gql
- python314Packages.monarchmoneycommunity
- python314Packages.pytibber
- python313Packages.reptor
- python313Packages.pytenable
- python314Packages.aioaseko
- python314Packages.pydrawise
- python314Packages.caido-server-auth
- python314Packages.caido-sdk-client
- gitlabform
- python314Packages.pytenable
- reptor
- python314Packages.reptor
- audiness
- faraday-agent-dispatcher
- tests.home-assistant-components.hydrawise
- tests.home-assistant-components.tibber
- tests.home-assistant-components.aseko_pool_live
- tests.home-assistant-components.monarch_money
- music-assistant

---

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
=== 1 failed, 1379 passed, 409 skipped, 113444 warnings in 179.99s (0:02:59) ===</pre>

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
=== 1 failed, 1379 passed, 409 skipped, 113444 warnings in 174.77s (0:02:54) ===</pre>
