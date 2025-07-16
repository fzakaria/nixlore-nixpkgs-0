From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: update for rust 1.88.0
Date: Wed, 16 Jul 2025 15:28:00 +0000
Message-ID: <425811.c3079150715@nixpkgs.nixlore.dev>
In-Reply-To: <425811@nixpkgs.nixlore.dev>
References: <425811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425811#issuecomment-3079150715
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425811`
Commit: `6b5d556b4f6823062f362280969aba6b48f8549c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql18Packages.vectorchord

  :white_check_mark: 5 packages built:

- postgresql13Packages.vectorchord
- postgresql14Packages.vectorchord
- postgresql15Packages.vectorchord
- postgresql16Packages.vectorchord
- postgresqlPackages.vectorchord (postgresql17Packages.vectorchord)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql18Packages.vectorchord

  :white_check_mark: 5 packages built:

- postgresql13Packages.vectorchord
- postgresql14Packages.vectorchord
- postgresql15Packages.vectorchord
- postgresql16Packages.vectorchord
- postgresqlPackages.vectorchord (postgresql17Packages.vectorchord)

---

Error logs: `x86_64-linux`

postgresql18Packages.vectorchord
<pre>applying patch /nix/store/yylwf7q291c96rgklmgld20210z8rypy-0002-add-feature-flags.diff
patching file crates/algorithm/src/lib.rs
patching file src/lib.rs
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/vectorchord-0.4.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init --pg17 <PG17>

For more information, try '--help'.</pre>

---

Error logs: `aarch64-linux`

postgresql18Packages.vectorchord
<pre>applying patch /nix/store/yylwf7q291c96rgklmgld20210z8rypy-0002-add-feature-flags.diff
patching file crates/algorithm/src/lib.rs
patching file src/lib.rs
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/vectorchord-0.4.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing cargo-pgrx buildPhase
error: unexpected argument '--pg18' found

  tip: a similar argument exists: '--pg17'

Usage: cargo pgrx init --pg17 <PG17>

For more information, try '--help'.</pre>

---

Build failures for PG18 expected. Good stuff.
