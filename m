From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.gql: skip broken tests
Date: Thu, 03 Dec 2026 12:44:13 +0000
Message-ID: <596981.c7378759308@nixpkgs.nixlore.dev>
In-Reply-To: <596981@nixpkgs.nixlore.dev>
References: <596981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596981#issuecomment-7378759308
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596981`
Commit: `00bd87447dd39332376e0df947f7d0d32085aa02`

---
### `x86_64-linux`

  ❌ 7 packages failed to build:

- python313Packages.skytemple-files
- python313Packages.skytemple-dtef
- python313Packages.skytemple-ssb-debugger
- skytemple
- python314Packages.skytemple-files
- python314Packages.skytemple-dtef
- python314Packages.skytemple-ssb-debugger

  ✅ 19 packages built:

- audiness
- python313Packages.gql
- python313Packages.pytenable
- python313Packages.monarchmoneycommunity
- python313Packages.typedmonarchmoney
- python313Packages.pytibber
- python313Packages.aioaseko
- python313Packages.pydrawise
- reptor (python313Packages.reptor)
- faraday-agent-dispatcher
- music-assistant
- python314Packages.gql
- python314Packages.pytibber
- python314Packages.monarchmoneycommunity
- python314Packages.typedmonarchmoney
- python314Packages.pytenable
- python314Packages.reptor
- tests.home-assistant-components.monarch_money
- tests.home-assistant-components.tibber

---

python313Packages.skytemple-files
<pre>    datas = combinedImg.getdata()

skytemple_files_test/common/spritecollab/sc_offline_test.py: 8 warnings
skytemple_files_test/graphics/chara_wan/chara_wan_test.py: 7 warnings
  /nix/store/ipm4kw54j9ihq44z7vjc7zgyppw2319z-python3.13-skytemple-files-1.8.5/lib/python3.13/site-packages/skytemple_files/graphics/chara_wan/sheets.py:461: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    datas = reducedImg.getdata()

skytemple_files_test/common/spritecollab/sc_offline_test.py: 124 warnings
skytemple_files_test/graphics/chara_wan/chara_wan_test.py: 652 warnings
  /nix/store/ipm4kw54j9ihq44z7vjc7zgyppw2319z-python3.13-skytemple-files-1.8.5/lib/python3.13/site-packages/skytemple_files/graphics/chara_wan/sheets.py:934: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    datas = piece.getdata()

skytemple_files_test/script/ssb/export_import_explorerscript_test.py: 29 warnings
  /nix/store/q9ms3fl3zd9a73s3q36h1yssm2r4p1jv-python3.13-explorerscript-0.2.4/lib/python3.13/site-packages/explorerscript/ssb_converting/decompiler/graph_building/graph_utils.py:593: RuntimeWarning: Couldn&#x27;t reach some vertices. Location: src/paths/unweighted.c:526
    p = g_copy.get_shortest_paths(start, check)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skytemple_files_test/graphics/bma/bma_test.py::BmaTestCase::test_from_pil_hybrid_palettes - TypeError: memoryview: a bytes-like object is required, not &#x27;list&#x27;
=== 1 failed, 1379 passed, 409 skipped, 113444 warnings in 293.49s (0:04:53) ===</pre>

python314Packages.skytemple-files
<pre>    datas = combinedImg.getdata()

skytemple_files_test/common/spritecollab/sc_offline_test.py: 8 warnings
skytemple_files_test/graphics/chara_wan/chara_wan_test.py: 7 warnings
  /nix/store/nzcsxa3qrkzls3llvqly18ksf4p56jbc-python3.14-skytemple-files-1.8.5/lib/python3.14/site-packages/skytemple_files/graphics/chara_wan/sheets.py:461: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    datas = reducedImg.getdata()

skytemple_files_test/common/spritecollab/sc_offline_test.py: 124 warnings
skytemple_files_test/graphics/chara_wan/chara_wan_test.py: 652 warnings
  /nix/store/nzcsxa3qrkzls3llvqly18ksf4p56jbc-python3.14-skytemple-files-1.8.5/lib/python3.14/site-packages/skytemple_files/graphics/chara_wan/sheets.py:934: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    datas = piece.getdata()

skytemple_files_test/script/ssb/export_import_explorerscript_test.py: 29 warnings
  /nix/store/ndwg87qx41202s8mgbnsw3k42dza105j-python3.14-explorerscript-0.2.4/lib/python3.14/site-packages/explorerscript/ssb_converting/decompiler/graph_building/graph_utils.py:593: RuntimeWarning: Couldn&#x27;t reach some vertices. Location: src/paths/unweighted.c:526
    p = g_copy.get_shortest_paths(start, check)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED skytemple_files_test/graphics/bma/bma_test.py::BmaTestCase::test_from_pil_hybrid_palettes - TypeError: memoryview: a bytes-like object is required, not &#x27;list&#x27;
=== 1 failed, 1379 passed, 409 skipped, 113444 warnings in 304.99s (0:05:04) ===</pre>
