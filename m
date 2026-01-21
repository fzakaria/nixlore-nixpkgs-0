From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] napari: 0.6.4 -> 0.6.6
Date: Wed, 21 Jan 2026 23:57:26 +0000
Message-ID: <482475.c3781717894@nixpkgs.nixlore.dev>
In-Reply-To: <482475@nixpkgs.nixlore.dev>
References: <482475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482475#issuecomment-3781717894
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482475`
Commit: `080f5b5261df200fcbeb6fdc9d148fd720f0707d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- napari
- napari.dist

  :white_check_mark: 4 packages built:

- python313Packages.pytest-pretty
- python313Packages.pytest-pretty.dist
- python314Packages.pytest-pretty
- python314Packages.pytest-pretty.dist

---

Error logs: `x86_64-linux`

napari
<pre>0.52s call     src/napari/layers/labels/_tests/test_labels.py::test_undo_redo[16-fill-100-True-3]
                              Summary of Failures
┏━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━┳━━━━━━━━━━━━━━━┓
┃               ┃               ┃  Function     ┃              ┃               ┃
┃  File         ┃  Function     ┃  Line         ┃  Error Line  ┃  Error        ┃
┡━━━━━━━━━━━━━━━╇━━━━━━━━━━━━━━━╇━━━━━━━━━━━━━━━╇━━━━━━━━━━━━━━╇━━━━━━━━━━━━━━━┩
│  src/napari…  │  test_prope…  │  83           │  95          │  AttributeE…  │
│  src/napari…  │  test_prope…  │  83           │  95          │  AttributeE…  │
│  src/napari…  │  test_data_…  │  187          │  199         │  AttributeE…  │
│  src/napari…  │  test_text_…  │  301          │  320         │  AttributeE…  │
│  src/napari…  │  test_text_…  │  301          │  320         │  AttributeE…  │
└───────────────┴───────────────┴───────────────┴──────────────┴───────────────┘
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 5 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
Results (79.37s):
         5 failed
      1918 passed
        89 skipped
        20 deselected
         1 xfailed
         4 warnings</pre>
