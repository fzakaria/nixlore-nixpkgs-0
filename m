From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actool: 2.1.2 -> 2.2.1
Date: Tue, 02 Jun 2026 10:19:26 +0000
Message-ID: <527073.c4601411734@nixpkgs.nixlore.dev>
In-Reply-To: <527073@nixpkgs.nixlore.dev>
References: <527073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527073#issuecomment-4601411734
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527073`
Commit: [`abf0f8e4fc51cf1b146a686e390bbbd4161f69bc`](https://github.com/NixOS/nixpkgs/commit/abf0f8e4fc51cf1b146a686e390bbbd4161f69bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abf0f8e4fc51cf1b146a686e390bbbd4161f69bc..pull/527073/head))
Merge: [`7607e93feebde265f7f32b1b967d0ffd1cc7856c`](https://github.com/NixOS/nixpkgs/commit/7607e93feebde265f7f32b1b967d0ffd1cc7856c)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/26812725081

---
### `x86_64-linux`

  :x: 1 package failed to build:

- actool

---

actool
<pre>
---- svg_source_bundle_does_not_emit_legacy_pdf_only_catalog stdout ----

thread &#x27;svg_source_bundle_does_not_emit_legacy_pdf_only_catalog&#x27; (2686) panicked at tests/icon_bundle_e2e.rs:238:6:
compile_icon_bundle: CoreSVG framework not available
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- two_overlapping_glass_groups_compile_and_load stdout ----

thread &#x27;two_overlapping_glass_groups_compile_and_load&#x27; (2688) panicked at tests/icon_bundle_e2e.rs:238:6:
compile_icon_bundle: CoreSVG framework not available

failures:
    svg_source_bundle_does_not_emit_legacy_pdf_only_catalog
    two_overlapping_glass_groups_compile_and_load

test result: FAILED. 3 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.36s

error: test failed, to rerun pass `--test icon_bundle_e2e`</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- actool

---

actool
<pre>
---- svg_source_bundle_does_not_emit_legacy_pdf_only_catalog stdout ----

thread &#x27;svg_source_bundle_does_not_emit_legacy_pdf_only_catalog&#x27; (2687) panicked at tests/icon_bundle_e2e.rs:238:6:
compile_icon_bundle: CoreSVG framework not available
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- two_overlapping_glass_groups_compile_and_load stdout ----

thread &#x27;two_overlapping_glass_groups_compile_and_load&#x27; (2689) panicked at tests/icon_bundle_e2e.rs:238:6:
compile_icon_bundle: CoreSVG framework not available

failures:
    svg_source_bundle_does_not_emit_legacy_pdf_only_catalog
    two_overlapping_glass_groups_compile_and_load

test result: FAILED. 3 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.94s

error: test failed, to rerun pass `--test icon_bundle_e2e`</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- actool
- element-desktop
- rectangle
- stats

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- actool
- element-desktop
- rectangle
- stats
