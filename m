From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.anonymizer: 2.4.1 -> 3.2.2
Date: Thu, 24 Sep 2026 11:15:11 +0000
Message-ID: <566457.c5812991068@nixpkgs.nixlore.dev>
In-Reply-To: <566457@nixpkgs.nixlore.dev>
References: <566457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566457#issuecomment-5812991068
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566457 --tests`
Commit: `dee3a00252d7f5c27150c23fe1b8e026f100539a`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- postgresql15Packages.timescaledb_toolkit.tests.extension

  ⏩ 1 package present in ofBorg's evaluation, but not found in the checkout:

- pg-dump-anon

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 8 packages failed to build:

- postgresql15Packages.anonymizer.tests
- postgresql19Packages.pg_graphql
- postgresql19Packages.pg_search
- postgresql19Packages.pglite_fusion
- postgresql19Packages.pglite_fusion.tests.extension
- postgresql19Packages.pgx_ulid
- postgresql19Packages.pg_when
- postgresql19Packages.pg_when.tests.extension

  ✅ 29 tests built:

- postgresql14Packages.pg_when.tests.extension
- postgresql14Packages.pglite_fusion.tests.extension
- postgresql14Packages.pgvectorscale.tests.extension
- postgresql14Packages.vectorchord.tests.extension
- postgresql15Packages.pg_when.tests.extension
- postgresql15Packages.pglite_fusion.tests.extension
- postgresql15Packages.pgvectorscale.tests.extension
- postgresql15Packages.vectorchord.tests.extension
- postgresql16Packages.anonymizer.tests
- postgresql16Packages.pg_when.tests.extension
- postgresql16Packages.pglite_fusion.tests.extension
- postgresql16Packages.pgvectorscale.tests.extension
- postgresql16Packages.timescaledb_toolkit.tests.extension
- postgresql16Packages.vectorchord.tests.extension
- postgresql17Packages.anonymizer.tests
- postgresql17Packages.pg_when.tests.extension
- postgresql17Packages.pglite_fusion.tests.extension
- postgresql17Packages.pgvectorscale.tests.extension
- nixpkgs-manual.tests.manpage-urls
- postgresql17Packages.vectorchord.tests.extension
- postgresql17Packages.timescaledb_toolkit.tests.extension
- postgresqlPackages.pg_when.tests.extension (postgresql18Packages.pg_when.tests.extension)
- postgresqlPackages.pgvectorscale.tests.extension (postgresql18Packages.pgvectorscale.tests.extension)
- postgresqlPackages.vectorchord.tests.extension (postgresql18Packages.vectorchord.tests.extension)
- postgresqlPackages.pglite_fusion.tests.extension (postgresql18Packages.pglite_fusion.tests.extension)
- postgresqlPackages.timescaledb_toolkit.tests.extension (postgresql18Packages.timescaledb_toolkit.tests.extension)
- postgresql14Packages.anonymizer.tests
- postgresqlPackages.anonymizer.tests (postgresql18Packages.anonymizer.tests)
- postgresql19Packages.anonymizer.tests

  ✅ 51 packages built:

- cargo-pgrx
- cargo-pgrx_0_16_0
- cargo-pgrx_0_16_1
- cargo-pgrx_0_17_0
- cargo-pgrx_0_18_0
- cargo-pgrx_0_19_0
- nixpkgs-manual
- postgresql14Packages.pg_when
- postgresql14Packages.pglite_fusion
- postgresql14Packages.pgvectorscale
- postgresql14Packages.pgx_ulid
- postgresql14Packages.vectorchord
- postgresql15Packages.anonymizer
- postgresql15Packages.pg_graphql
- postgresql15Packages.pg_search
- postgresql15Packages.pg_when
- postgresql15Packages.pglite_fusion
- postgresql15Packages.pgvectorscale
- postgresql15Packages.pgx_ulid
- postgresql15Packages.timescaledb_toolkit
- postgresql15Packages.vectorchord
- postgresql16Packages.anonymizer
- postgresql16Packages.pg_graphql
- postgresql16Packages.pg_search
- postgresql16Packages.pg_when
- postgresql16Packages.pglite_fusion
- postgresql16Packages.pgvectorscale
- postgresql16Packages.pgx_ulid
- postgresql16Packages.timescaledb_toolkit
- postgresql16Packages.vectorchord
- postgresql17Packages.anonymizer
- postgresql17Packages.pg_graphql
- postgresql17Packages.pg_search
- postgresql17Packages.pg_when
- postgresql17Packages.pglite_fusion
- postgresql17Packages.pgvectorscale
- postgresql17Packages.pgx_ulid
- postgresql17Packages.vectorchord
- postgresql14Packages.anonymizer
- postgresqlPackages.anonymizer (postgresql18Packages.anonymizer)
- postgresql17Packages.timescaledb_toolkit
- postgresql14Packages.pg_graphql
- postgresqlPackages.pg_graphql (postgresql18Packages.pg_graphql)
- postgresqlPackages.pglite_fusion (postgresql18Packages.pglite_fusion)
- postgresqlPackages.pg_when (postgresql18Packages.pg_when)
- postgresqlPackages.pg_search (postgresql18Packages.pg_search)
- postgresqlPackages.pgvectorscale (postgresql18Packages.pgvectorscale)
- postgresqlPackages.pgx_ulid (postgresql18Packages.pgx_ulid)
- postgresqlPackages.timescaledb_toolkit (postgresql18Packages.timescaledb_toolkit)
- postgresqlPackages.vectorchord (postgresql18Packages.vectorchord)
- postgresql19Packages.anonymizer

---

Error logs: `x86_64-linux`

postgresql15Packages.anonymizer.tests
<pre>        ^^^^^
    )
    ^
  File &quot;/nix/store/sriy4r0q27j8r84xmfnwwzc7q3jqgm4m-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 370, in systemctl
    return self.execute(f&quot;systemctl {q}&quot;)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/sriy4r0q27j8r84xmfnwwzc7q3jqgm4m-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 722, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/sriy4r0q27j8r84xmfnwwzc7q3jqgm4m-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1011, in _execute
    self.shell.send(b&quot;echo ${PIPESTATUS[0]}\n&quot;)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
BrokenPipeError: [Errno 32] Broken pipe</pre>

postgresql19Packages.pg_graphql
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pg_graphql-1.6.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pg_search
<pre>Validating consistency between /build/source/Cargo.lock and /build/pg_search-0.24.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Copying Chinese dictionary to Lindera cache
Copying Japanese dictionary to Lindera cache
Copying Korean dictionary to Lindera cache
Lindera cache prepared at /build/lindera-cache
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pglite_fusion
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pglite_fusion-0.0.7-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pgx_ulid
<pre>unpackPhase completed in 40 seconds
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pgx_ulid-0.2.3-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>

postgresql19Packages.pg_when
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pg_when-0.1.10-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>
