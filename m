From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-user-chroot: init at 2.1.0
Date: Fri, 27 Mar 2026 14:14:14 +0000
Message-ID: <503995.c4142925497@nixpkgs.nixlore.dev>
In-Reply-To: <503995@nixpkgs.nixlore.dev>
References: <503995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503995#issuecomment-4142925497
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503995`
Commit: [`cc960f7551aee6020ba4e8cae6802a835ac1a103`](https://github.com/NixOS/nixpkgs/commit/cc960f7551aee6020ba4e8cae6802a835ac1a103) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc960f7551aee6020ba4e8cae6802a835ac1a103..pull/503995/head))
Merge: [`e34fd70bd56cbb67b472e2c4d36ed08b1871f30a`](https://github.com/NixOS/nixpkgs/commit/e34fd70bd56cbb67b472e2c4d36ed08b1871f30a)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/23650377316

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nix-user-chroot

---

Error logs: `x86_64-linux`

nix-user-chroot
<pre>
---- run_chroot_smoke stdout ----

thread &#x27;run_chroot_smoke&#x27; (1126) panicked at tests/integration.rs:17:10:
NIX_USER_CHROOT_TEST_BUSYBOX must point to a static busybox binary: NotPresent
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- run_nix_install stdout ----

thread &#x27;run_nix_install&#x27; (1127) panicked at tests/integration.rs:88:5:
assertion failed: result.unwrap().success()

failures:
    run_chroot_smoke
    run_nix_install

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 19.57s

error: test failed, to rerun pass `--test integration`</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nix-user-chroot

---

Error logs: `aarch64-linux`

nix-user-chroot
<pre>
---- run_chroot_smoke stdout ----

thread &#x27;run_chroot_smoke&#x27; (1123) panicked at tests/integration.rs:17:10:
NIX_USER_CHROOT_TEST_BUSYBOX must point to a static busybox binary: NotPresent
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- run_nix_install stdout ----

thread &#x27;run_nix_install&#x27; (1124) panicked at tests/integration.rs:88:5:
assertion failed: result.unwrap().success()

failures:
    run_chroot_smoke
    run_nix_install

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 13.01s

error: test failed, to rerun pass `--test integration`</pre>
