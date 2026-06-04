From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrootd: 5.9.1 -> 6.0.2
Date: Thu, 04 Jun 2026 17:35:18 +0000
Message-ID: <522198.c4624652216@nixpkgs.nixlore.dev>
In-Reply-To: <522198@nixpkgs.nixlore.dev>
References: <522198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522198#issuecomment-4624652216
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522198`
Commit: `11518ef82bf56a235d426b68a57e60d75038c705`

---
### `x86_64-linux`

  :white_check_mark: 27 packages built:

- apfelgrid
- applgrid
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- hepmc3
- herwig
- ns-3
- python313Packages.fsspec-xrootd
- python313Packages.gfal2-python
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.xrootd
- python314Packages.fsspec-xrootd
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
- python314Packages.xrootd
- root
- rucio
- thepeg
- xfitter
- xrootd
- yoda-with-root

---
### `aarch64-linux`

  :white_check_mark: 25 packages built:

- apfelgrid
- applgrid
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- hepmc3
- python313Packages.fsspec-xrootd
- python313Packages.gfal2-python
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.xrootd
- python314Packages.fsspec-xrootd
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
- python314Packages.xrootd
- root
- rucio
- thepeg
- xfitter
- xrootd
- yoda-with-root

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- python313Packages.snakemake-storage-plugin-xrootd

  :white_check_mark: 24 packages built:

- apfelgrid
- applgrid
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- hepmc3
- ns-3
- python313Packages.fsspec-xrootd
- python313Packages.gfal2-python
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.xrootd
- python314Packages.fsspec-xrootd
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
- python314Packages.xrootd
- root
- rucio
- xfitter
- xrootd
- yoda-with-root

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python313Packages.snakemake-storage-plugin-xrootd

  :white_check_mark: 23 packages built:

- apfelgrid
- applgrid
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- hepmc3
- python313Packages.fsspec-xrootd
- python313Packages.gfal2-python
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.xrootd
- python314Packages.fsspec-xrootd
- python314Packages.gfal2-python
- python314Packages.gfal2-util
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
- python314Packages.xrootd
- root
- rucio
- xfitter
- xrootd
- yoda-with-root

---

python313Packages.snakemake-storage-plugin-xrootd
<pre>            if proc.poll() is not None:
&gt;               pytest.fail(&quot;XRootD server terminated unexpectedly.&quot;)
E               Failed: XRootD server terminated unexpectedly.

tests/tests.py:36: Failed
=========================== short test summary info ============================
ERROR tests/tests.py::TestStorage::test_storage - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorage::test_storage_not_existing - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorage::test_query_validation - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorage::test_example_queries - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorageEval::test_storage - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorageEval::test_storage_not_existing - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorageEval::test_query_validation - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorageEval::test_example_queries - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_postprocess_query_adds_protocol_preference - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_postprocess_query_supports_multiple_protocols - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_postprocess_query_preserves_existing_params - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_protocol_is_added_before_url_decorator - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_safe_print_redacts_protocol_query_param - Failed: XRootD server terminated unexpectedly.
============================== 13 errors in 4.13s ==============================</pre>

---

python313Packages.snakemake-storage-plugin-xrootd
<pre>            if proc.poll() is not None:
&gt;               pytest.fail(&quot;XRootD server terminated unexpectedly.&quot;)
E               Failed: XRootD server terminated unexpectedly.

tests/tests.py:36: Failed
=========================== short test summary info ============================
ERROR tests/tests.py::TestStorage::test_storage - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorage::test_storage_not_existing - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorage::test_query_validation - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorage::test_example_queries - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorageEval::test_storage - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorageEval::test_storage_not_existing - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorageEval::test_query_validation - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::TestStorageEval::test_example_queries - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_postprocess_query_adds_protocol_preference - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_postprocess_query_supports_multiple_protocols - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_postprocess_query_preserves_existing_params - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_protocol_is_added_before_url_decorator - Failed: XRootD server terminated unexpectedly.
ERROR tests/tests.py::test_safe_print_redacts_protocol_query_param - Failed: XRootD server terminated unexpectedly.
============================== 13 errors in 0.65s ==============================</pre>
