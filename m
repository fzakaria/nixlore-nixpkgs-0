From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pglite_fusion: init at 0.0.7
Date: Wed, 12 Aug 2026 07:37:30 +0000
Message-ID: <551639.c5263758509@nixpkgs.nixlore.dev>
In-Reply-To: <551639@nixpkgs.nixlore.dev>
References: <551639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551639#issuecomment-5263758509
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551639 --additional-package postgresql14Packages.pglite_fusion.tests --additional-package postgresql15Packages.pglite_fusion.tests --additional-package postgresql18Packages.pglite_fusion.tests --additional-package postgresql17Packages.pglite_fusion.tests --additional-package postgresql16Packages.pglite_fusion.tests`
Commit: `341fa5291a84be77b7ed0f843e4d3db8dfbda05f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pglite_fusion

  :white_check_mark: 10 packages built:

- postgresql14Packages.pglite_fusion
- postgresql14Packages.pglite_fusion.tests.extension
- postgresql15Packages.pglite_fusion
- postgresql15Packages.pglite_fusion.tests.extension
- postgresql16Packages.pglite_fusion
- postgresql16Packages.pglite_fusion.tests.extension
- postgresql17Packages.pglite_fusion
- postgresql17Packages.pglite_fusion.tests.extension
- postgresqlPackages.pglite_fusion (postgresql18Packages.pglite_fusion)
- postgresql18Packages.pglite_fusion.tests.extension

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pglite_fusion

  :white_check_mark: 10 packages built:

- postgresql14Packages.pglite_fusion
- postgresql14Packages.pglite_fusion.tests.extension
- postgresql15Packages.pglite_fusion
- postgresql15Packages.pglite_fusion.tests.extension
- postgresql16Packages.pglite_fusion
- postgresql16Packages.pglite_fusion.tests.extension
- postgresql17Packages.pglite_fusion
- postgresql17Packages.pglite_fusion.tests.extension
- postgresqlPackages.pglite_fusion (postgresql18Packages.pglite_fusion)
- postgresql18Packages.pglite_fusion.tests.extension

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- postgresql14Packages.pglite_fusion.tests.extension
- postgresql15Packages.pglite_fusion.tests.extension
- postgresql16Packages.pglite_fusion.tests.extension
- postgresql17Packages.pglite_fusion.tests.extension
- postgresql18Packages.pglite_fusion.tests.extension

---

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

---

postgresql19Packages.pglite_fusion
<pre>Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/pglite_fusion-0.0.7-vendor/Cargo.lock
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
