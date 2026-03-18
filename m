From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: 1.4.4 -> 1.5.0
Date: Wed, 18 Mar 2026 02:43:52 +0000
Message-ID: <499655.c4079249467@nixpkgs.nixlore.dev>
In-Reply-To: <499655@nixpkgs.nixlore.dev>
References: <499655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499655#issuecomment-4079249467
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499655 -p duckdb -p python313Packages.duckdb`
Commit: [`5916483e93c42038b803cc12a91402a345ae2527`](https://github.com/NixOS/nixpkgs/commit/5916483e93c42038b803cc12a91402a345ae2527) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5916483e93c42038b803cc12a91402a345ae2527..pull/499655/head))
Merge: [`005ea332cd6f7e95be8c726d4c16423f0c185e2b`](https://github.com/NixOS/nixpkgs/commit/005ea332cd6f7e95be8c726d4c16423f0c185e2b)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/23224151403

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499655-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/0zryx82bpb9k30k8vmlxwn1c44yik1p8-duckdb-1.5.0 \
  /nix/store/aavkr9ycnw2rf3a5b4gvvnhir8phxf00-duckdb-1.5.0-dev \
  /nix/store/6byrnbs7r4p9mhbmja6lxkdr40kq315j-duckdb-1.5.0-lib \
  /nix/store/9chdf6g5sni27r4bcf2cxp1x8ljr3qzp-python3.13-duckdb-1.5.0 \
  /nix/store/mk04sbncw00vhxzzm97gm34z2z3lwy70-python3.13-duckdb-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499655-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/yq7zcdaf4vinn8cd2pv6s91h1234f3x9-duckdb-1.5.0 \
  /nix/store/7gpx47ik6j59iwri6kxm55fjjad6cb7r-duckdb-1.5.0-dev \
  /nix/store/xj8lw6928ljnq7q9lhgqlzbl47ns41hd-duckdb-1.5.0-lib \
  /nix/store/hlaf7krsnc6qdklqz6smlkv1wq7p9cf0-python3.13-duckdb-1.5.0 \
  /nix/store/l51ch1wzpgmmlg8mrh102fbyjgy0fpxs-python3.13-duckdb-1.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---

Error logs: `aarch64-darwin`

duckdb
<pre>[1735/4344] (39%): test/sql/join/right_outer/right_join_complex_null.test
[1736/4344] (39%): .../sql/join/right_outer/test_right_join_filter_pushdown.test
[1737/4344] (39%): test/sql/join/right_outer/test_right_outer.test
[1738/4344] (40%): test/sql/join/test_complex_join_expr.test
[1739/4344] (40%): test/sql/join/positional/issue20086.test
[1740/4344] (40%): test/sql/join/positional/test_positional_join.test
[1741/4344] (40%): test/sql/join/asof/test_asof_join_doubles.test
[1742/4344] (40%): test/sql/join/asof/test_asof_join_filter_pushdown.test
[1743/4344] (40%): test/sql/join/asof/test_asof_join_types.test
[1744/4344] (40%): test/sql/join/asof/test_asof_join_varchar.test
[1745/4344] (40%): test/sql/join/asof/test_asof_join_timestamps.test
[1746/4344] (40%): test/sql/join/asof/test_asof_join_inequalities.test
[1747/4344] (40%): test/sql/join/asof/test_asof_join_pushdown.test
[1748/4344] (40%): test/sql/join/asof/test_asof_join_prefix.test
[1749/4344] (40%): test/sql/join/asof/test_asof_join_subquery.test
[1750/4344] (40%): test/sql/join/asof/test_asof_join.test
[1751/4344] (40%): test/sql/join/asof/test_asof_join_integers.test
[1752/4344] (40%): test/sql/join/asof/test_asof_join_predicates.test
[1753/4344] (40%): test/sql/join/iejoin/iejoin_projection_maps.test
[1754/4344] (40%): test/sql/join/iejoin/iejoin_issue_6861.test                  /nix/store/nssnpv7ghq4f1fdm41q304dmak5aanjv-stdenv-darwin/setup: line 1776: 46859 Trace/BPT trap: 5          HOME=&quot;$(mktemp -d)&quot; DYLD_LIBRARY_PATH=&quot;$lib/lib&quot; ./test/unittest exclude:&#x27;[s3]&#x27; exclude:&#x27;Test closing database during long running query&#x27; exclude:&#x27;Test using a remote optimizer pass in case thats important to someone&#x27; exclude:&#x27;test/common/test_cast_hugeint.test&#x27; exclude:&#x27;test/sql/copy/csv/test_csv_remote.test&#x27; exclude:&#x27;test/sql/copy/parquet/test_parquet_remote.test&#x27; exclude:&#x27;test/sql/copy/parquet/test_parquet_remote_foreign_files.test&#x27; exclude:&#x27;test/sql/storage/compression/chimp/chimp_read.test&#x27; exclude:&#x27;test/sql/storage/compression/chimp/chimp_read_float.test&#x27; exclude:&#x27;test/sql/storage/compression/patas/patas_compression_ratio.test_coverage&#x27; exclude:&#x27;test/sql/storage/compression/patas/patas_read.test&#x27; exclude:&#x27;test/sql/json/read_json_objects.test&#x27; exclude:&#x27;test/sql/json/read_json.test&#x27; exclude:&#x27;test/sql/json/table/read_json_objects.test&#x27; exclude:&#x27;test/sql/json/table/read_json.test&#x27; exclude:&#x27;test/sql/copy/parquet/parquet_5968.test&#x27; exclude:&#x27;test/fuzzer/pedro/buffer_manager_out_of_memory.test&#x27; exclude:&#x27;test/sql/storage/compression/bitpacking/bitpacking_size_calculation.test&#x27; exclude:&#x27;test/sql/copy/parquet/delta_byte_array_length_mismatch.test&#x27; exclude:&#x27;test/sql/function/timestamp/test_icu_strptime.test&#x27; exclude:&#x27;test/sql/timezone/test_icu_timezone.test&#x27; exclude:&#x27;test/sql/copy/parquet/snowflake_lineitem.test&#x27; exclude:&#x27;test/sql/copy/parquet/test_parquet_force_download.test&#x27; exclude:&#x27;test/sql/copy/parquet/delta_byte_array_multiple_pages.test&#x27; exclude:&#x27;test/sql/copy/csv/test_csv_httpfs_prepared.test&#x27; exclude:&#x27;test/sql/copy/csv/test_csv_httpfs.test&#x27; exclude:&#x27;test/sql/settings/test_disabled_file_system_httpfs.test&#x27; exclude:&#x27;test/sql/copy/csv/parallel/test_parallel_csv.test&#x27; exclude:&#x27;test/sql/copy/csv/parallel/csv_parallel_httpfs.test&#x27; exclude:&#x27;test/common/test_cast_struct.test&#x27; exclude:&#x27;test/sql/copy/parquet/parquet_glob.test&#x27; exclude:&#x27;[!hide]&#x27; exclude:&#x27;test/sql/copy/csv/auto/test_csv_auto.test&#x27; exclude:&#x27;test/sql/table_function/read_text_and_blob.test&#x27; exclude:&#x27;test/sql/copy/parquet/batched_write/batch_memory_usage.test&#x27; exclude:&#x27;test/sql/copy/csv/recursive_query_csv.test&#x27; exclude:&#x27;test/sql/copy/csv/test_mixed_lines.test&#x27; exclude:&#x27;test/parquet/parquet_long_string_stats.test&#x27; exclude:&#x27;test/sql/attach/attach_remote.test&#x27; exclude:&#x27;test/sql/copy/csv/test_sniff_httpfs.test&#x27; exclude:&#x27;test/sql/httpfs/internal_issue_2490.test&#x27; exclude:&#x27;test/sql/copy/file_size_bytes.test&#x27; exclude:&#x27;test/issues/general/test_17757.test&#x27; exclude:&#x27;test/sql/aggregate/aggregates/test_kurtosis.test&#x27; exclude:&#x27;test/sql/aggregate/aggregates/test_skewness.test&#x27; exclude:&#x27;test/sql/function/list/aggregates/skewness.test&#x27; exclude:&#x27;test/sql/aggregate/aggregates/histogram_table_function.test&#x27;</pre>

- #444225

https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3437452619 exclusions on aarch64 `-P calibre -P unbook -P python3Packages.wacz -P py-wacz -P python3Packages.svgdigitizer -P skytemple` unrelated to the above duckdb test execution crash.
