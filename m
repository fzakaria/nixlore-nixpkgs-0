From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_when: init at 0.1.10
Date: Thu, 13 Aug 2026 08:11:49 +0000
Message-ID: <552091.c5277769244@nixpkgs.nixlore.dev>
In-Reply-To: <552091@nixpkgs.nixlore.dev>
References: <552091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552091#issuecomment-5277769244
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552091`
Commit: `664f0bbc6ca79839bf3d88d3d00fd69aff6aaab4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_when

  :white_check_mark: 5 packages built:

- postgresql14Packages.pg_when
- postgresql15Packages.pg_when
- postgresql16Packages.pg_when
- postgresql17Packages.pg_when
- postgresqlPackages.pg_when (postgresql18Packages.pg_when)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_when

  :white_check_mark: 5 packages built:

- postgresql14Packages.pg_when
- postgresql15Packages.pg_when
- postgresql16Packages.pg_when
- postgresql17Packages.pg_when
- postgresqlPackages.pg_when (postgresql18Packages.pg_when)

---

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

---

postgresql19Packages.pg_when
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pg_when-0.1.10-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing cargo-pgrx buildPhase
error: unexpected argument &#x27;--pg19&#x27; found

  tip: a similar argument exists: &#x27;--pg18&#x27;

Usage: cargo pgrx init --pg18 &lt;PG18&gt;

For more information, try &#x27;--help&#x27;.</pre>
