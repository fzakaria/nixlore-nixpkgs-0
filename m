From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ase: 3.25.0-unstable-2025-06-24 -> 3.26.0 and python3Packages.dscribe: disable tests that fail under ase 3.26
Date: Mon, 01 Sep 2025 05:27:00 +0000
Message-ID: <438971.c3240901330@nixpkgs.nixlore.dev>
In-Reply-To: <438971@nixpkgs.nixlore.dev>
References: <438971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438971#issuecomment-3240901330
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438971`
Commit: `432075731e0a3a442698ee9c6f217fb47d4fcb19`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist

  :white_check_mark: 32 packages built:

- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- python312Packages.ase
- python312Packages.ase.dist
- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.gpaw
- python312Packages.gpaw.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.nglview
- python312Packages.nglview.dist
- python312Packages.qcengine
- python312Packages.qcengine.dist
- python312Packages.simple-dftd3
- python312Packages.simple-dftd3.dist
- python313Packages.ase
- python313Packages.ase.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.gpaw
- python313Packages.gpaw.dist
- python313Packages.nglview
- python313Packages.nglview.dist
- python313Packages.qcengine
- python313Packages.qcengine.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist

---

Error logs: `x86_64-linux`

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:549: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:617: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/phonon/test_gruneisen.py:94: Phonopy not present
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
SKIPPED [1] tests/transformations/test_site_transformations.py:213: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:239: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:256: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/io/test_phonopy.py:243: Phonopy not present
SKIPPED [1] tests/symmetry/test_kpaths.py:21: No seek path present.
SKIPPED [1] tests/core/test_structure.py:109: enumlib or mcsqs executable not present
SKIPPED [1] tests/analysis/test_bond_dissociation.py:533: could not import 'openbabel': No module named 'openbabel'
SKIPPED [1] tests/analysis/test_bond_dissociation.py:538: could not import 'openbabel': No module named 'openbabel'
1 failed, 2997 passed, 215 skipped, 450847 warnings in 300.63s (0:05:00)</pre>
