From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-user-chroot: init at 2.1.0
Date: Sun, 05 Apr 2026 14:51:47 +0000
Message-ID: <503995.c4189006802@nixpkgs.nixlore.dev>
In-Reply-To: <503995@nixpkgs.nixlore.dev>
References: <503995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503995#issuecomment-4189006802
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests currently fail on me.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503995`
Commit: [`eb191d0fdf92e0edcdd02dbe4005716073b8f336`](https://github.com/NixOS/nixpkgs/commit/eb191d0fdf92e0edcdd02dbe4005716073b8f336) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb191d0fdf92e0edcdd02dbe4005716073b8f336..pull/503995/head))
Merge: [`9511677d2a771d28a3b1517d29c8b79aada804ea`](https://github.com/NixOS/nixpkgs/commit/9511677d2a771d28a3b1517d29c8b79aada804ea)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24003851920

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

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 24.02s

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

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 14.07s

error: test failed, to rerun pass `--test integration`</pre>
