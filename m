From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottom: 0.11.4 -> 0.12.2
Date: Thu, 01 Jan 2026 09:33:02 +0000
Message-ID: <475094.c3703470672@nixpkgs.nixlore.dev>
In-Reply-To: <475094@nixpkgs.nixlore.dev>
References: <475094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475094#issuecomment-3703470672
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475094`
Commit: [`3cfcd395297cdd08290a0270ca67c23c802e9f3d`](https://github.com/NixOS/nixpkgs/commit/3cfcd395297cdd08290a0270ca67c23c802e9f3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cfcd395297cdd08290a0270ca67c23c802e9f3d..pull/475094/head))
Merge: [`899068f53875995be9f1db50e061c7afe22f723c`](https://github.com/NixOS/nixpkgs/commit/899068f53875995be9f1db50e061c7afe22f723c)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20636106910

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- bottom

---

Error logs: `x86_64-darwin`

bottom
<pre>test widgets::process_table::test::toggle_count_pid_2 ... ok
test widgets::process_table::test::toggle_mem_percentage ... ok
test widgets::process_table::test::toggle_mem_percentage_2 ... ok
test collection::tests::test_data_collection ... FAILED

failures:

---- collection::tests::test_data_collection stdout ----

thread &#x27;collection::tests::test_data_collection&#x27; (138534) panicked at src/collection.rs:666:41:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    collection::tests::test_data_collection

test result: FAILED. 122 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.06s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- bottom

---

Error logs: `aarch64-darwin`

bottom
<pre>test widgets::process_table::test::toggle_count_pid_2 ... ok
test widgets::process_table::test::toggle_mem_percentage ... ok
test widgets::process_table::test::toggle_mem_percentage_2 ... ok
test collection::tests::test_data_collection ... FAILED

failures:

---- collection::tests::test_data_collection stdout ----

thread &#x27;collection::tests::test_data_collection&#x27; (61021) panicked at src/collection.rs:666:41:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    collection::tests::test_data_collection

test result: FAILED. 122 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `--lib`</pre>
