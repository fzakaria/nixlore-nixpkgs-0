From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Wed, 15 Apr 2026 01:42:29 +0000
Message-ID: <506489.c4248542277@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#issuecomment-4248542277
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506489`
Commit: [`2cc11b2981e5db00699c25995cf21ba315bbaa66`](https://github.com/NixOS/nixpkgs/commit/2cc11b2981e5db00699c25995cf21ba315bbaa66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cc11b2981e5db00699c25995cf21ba315bbaa66..pull/506489/head))
Merge: [`73621cb55f918c12c8af3be285dcfcfb5ae68628`](https://github.com/NixOS/nixpkgs/commit/73621cb55f918c12c8af3be285dcfcfb5ae68628)

Logs: https://github.com/Ai-Ya-Ya/nixpkgs-review-gha/actions/runs/24401572770

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- haskell.package-list
- haskellPackages.beam-duckdb
- haskellPackages.beam-duckdb.doc
- haskellPackages.duckdb-ffi
- haskellPackages.duckdb-ffi.doc
- haskellPackages.duckdb-simple
- haskellPackages.duckdb-simple.doc

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- haskell.package-list
- haskellPackages.beam-duckdb
- haskellPackages.beam-duckdb.doc
- haskellPackages.duckdb-ffi
- haskellPackages.duckdb-ffi.doc
- haskellPackages.duckdb-simple
- haskellPackages.duckdb-simple.doc

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- haskellPackages.beam-duckdb
- haskellPackages.beam-duckdb.doc
- haskellPackages.duckdb-ffi
- haskellPackages.duckdb-ffi.doc
- haskellPackages.duckdb-simple
- haskellPackages.duckdb-simple.doc

  :white_check_mark: 1 package built:

- haskell.package-list

---

Error logs: `x86_64-darwin`

haskellPackages.duckdb-ffi
<pre>    arrow_scan registers a view from an Arrow stream:                  OK (0.03s)
    arrow pointer helper functions read and clear internal_ptr fields: OK
  Arrow Interface
    to_arrow_schema exposes children and converts back:                OK (0.04s)
    data_chunk_to_arrow and from_arrow preserve values and nulls:      OK (0.03s)
  Streaming Result Interface
    stream_fetch_chunk yields data until exhaustion:                   OK (0.06s)
    fetch_chunk provides chunk and then null for materialized result:  OK (0.03s)
  Threading Information
    execute_tasks drives pending query to completion:                  FAIL (0.04s)
      test/ThreadingTest.hs:47:
      expected: 0
       but got: 1
      Use -p &#x27;!/bind every supported value type/&amp;&amp;/execute_tasks drives pending query to completion/&#x27; to rerun this test only.
    task state executes batches and finishes on request:               OK (0.02s)

1 out of 89 tests failed (0.67s)
Test suite duckdb-ffi-tests: FAIL
Test suite logged to: dist/test/duckdb-ffi-1.5.0.0-duckdb-ffi-tests.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- haskell.package-list
- haskellPackages.beam-duckdb
- haskellPackages.beam-duckdb.doc
- haskellPackages.duckdb-ffi
- haskellPackages.duckdb-ffi.doc
- haskellPackages.duckdb-simple
- haskellPackages.duckdb-simple.doc
