From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymatgen: add moyopy dependency
Date: Wed, 03 Sep 2025 17:33:57 +0000
Message-ID: <439861.c3250157604@nixpkgs.nixlore.dev>
In-Reply-To: <439861@nixpkgs.nixlore.dev>
References: <439861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439861#issuecomment-3250157604
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439861`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17435957393

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.moyopy
- python312Packages.moyopy.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.moyopy
- python313Packages.moyopy.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.moyopy
- python312Packages.moyopy.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.moyopy
- python313Packages.moyopy.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist

  :white_check_mark: 4 packages built:

- python312Packages.moyopy
- python312Packages.moyopy.dist
- python313Packages.moyopy
- python313Packages.moyopy.dist

---

Error logs: `x86_64-darwin`

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:342: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:352: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:364: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:492: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:540: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:549: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:617: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/io/vasp/test_sets.py:1759: TODO: need someone to fix this
SKIPPED [1] tests/transformations/test_site_transformations.py:213: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:239: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:256: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
1 failed, 2703 passed, 183 skipped, 417314 warnings in 989.79s (0:16:29)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist

  :white_check_mark: 4 packages built:

- python312Packages.moyopy
- python312Packages.moyopy.dist
- python313Packages.moyopy
- python313Packages.moyopy.dist

---

Error logs: `aarch64-darwin`

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:342: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:352: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:364: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:492: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:540: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:549: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:617: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/transformations/test_site_transformations.py:213: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:239: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:256: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/symmetry/test_kpaths.py:21: No seek path present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
1 failed, 2703 passed, 183 skipped, 416585 warnings in 685.33s (0:11:25)</pre>
