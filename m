From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] tests.{trivial-builders.symlinkJoin,replaceVars}: fix group mismatches
Date: Sat, 20 Jun 2026 21:52:27 +0000
Message-ID: <533732.c4760091544@nixpkgs.nixlore.dev>
In-Reply-To: <533732@nixpkgs.nixlore.dev>
References: <533732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533732#issuecomment-4760091544
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533732`
Commit: `fb16e1d1951f4649b2c74db58ca39f35bc492e44`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- tests.replaceVars.replaceVars.fails-in-check-phase
- tests.replaceVars.replaceVars.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVars.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-file
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs

---
### `aarch64-linux`

  :white_check_mark: 17 packages built:

- tests.replaceVars.replaceVars.fails-in-check-phase
- tests.replaceVars.replaceVars.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVars.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-file
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs

---
### `x86_64-darwin`

  :white_check_mark: 17 packages built:

- tests.replaceVars.replaceVars.fails-in-check-phase
- tests.replaceVars.replaceVars.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVars.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-bad-exemption
- tests.replaceVars.replaceVarsWith.fails-in-check-phase-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-file
- tests.trivial-builders.symlinkJoin.symlinkJoin-fails-on-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
