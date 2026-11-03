From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upki: use system aws-lc
Date: Tue, 03 Nov 2026 06:54:50 +0000
Message-ID: <582519.c6597418389@nixpkgs.nixlore.dev>
In-Reply-To: <582519@nixpkgs.nixlore.dev>
References: <582519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582519#issuecomment-6597418389
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582519 --tests`
Commit: `3b77b9fa7dd5aa57ae9e0c6683466bf8c884aa4d`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- upki
- upki.tests.pkg-config

---

upki
<pre>called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- fetch_with_stale_local_manifest stdout ----

thread &#x27;fetch_with_stale_local_manifest&#x27; (55867505) panicked at upki-cli/tests/integration.rs:550:86:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    fetch_not_modified
    fetch_of_empty_manifest
    fetch_with_stale_local_manifest
    full_fetch
    full_fetch_and_incremental_update
    typical_incremental_fetch
    typical_incremental_fetch_dry_run

test result: FAILED. 6 passed; 7 failed; 0 ignored; 0 measured; 0 filtered out; finished in 48.88s

error: test failed, to rerun pass `-p upki-cli --test integration`</pre>
