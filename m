From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: 0.24.0 -> 0.24.1
Date: Fri, 26 Jun 2026 09:58:28 +0000
Message-ID: <535447.c4808494961@nixpkgs.nixlore.dev>
In-Reply-To: <535447@nixpkgs.nixlore.dev>
References: <535447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535447#issuecomment-4808494961
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535447`
Commit: `3b0d75a5541b3c8fcf48bea8284cb7043249bfd9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_search

  :white_check_mark: 4 packages built:

- postgresql15Packages.pg_search
- postgresql16Packages.pg_search
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)
- postgresql18Packages.pg_search

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_search

  :white_check_mark: 4 packages built:

- postgresql15Packages.pg_search
- postgresql16Packages.pg_search
- postgresqlPackages.pg_search (postgresql17Packages.pg_search)
- postgresql18Packages.pg_search

---

postgresql19Packages.pg_search
<pre>Validating consistency between /build/source/Cargo.lock and /build/pg_search-0.24.1-vendor/Cargo.lock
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

---

postgresql19Packages.pg_search
<pre>Validating consistency between /build/source/Cargo.lock and /build/pg_search-0.24.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Copying Chinese dictionary to Lindera cache
Copying Japanese dictionary to Lindera cache
Copying Korean dictionary to Lindera cache
Lindera cache prepared at /build/lindera-cache
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>
