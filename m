From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-user-chroot: init at 2.1.0
Date: Fri, 27 Mar 2026 13:24:21 +0000
Message-ID: <503995.c4142550470@nixpkgs.nixlore.dev>
In-Reply-To: <503995@nixpkgs.nixlore.dev>
References: <503995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503995#issuecomment-4142550470
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503995`
Commit: [`490b1a082f3efc14f9a8f5432b8809c5da1daffc`](https://github.com/NixOS/nixpkgs/commit/490b1a082f3efc14f9a8f5432b8809c5da1daffc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/490b1a082f3efc14f9a8f5432b8809c5da1daffc..pull/503995/head))
Merge: [`23dce1391be1e8527ebc81d46b0de27a24b0afb2`](https://github.com/NixOS/nixpkgs/commit/23dce1391be1e8527ebc81d46b0de27a24b0afb2)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/23648105234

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

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 24.32s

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

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 14.31s

error: test failed, to rerun pass `--test integration`</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nix-user-chroot

---

Error logs: `x86_64-darwin`

nix-user-chroot
<pre>note: function defined here
   --&gt; /nix/build/nix-83043-914566400/nix-user-chroot-2.1.0-vendor/source-registry-0/nix-0.31.2/src/mount/apple.rs:75:8
    |
 75 | pub fn mount&lt;
    |        ^^^^^
help: consider borrowing here
    |
568 |             &amp;Some(&amp;nix_store),
    |             +
help: remove the extra argument
    |
568 ~             /* source */,
569 |             &quot;/nix&quot;,
570 ~             /* MntFlags */,
571 ~             MsFlags::MS_BIND | MsFlags::MS_REC,
    |

Some errors have detailed explanations: E0061, E0425, E0432.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `nix-user-chroot` (bin &quot;nix-user-chroot&quot;) due to 7 previous errors</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nix-user-chroot

---

Error logs: `aarch64-darwin`

nix-user-chroot
<pre>note: function defined here
   --&gt; /nix/build/nix-26346-3908987643/nix-user-chroot-2.1.0-vendor/source-registry-0/nix-0.31.2/src/mount/apple.rs:75:8
    |
 75 | pub fn mount&lt;
    |        ^^^^^
help: consider borrowing here
    |
568 |             &amp;Some(&amp;nix_store),
    |             +
help: remove the extra argument
    |
568 ~             /* source */,
569 |             &quot;/nix&quot;,
570 ~             /* MntFlags */,
571 ~             MsFlags::MS_BIND | MsFlags::MS_REC,
    |

Some errors have detailed explanations: E0061, E0425, E0432.
For more information about an error, try `rustc --explain E0061`.
error: could not compile `nix-user-chroot` (bin &quot;nix-user-chroot&quot;) due to 7 previous errors</pre>
