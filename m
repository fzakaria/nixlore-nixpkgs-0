From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemmi: 0.7.3 -> 0.7.4
Date: Sat, 29 Nov 2025 02:22:10 +0000
Message-ID: <464294.c3590900722@nixpkgs.nixlore.dev>
In-Reply-To: <464294@nixpkgs.nixlore.dev>
References: <464294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464294#issuecomment-3590900722
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464294`
Commit: `e68e94de365ad6c1c67e8bc497937814353f103a`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.meeko
- python312Packages.meeko.dist
- python313Packages.meeko
- python313Packages.meeko.dist

  :white_check_mark: 2 packages built:

- gemmi (python313Packages.gemmi)
- python312Packages.gemmi

---

Error logs: `x86_64-darwin`

python312Packages.meeko
<pre>FAILED test/flexres_export_test.py::test_export_sidechains_no_idxmap - RuntimeError: Updated 1 H positions but deleted 7
FAILED test/polymer_creation_test.py::test_AHHY_all_static_residues - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_AHHY_padding - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_just_three_padded_mol - RuntimeError: Updated 1 H positions but deleted 2
FAILED test/polymer_creation_test.py::test_AHHY_mutate_residues - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_AHHY_mk_prep_and_export - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_disulfides - RuntimeError: Updated 1 H positions but deleted 4
FAILED test/polymer_creation_test.py::test_insertion_code - RuntimeError: Updated 1 H positions but deleted 10
FAILED test/polymer_creation_test.py::test_write_pdb_1igy - RuntimeError: Updated 1 H positions but deleted 10
FAILED test/polymer_creation_test.py::test_write_pdb_AHHY - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_altloc - AssertionError: assert &#x27;altloc&#x27; in &#x27;updated 1 h positions but deleted 11&#x27;
FAILED test/polymer_creation_test.py::test_disulfide_adjacent - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_rdkit_molsetup_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_monomer_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_pdbqt_writing_from_decoded_polymer - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_residue_template_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_residue_padder_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_residue_chem_templates_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_polymer_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
============== 12 failed, 52 passed, 1 warning, 7 errors in 7.93s ==============</pre>

python313Packages.meeko
<pre>FAILED test/flexres_export_test.py::test_export_sidechains_no_idxmap - RuntimeError: Updated 1 H positions but deleted 7
FAILED test/polymer_creation_test.py::test_AHHY_all_static_residues - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_AHHY_padding - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_just_three_padded_mol - RuntimeError: Updated 1 H positions but deleted 2
FAILED test/polymer_creation_test.py::test_AHHY_mutate_residues - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_AHHY_mk_prep_and_export - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_disulfides - RuntimeError: Updated 1 H positions but deleted 4
FAILED test/polymer_creation_test.py::test_insertion_code - RuntimeError: Updated 1 H positions but deleted 10
FAILED test/polymer_creation_test.py::test_write_pdb_1igy - RuntimeError: Updated 1 H positions but deleted 10
FAILED test/polymer_creation_test.py::test_write_pdb_AHHY - RuntimeError: Updated 1 H positions but deleted 5
FAILED test/polymer_creation_test.py::test_altloc - AssertionError: assert &#x27;altloc&#x27; in &#x27;updated 1 h positions but deleted 11&#x27;
FAILED test/polymer_creation_test.py::test_disulfide_adjacent - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_rdkit_molsetup_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_monomer_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_pdbqt_writing_from_decoded_polymer - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_residue_template_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_residue_padder_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_residue_chem_templates_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
ERROR test/json_serialization_test.py::test_polymer_encoding_decoding - RuntimeError: Updated 1 H positions but deleted 5
============== 12 failed, 52 passed, 1 warning, 7 errors in 8.83s ==============</pre>
