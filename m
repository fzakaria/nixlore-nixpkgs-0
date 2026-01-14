From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdoc: 15.0.4 -> 16.0.0
Date: Wed, 14 Jan 2026 00:51:05 +0000
Message-ID: <479886.c3747185478@nixpkgs.nixlore.dev>
In-Reply-To: <479886@nixpkgs.nixlore.dev>
References: <479886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479886#issuecomment-3747185478
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479886`
Commit: `5a8aaa351288ab94a4c1f9cf98055f190287baa3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.bx-py-utils
- python314Packages.bx-py-utils.dist
- python314Packages.jaraco-abode
- python314Packages.jaraco-abode.dist

  :white_check_mark: 9 packages built:

- home-assistant-component-tests.abode
- python313Packages.bx-py-utils
- python313Packages.bx-py-utils.dist
- python313Packages.jaraco-abode
- python313Packages.jaraco-abode.dist
- python313Packages.pdoc
- python313Packages.pdoc.dist
- python314Packages.pdoc
- python314Packages.pdoc.dist

---

Error logs: `x86_64-linux`

python314Packages.bx-py-utils
<pre>E           +| 2 | 555 | 237 | 42 | deflate | 2024-12-24T00:00:00+00:00 | B1B07CE4 | docProps/core.xml |
E           +| 3 | 10140 | 1552 | 15 | deflate | 2024-12-24T00:00:00+00:00 | 239C5C99 | xl/theme/theme1.xml |
E            | 4 | 799 | 359 | 44 | deflate | 2024-12-24T00:00:00+00:00 | AB4C96A5 | xl/worksheets/sheet1.xml |
E           -| 5 | 2550 | 593 | 23 | deflate | 1980-01-02T00:00:00+00:00 | DCA3F37C | xl/styles.xml |
E           -| 6 | 531 | 192 | 36 | deflate | 1980-01-02T00:00:00+00:00 | 1CBB8A97 | _rels/.rels |
E           -| 7 | 548 | 305 | 55 | deflate | 1980-01-02T00:00:00+00:00 | 2E4D20FE | xl/workbook.xml |
E           -| 8 | 504 | 173 | 34 | deflate | 1980-01-02T00:00:00+00:00 | A29B1E24 | xl/_rels/workbook.xml.rels |
E           -| 9 | 975 | 281 | 28 | deflate | 1980-01-02T00:00:00+00:00 | 92799065 | [Content_Types].xml |
E           +| 5 | 2550 | 593 | 23 | deflate | 2024-12-24T00:00:00+00:00 | DCA3F37C | xl/styles.xml |
E           +| 6 | 531 | 192 | 36 | deflate | 2024-12-24T00:00:00+00:00 | 1CBB8A97 | _rels/.rels |
E           +| 7 | 548 | 305 | 55 | deflate | 2024-12-24T00:00:00+00:00 | 2E4D20FE | xl/workbook.xml |
E           +| 8 | 504 | 173 | 34 | deflate | 2024-12-24T00:00:00+00:00 | A29B1E24 | xl/_rels/workbook.xml.rels |
E           +| 9 | 975 | 281 | 28 | deflate | 2024-12-24T00:00:00+00:00 | 92799065 | [Content_Types].xml |

bx_py_utils/test_utils/assertion.py:95: SnapshotChanged
=========================== short test summary info ============================
FAILED bx_py_utils_tests/tests/test_processify.py::ProcessifyTestCase::test - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function processify.&lt;loca...
FAILED bx_py_utils_tests/tests/test_utils/test_xlsx.py::XlsxUtilsTestCase::test_xlsx2dict_complex - bx_py_utils.test_utils.snapshot.SnapshotChanged: /build/source/bx_py_utils_...
FAILED bx_py_utils_tests/tests/test_utils/test_xlsx.py::XlsxUtilsTestCase::test_xlsx2dict_simple - bx_py_utils.test_utils.snapshot.SnapshotChanged: /build/source/bx_py_utils_...
============ 3 failed, 114 passed, 1 skipped, 6 deselected in 2.24s ============</pre>
