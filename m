From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actool: 2.1.2 -> 2.2.4
Date: Wed, 03 Jun 2026 07:08:55 +0000
Message-ID: <527338.c4609925252@nixpkgs.nixlore.dev>
In-Reply-To: <527338@nixpkgs.nixlore.dev>
References: <527338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527338#issuecomment-4609925252
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527338`
Commit: [`0821f3175be695b14fa9873ab92cc31aef0bd663`](https://github.com/NixOS/nixpkgs/commit/0821f3175be695b14fa9873ab92cc31aef0bd663) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0821f3175be695b14fa9873ab92cc31aef0bd663..pull/527338/head))
Merge: [`b1584781e09e1918f5c745e42039ffe5cb813742`](https://github.com/NixOS/nixpkgs/commit/b1584781e09e1918f5c745e42039ffe5cb813742)

Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/26868435290

---
### `x86_64-linux`

  :x: 1 package failed to build:

- actool

---

actool
<pre>
---- svg_source_bundle_does_not_emit_legacy_pdf_only_catalog stdout ----

thread &#x27;svg_source_bundle_does_not_emit_legacy_pdf_only_catalog&#x27; (2687) panicked at tests/icon_bundle_e2e.rs:238:6:
compile_icon_bundle: CoreSVG rasterization is only available on macOS
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- two_overlapping_glass_groups_compile_and_load stdout ----

thread &#x27;two_overlapping_glass_groups_compile_and_load&#x27; (2689) panicked at tests/icon_bundle_e2e.rs:238:6:
compile_icon_bundle: CoreSVG rasterization is only available on macOS

failures:
    svg_source_bundle_does_not_emit_legacy_pdf_only_catalog
    two_overlapping_glass_groups_compile_and_load

test result: FAILED. 3 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.25s

error: test failed, to rerun pass `--test icon_bundle_e2e`</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- actool

---

actool
<pre>
---- svg_source_bundle_does_not_emit_legacy_pdf_only_catalog stdout ----

thread &#x27;svg_source_bundle_does_not_emit_legacy_pdf_only_catalog&#x27; (2688) panicked at tests/icon_bundle_e2e.rs:238:6:
compile_icon_bundle: CoreSVG rasterization is only available on macOS
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- two_overlapping_glass_groups_compile_and_load stdout ----

thread &#x27;two_overlapping_glass_groups_compile_and_load&#x27; (2690) panicked at tests/icon_bundle_e2e.rs:238:6:
compile_icon_bundle: CoreSVG rasterization is only available on macOS

failures:
    svg_source_bundle_does_not_emit_legacy_pdf_only_catalog
    two_overlapping_glass_groups_compile_and_load

test result: FAILED. 3 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.95s

error: test failed, to rerun pass `--test icon_bundle_e2e`</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- element-desktop

  :white_check_mark: 3 packages built:

- actool
- rectangle
- stats

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- actool
- element-desktop
- rectangle
- stats
