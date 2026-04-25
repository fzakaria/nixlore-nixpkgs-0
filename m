From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] pyrefly: 0.60.0 -> 0.62.0
Date: Sat, 25 Apr 2026 14:46:04 +0000
Message-ID: <513380.c4319866909@nixpkgs.nixlore.dev>
In-Reply-To: <513380@nixpkgs.nixlore.dev>
References: <513380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513380#issuecomment-4319866909
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513380`
Commit: [`5c85ff7596003f4f202e491995c9732678d42da5`](https://github.com/NixOS/nixpkgs/commit/5c85ff7596003f4f202e491995c9732678d42da5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c85ff7596003f4f202e491995c9732678d42da5..pull/513380/head))
Merge: [`a4c875f73fd4a58ea1893ea24d6ad9b31c32b727`](https://github.com/NixOS/nixpkgs/commit/a4c875f73fd4a58ea1893ea24d6ad9b31c32b727)

Logs: https://github.com/cybardev/nixpkgs-review-action/actions/runs/24932557941

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pyrefly

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pyrefly

---

Error logs: `aarch64-linux`

pyrefly
<pre>---- test::incremental::test_star_import_invalidates_on_class_change stdout ----
DEBUG Running with 3 threads (10 MiB stack size)
DEBUG Running epoch 1 of run 0

thread &#x27;&lt;unnamed&gt;&#x27; (9651) panicked at pyrefly/lib/state/subscriber.rs:68:33:
Handle finished but never started: Handle { module: ModuleNameWithKind { name: ModuleName(&quot;foo&quot;), kind: Guaranteed }, path: ModulePath(Memory(foo)), sys_info: SysInfo(Intern { pointer: InternedData { data: SysInfoInner { version: PythonVersion { major: 3, minor: 13, micro: 0 }, platform: PythonPlatform(&quot;linux&quot;), type_checking: true }, hash: 12683979820769581307 } }) }

thread &#x27;&lt;unnamed&gt;&#x27; (9653) panicked at /build/source/crates/pyrefly_util/src/lock.rs:27:23:
called `Result::unwrap()` on an `Err` value: PoisonError { .. }

thread &#x27;&lt;unnamed&gt;&#x27; (9652) panicked at /build/source/crates/pyrefly_util/src/lock.rs:27:23:
called `Result::unwrap()` on an `Err` value: PoisonError { .. }

failures:
    test::incremental::test_star_import_invalidates_on_class_change

test result: FAILED. 4766 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 77.64s

error: test failed, to rerun pass `--lib`</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pyrefly

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pyrefly
